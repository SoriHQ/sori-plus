package com.sori.plus;

import com.sori.plus.yt.Yt;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.HashMap;
import java.util.Map;

/**
 * Local HTTP server the player streams from (korimako's src/proxy.rs): GET /yt/<videoId> with
 * Range support. Resolves the song with the mini yt-dlp, fetches it from YouTube in chunks
 * (through WARP when the stream came that way), and re-resolves when a link expires.
 */
final class StreamProxy {
    private static final long CHUNK = 2L << 20;

    interface Resolver {
        Yt yt();
    }

    private final ServerSocket server;
    private final Resolver resolver;
    private final Map<String, Yt.Stream> cache = new HashMap<String, Yt.Stream>();

    StreamProxy(Resolver resolver) throws IOException {
        this.resolver = resolver;
        server = new ServerSocket(0, 16, InetAddress.getByName("127.0.0.1"));
        Thread t = new Thread(new Runnable() {
            public void run() {
                while (!server.isClosed()) {
                    try {
                        final Socket s = server.accept();
                        Thread h = new Thread(new Runnable() {
                            public void run() {
                                handle(s);
                            }
                        }, "yt-proxy-conn");
                        h.setDaemon(true);
                        h.start();
                    } catch (IOException e) {
                        return;
                    }
                }
            }
        }, "yt-proxy");
        t.setDaemon(true);
        t.start();
    }

    int port() {
        return server.getLocalPort();
    }

    private Yt.Stream stream(String id, boolean fresh) throws IOException {
        synchronized (cache) {
            Yt.Stream s = cache.get(id);
            if (!fresh && s != null && s.expiresAt - System.currentTimeMillis() > 60_000) return s;
        }
        Yt.Stream s = resolver.yt().stream(id);
        Streaming.log("stream " + id + ": itag " + s.itag + ", " + s.size + " bytes, " + (s.viaWarp ? "through WARP" : "direct"));
        synchronized (cache) {
            cache.put(id, s);
        }
        return s;
    }

    private void handle(Socket s) {
        try {
            s.setSoTimeout(60_000);
            InputStream in = s.getInputStream();
            OutputStream out = s.getOutputStream();
            String head = readHead(in);
            String[] lines = head.split("\r\n");
            String[] first = lines[0].split(" ");
            if (first.length < 2) return;
            boolean headOnly = "HEAD".equals(first[0]);
            String path = first[1];
            long from = 0, to = -1;
            boolean ranged = false;
            for (String l : lines) {
                int c = l.indexOf(':');
                if (c > 0 && l.substring(0, c).trim().equalsIgnoreCase("range")) {
                    String v = l.substring(c + 1).trim();
                    if (v.startsWith("bytes=")) {
                        String[] r = v.substring(6).split("-", -1);
                        try {
                            from = Long.parseLong(r[0].trim());
                            if (r.length > 1 && !r[1].trim().isEmpty()) to = Long.parseLong(r[1].trim());
                            ranged = true;
                        } catch (NumberFormatException ignored) {
                            // whole file
                        }
                    }
                }
            }
            if (!path.startsWith("/yt/")) {
                reply(out, "404 Not Found");
                return;
            }
            String id = path.substring(4);
            int q = id.indexOf('?');
            if (q >= 0) id = id.substring(0, q);
            Yt.Stream st;
            try {
                st = stream(id, false);
            } catch (IOException e) {
                Streaming.log("resolve " + id + ": " + e.getMessage());
                reply(out, "502 Bad Gateway");
                return;
            }
            long total = st.size;
            if (total <= 0) {
                reply(out, "502 Bad Gateway");
                return;
            }
            if (to < 0 || to >= total) to = total - 1;
            if (from > to) {
                out.write(("HTTP/1.1 416 Range Not Satisfiable\r\nContent-Range: bytes */" + total + "\r\nContent-Length: 0\r\nConnection: close\r\n\r\n").getBytes("US-ASCII"));
                return;
            }
            String mime = st.mime.split(";")[0].trim();
            StringBuilder h = new StringBuilder();
            h.append(ranged ? "HTTP/1.1 206 Partial Content\r\n" : "HTTP/1.1 200 OK\r\n");
            h.append("Content-Type: ").append(mime).append("\r\n");
            h.append("Accept-Ranges: bytes\r\n");
            h.append("Content-Length: ").append(to - from + 1).append("\r\n");
            if (ranged) h.append("Content-Range: bytes ").append(from).append('-').append(to).append('/').append(total).append("\r\n");
            h.append("Connection: close\r\n\r\n");
            out.write(h.toString().getBytes("US-ASCII"));
            out.flush();
            if (headOnly) return;
            Streaming.log("serve " + id + " " + first[0] + " " + from + "-" + to + "/" + total);
            long started = System.currentTimeMillis();
            byte[] buf = new byte[32768];
            long pos = from;
            int failures = 0;
            while (pos <= to) {
                long end = Math.min(to, pos + CHUNK - 1);
                HttpURLConnection c = null;
                try {
                    c = resolver.yt().openStream(st, pos, end);
                    int code = c.getResponseCode();
                    if (code != 206 && code != 200) throw new IOException("upstream HTTP " + code);
                    InputStream up = c.getInputStream();
                    int n;
                    while (pos <= end && (n = up.read(buf, 0, (int) Math.min(buf.length, end - pos + 1))) > 0) {
                        out.write(buf, 0, n);
                        pos += n;
                    }
                    failures = 0;
                } catch (IOException e) {
                    if (e instanceof java.net.SocketException && isClientGone(e)) {
                        Streaming.log("player closed " + id + " at " + pos + " after " + (System.currentTimeMillis() - started) + " ms");
                        return;
                    }
                    if (++failures > 3) throw e;
                    Streaming.log("chunk at " + pos + " failed (" + e.getMessage() + "), re-resolving");
                    Yt.Stream fresh = resolver.yt().restream(id, st);
                    Streaming.log("stream " + id + ": itag " + fresh.itag + ", " + fresh.size + " bytes, " + (fresh.viaWarp ? "through WARP" : "direct") + " (fresh visitor)");
                    synchronized (cache) {
                        cache.put(id, fresh);
                    }
                    if (fresh.size != total) throw new IOException("YouTube switched to a different stream");
                    st = fresh;
                } finally {
                    if (c != null) c.disconnect();
                }
            }
            out.flush();
            Streaming.log("served " + id + " " + from + "-" + to + " in " + (System.currentTimeMillis() - started) + " ms");
        } catch (IOException e) {
            Streaming.log("proxy " + e);
            // player went away (seek / skip) or upstream failed for good
        } finally {
            try {
                s.close();
            } catch (IOException ignored) {
            }
        }
    }

    private static boolean isClientGone(IOException e) {
        String m = String.valueOf(e.getMessage());
        return m.contains("Broken pipe") || m.contains("reset") || m.contains("EPIPE");
    }

    private static String readHead(InputStream in) throws IOException {
        StringBuilder b = new StringBuilder();
        int c;
        while ((c = in.read()) >= 0) {
            b.append((char) c);
            if (b.length() > 16384) throw new IOException("header too long");
            int n = b.length();
            if (n >= 4 && b.charAt(n - 1) == '\n' && b.charAt(n - 2) == '\r' && b.charAt(n - 3) == '\n' && b.charAt(n - 4) == '\r') break;
        }
        return b.toString();
    }

    private static void reply(OutputStream out, String status) throws IOException {
        out.write(("HTTP/1.1 " + status + "\r\nContent-Length: 0\r\nConnection: close\r\n\r\n").getBytes("US-ASCII"));
    }
}
