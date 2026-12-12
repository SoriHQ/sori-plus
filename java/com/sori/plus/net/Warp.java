package com.sori.plus.net;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;

/**
 * Cloudflare WARP inside the app, ported from korimako's src/warp: registers a free WARP account
 * once (stored in warp.json), runs WireGuard + a TCP stack in userspace and exposes the tunnel as
 * a local SOCKS5 proxy. No VPN permission and nothing system-wide: only traffic sent through
 * proxy() leaves via Cloudflare.
 */
public final class Warp {
    private static final String REG_URL = "https://api.cloudflareclient.com/v0a2158/reg";
    private static final String[] FALLBACK_ENDPOINTS = {
        "162.159.192.1:2408", "162.159.193.1:2408", "162.159.192.5:500", "162.159.195.1:4500", "162.159.192.1:1701",
    };

    private final WireGuard wg;
    private final TcpStack stack;
    private final Socks socks;

    private Warp(WireGuard wg, TcpStack stack, Socks socks) {
        this.wg = wg;
        this.stack = stack;
        this.socks = socks;
    }

    /** Load or register the account in dir, then bring the tunnel up (blocking, up to ~20 s). */
    public static Warp start(File dir) throws IOException {
        Map<String, Object> acc = loadOrRegister(dir);
        byte[] priv = B64.decode(Json.str(acc, "private_key"));
        byte[] peer = B64.decode(Json.str(acc, "peer_public_key"));
        byte[] reserved = B64.decode(Json.str(acc, "reserved"));
        byte[] v4 = InetAddress.getByName(Json.str(acc, "v4")).getAddress();
        TcpStack stack = new TcpStack(v4);
        WireGuard wg = new WireGuard(priv, peer, reserved, endpoints(Json.str(acc, "endpoint")), stack);
        stack.attach(wg);
        try {
            wg.connect(20000);
        } catch (IOException e) {
            wg.close();
            stack.close();
            throw e;
        }
        return new Warp(wg, stack, new Socks(stack));
    }

    /** SOCKS proxy for HttpURLConnection / sockets that should go through WARP. */
    public Proxy proxy() {
        return new Proxy(Proxy.Type.SOCKS, new InetSocketAddress("127.0.0.1", socks.port()));
    }

    public int socksPort() {
        return socks.port();
    }

    /** The UDP socket carrying the tunnel (for VpnService.protect when a system VPN is active). */
    public java.net.DatagramSocket udpSocket() {
        return wg.socket();
    }

    public void stop() {
        socks.close();
        stack.close();
        wg.close();
    }

    /** Asks Cloudflare which address it sees: {ip, "on"/"off"}. */
    public String[] trace() throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL("https://www.cloudflare.com/cdn-cgi/trace").openConnection(proxy());
        c.setConnectTimeout(15000);
        c.setReadTimeout(15000);
        String body = readAll(c.getInputStream());
        String ip = "", warp = "off";
        for (String line : body.split("\n")) {
            if (line.startsWith("ip=")) ip = line.substring(3);
            if (line.startsWith("warp=")) warp = line.substring(5);
        }
        return new String[] {ip, warp};
    }

    /** Forget the account (a new one is registered on the next start). */
    public static void forget(File dir) {
        new File(dir, "warp.json").delete();
    }

    @SuppressWarnings("unchecked")
    private static Map<String, Object> loadOrRegister(File dir) throws IOException {
        File f = new File(dir, "warp.json");
        if (f.isFile()) {
            try {
                Object o = Json.parse(readAll(new FileInputStream(f)));
                if (o instanceof Map && Json.str(o, "private_key") != null) return (Map<String, Object>) o;
            } catch (RuntimeException ignored) {
                // corrupt: register again
            }
        }
        Map<String, Object> acc = register();
        dir.mkdirs();
        File tmp = new File(dir, "warp.json.tmp");
        OutputStream out = new FileOutputStream(tmp);
        try {
            out.write(Json.write(acc).getBytes("UTF-8"));
        } finally {
            out.close();
        }
        tmp.setReadable(false, false);
        tmp.setReadable(true, true);
        if (!tmp.renameTo(f)) throw new IOException("can't save " + f);
        return acc;
    }

    private static Map<String, Object> register() throws IOException {
        byte[] priv = X25519.newPrivateKey();
        byte[] pub = X25519.publicKey(priv);
        SimpleDateFormat fmt = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US);
        fmt.setTimeZone(TimeZone.getTimeZone("UTC"));
        String body = Json.write(Json.obj("key", B64.encode(pub), "install_id", "", "fcm_token", "",
                "tos", fmt.format(new Date()), "model", "PC", "serial_number", "", "locale", "en_US"));
        HttpURLConnection c = (HttpURLConnection) new URL(REG_URL).openConnection();
        c.setConnectTimeout(20000);
        c.setReadTimeout(20000);
        c.setRequestMethod("POST");
        c.setDoOutput(true);
        c.setRequestProperty("User-Agent", "okhttp/3.12.1");
        c.setRequestProperty("CF-Client-Version", "a-6.30-3596");
        c.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
        OutputStream o = c.getOutputStream();
        o.write(body.getBytes("UTF-8"));
        o.close();
        int code = c.getResponseCode();
        if (code / 100 != 2) throw new IOException("WARP registration failed: HTTP " + code);
        Object v = Json.parse(readAll(c.getInputStream()));
        if (Json.at(v, "result") != null) v = Json.at(v, "result");
        Object cfg = Json.at(v, "config");
        String peerKey = Json.str(cfg, "peers", 0, "public_key");
        String v4 = Json.str(cfg, "interface", "addresses", "v4");
        if (peerKey == null || v4 == null) throw new IOException("WARP registration: unexpected reply");
        String endpoint = Json.str(cfg, "peers", 0, "endpoint", "host");
        byte[] reserved = new byte[3];
        String cid = Json.str(cfg, "client_id");
        if (cid != null) {
            byte[] b = B64.decode(cid);
            if (b.length >= 3) System.arraycopy(b, 0, reserved, 0, 3);
        }
        return Json.obj("private_key", B64.encode(priv), "peer_public_key", peerKey,
                "endpoint", endpoint == null ? FALLBACK_ENDPOINTS[0] : endpoint, "v4", v4,
                "reserved", B64.encode(reserved), "id", Json.str(v, "id"), "token", Json.str(v, "token"));
    }

    private static List<InetSocketAddress> endpoints(String ep) {
        List<InetSocketAddress> v = new ArrayList<InetSocketAddress>();
        if (ep != null) {
            int colon = ep.lastIndexOf(':');
            if (colon > 0) {
                try {
                    for (InetAddress a : InetAddress.getAllByName(ep.substring(0, colon))) {
                        if (a instanceof java.net.Inet4Address) {
                            InetSocketAddress s = new InetSocketAddress(a, Integer.parseInt(ep.substring(colon + 1)));
                            if (!v.contains(s)) v.add(s);
                        }
                    }
                } catch (IOException | NumberFormatException ignored) {
                    // fall back to the fixed list
                }
            }
        }
        for (String e : FALLBACK_ENDPOINTS) {
            int colon = e.indexOf(':');
            InetSocketAddress s = new InetSocketAddress(e.substring(0, colon), Integer.parseInt(e.substring(colon + 1)));
            if (!v.contains(s)) v.add(s);
        }
        return v;
    }

    static String readAll(InputStream in) throws IOException {
        try {
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) b.write(buf, 0, n);
            return b.toString("UTF-8");
        } finally {
            in.close();
        }
    }

    /** Base64 (java.util.Base64 needs Android 8; the app supports Android 7). */
    static final class B64 {
        private static final String A = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";

        static String encode(byte[] b) {
            StringBuilder s = new StringBuilder();
            for (int i = 0; i < b.length; i += 3) {
                int n = (b[i] & 0xff) << 16 | (i + 1 < b.length ? (b[i + 1] & 0xff) << 8 : 0) | (i + 2 < b.length ? b[i + 2] & 0xff : 0);
                s.append(A.charAt(n >> 18)).append(A.charAt((n >> 12) & 63));
                s.append(i + 1 < b.length ? A.charAt((n >> 6) & 63) : '=');
                s.append(i + 2 < b.length ? A.charAt(n & 63) : '=');
            }
            return s.toString();
        }

        static byte[] decode(String s) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            int acc = 0, bits = 0;
            for (int i = 0; i < s.length(); i++) {
                char c = s.charAt(i);
                int v = c == '-' ? 62 : c == '_' ? 63 : A.indexOf(c);
                if (v < 0) continue;
                acc = (acc << 6) | v;
                bits += 6;
                if (bits >= 8) {
                    bits -= 8;
                    out.write((acc >> bits) & 0xff);
                }
            }
            return out.toByteArray();
        }
    }
}
