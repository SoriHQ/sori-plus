package com.sori.plus.net;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetSocketAddress;
import java.net.SocketTimeoutException;
import java.security.SecureRandom;
import java.util.List;

/**
 * Userspace WireGuard initiator for one peer (the WARP server). Carries IP packets: send() takes
 * an IP packet, received IP packets go to the Receiver. Mirrors what korimako gets from boringtun,
 * including WARP's "reserved" bytes (bytes 1-3 of every message carry the account's client id).
 */
final class WireGuard {
    interface Receiver {
        void onPacket(byte[] ip, int off, int len);
    }

    private static final byte[] CONSTRUCTION = bytes("Noise_IKpsk2_25519_ChaChaPoly_BLAKE2s");
    private static final byte[] IDENTIFIER = bytes("WireGuard v1 zx2c4 Jason@zx2c4.com");
    private static final byte[] LABEL_MAC1 = bytes("mac1----");
    private static final long REKEY_AFTER_MS = 120_000;
    private static final long REJECT_AFTER_MS = 180_000;
    private static final long REKEY_TIMEOUT_MS = 5_000;
    private static final long KEEPALIVE_MS = 25_000;

    private final byte[] staticPriv, staticPub, peerPub, reserved;
    private final List<InetSocketAddress> endpoints;
    private final Receiver receiver;
    private final SecureRandom random = new SecureRandom();
    private final DatagramSocket udp;
    private volatile boolean closed;
    private int endpointIndex;

    /** A pending handshake we initiated. */
    private int hsIndex;
    private byte[] hsEphPriv, hsChain, hsHash;
    private long hsSentAt;

    /** Current and previous transport sessions. */
    private Session current, previous;
    private long lastSentAt;
    private final Object handshakeDone = new Object();

    private static final class Session {
        final int localIndex, remoteIndex;
        final byte[] sendKey, recvKey;
        final long created = System.currentTimeMillis();
        long sendCounter;
        final Replay replay = new Replay();

        Session(int localIndex, int remoteIndex, byte[] sendKey, byte[] recvKey) {
            this.localIndex = localIndex;
            this.remoteIndex = remoteIndex;
            this.sendKey = sendKey;
            this.recvKey = recvKey;
        }
    }

    WireGuard(byte[] staticPriv, byte[] peerPub, byte[] reserved, List<InetSocketAddress> endpoints, Receiver receiver) throws IOException {
        this.staticPriv = staticPriv;
        this.staticPub = X25519.publicKey(staticPriv);
        this.peerPub = peerPub;
        this.reserved = reserved;
        this.endpoints = endpoints;
        this.receiver = receiver;
        this.udp = new DatagramSocket();
        udp.setSoTimeout(1000);
        Thread rx = new Thread(new Runnable() {
            public void run() {
                receiveLoop();
            }
        }, "warp-rx");
        rx.setDaemon(true);
        rx.start();
        Thread timers = new Thread(new Runnable() {
            public void run() {
                timerLoop();
            }
        }, "warp-timers");
        timers.setDaemon(true);
        timers.start();
    }

    /** The UDP socket, so a VPN-aware caller can exclude it from its own tunnel. */
    DatagramSocket socket() {
        return udp;
    }

    /** Handshake (trying each endpoint in turn) until a session exists or the timeout passes. */
    void connect(long timeoutMs) throws IOException {
        long end = System.currentTimeMillis() + timeoutMs;
        while (true) {
            long now = System.currentTimeMillis();
            synchronized (this) {
                if (current != null) return;
                if (now >= end) throw new IOException("WARP: no handshake response from Cloudflare");
                if (now - hsSentAt >= REKEY_TIMEOUT_MS) {
                    if (hsSentAt != 0) endpointIndex = (endpointIndex + 1) % endpoints.size();
                    initiate();
                }
            }
            synchronized (handshakeDone) {
                try {
                    handshakeDone.wait(Math.min(500, end - now));
                } catch (InterruptedException e) {
                    throw new IOException("interrupted");
                }
            }
        }
    }

    void close() {
        closed = true;
        udp.close();
    }

    /** Encrypt and send one IP packet. */
    void send(byte[] ip, int off, int len) throws IOException {
        Session s;
        long ctr;
        synchronized (this) {
            s = current;
            if (s == null || System.currentTimeMillis() - s.created > REJECT_AFTER_MS) {
                if (System.currentTimeMillis() - hsSentAt >= REKEY_TIMEOUT_MS) initiate();
                throw new IOException("WARP: no session");
            }
            ctr = s.sendCounter++;
            lastSentAt = System.currentTimeMillis();
        }
        int padded = (len + 15) & ~15;
        byte[] plain = new byte[padded];
        System.arraycopy(ip, off, plain, 0, len);
        byte[] sealed = ChaChaPoly.seal(s.sendKey, ctr, plain, 0, padded, null);
        byte[] msg = new byte[16 + sealed.length];
        msg[0] = 4;
        putLe32(msg, 4, s.remoteIndex);
        ChaChaPoly.put64(msg, 8, ctr);
        System.arraycopy(sealed, 0, msg, 16, sealed.length);
        transmit(msg);
    }

    private void transmit(byte[] msg) throws IOException {
        System.arraycopy(reserved, 0, msg, 1, 3);
        udp.send(new DatagramPacket(msg, msg.length, endpoints.get(endpointIndex)));
    }

    // ---- handshake (initiator side of Noise_IKpsk2) ----

    private synchronized void initiate() {
        try {
            byte[] chain = Blake2s.hash(CONSTRUCTION);
            byte[] hash = Blake2s.hash(Blake2s.hash(chain, IDENTIFIER), peerPub);
            byte[] ephPriv = X25519.newPrivateKey(), ephPub = X25519.publicKey(ephPriv);
            chain = Blake2s.kdf(1, chain, ephPub)[0];
            hash = Blake2s.hash(hash, ephPub);
            byte[][] ck = Blake2s.kdf(2, chain, X25519.dh(ephPriv, peerPub));
            chain = ck[0];
            byte[] encStatic = ChaChaPoly.seal(ck[1], 0, staticPub, 0, 32, hash);
            hash = Blake2s.hash(hash, encStatic);
            ck = Blake2s.kdf(2, chain, X25519.dh(staticPriv, peerPub));
            chain = ck[0];
            byte[] ts = tai64n();
            byte[] encTs = ChaChaPoly.seal(ck[1], 0, ts, 0, ts.length, hash);
            hash = Blake2s.hash(hash, encTs);

            int index = random.nextInt();
            byte[] msg = new byte[148];
            msg[0] = 1;
            putLe32(msg, 4, index);
            System.arraycopy(ephPub, 0, msg, 8, 32);
            System.arraycopy(encStatic, 0, msg, 40, 48);
            System.arraycopy(encTs, 0, msg, 88, 28);
            byte[] mac1 = Blake2s.mac(Blake2s.hash(LABEL_MAC1, peerPub), msg, 116);
            System.arraycopy(mac1, 0, msg, 116, 16);

            hsIndex = index;
            hsEphPriv = ephPriv;
            hsChain = chain;
            hsHash = hash;
            hsSentAt = System.currentTimeMillis();
            transmit(msg);
        } catch (IOException e) {
            hsSentAt = System.currentTimeMillis();
        }
    }

    private synchronized void onResponse(byte[] m, int len) {
        if (len != 92 || hsEphPriv == null || ChaChaPoly.le32(m, 8) != hsIndex) return;
        int remoteIndex = ChaChaPoly.le32(m, 4);
        byte[] ephR = new byte[32];
        System.arraycopy(m, 12, ephR, 0, 32);
        byte[] chain = Blake2s.kdf(1, hsChain, ephR)[0];
        byte[] hash = Blake2s.hash(hsHash, ephR);
        chain = Blake2s.kdf(1, chain, X25519.dh(hsEphPriv, ephR))[0];
        chain = Blake2s.kdf(1, chain, X25519.dh(staticPriv, ephR))[0];
        byte[][] ctk = Blake2s.kdf(3, chain, new byte[32]);
        chain = ctk[0];
        hash = Blake2s.hash(hash, ctk[1]);
        if (ChaChaPoly.open(ctk[2], 0, m, 44, 16, hash) == null) return;
        byte[][] keys = Blake2s.kdf(2, chain, new byte[0]);
        previous = current;
        current = new Session(hsIndex, remoteIndex, keys[0], keys[1]);
        hsEphPriv = null;
        try {
            send(new byte[0], 0, 0); // keepalive: confirms the session to the responder
        } catch (IOException ignored) {
        }
    }

    // ---- receive / timers ----

    private void receiveLoop() {
        byte[] buf = new byte[65536];
        DatagramPacket p = new DatagramPacket(buf, buf.length);
        while (!closed) {
            try {
                p.setLength(buf.length);
                udp.receive(p);
            } catch (SocketTimeoutException e) {
                continue;
            } catch (IOException e) {
                if (closed) return;
                continue;
            }
            int len = p.getLength();
            if (len < 4) continue;
            int type = buf[0];
            if (type == 2) {
                onResponse(buf, len);
                synchronized (handshakeDone) {
                    handshakeDone.notifyAll();
                }
            } else if (type == 4 && len >= 32) {
                onTransport(buf, len);
            }
            // type 3 (cookie reply, server under load): the retry timer re-handshakes.
        }
    }

    private void onTransport(byte[] m, int len) {
        int idx = ChaChaPoly.le32(m, 4);
        Session s;
        synchronized (this) {
            s = current != null && current.localIndex == idx ? current
                : previous != null && previous.localIndex == idx ? previous : null;
        }
        if (s == null) return;
        long ctr = (ChaChaPoly.le32(m, 8) & 0xffffffffL) | ((long) ChaChaPoly.le32(m, 12) << 32);
        byte[] plain = ChaChaPoly.open(s.recvKey, ctr, m, 16, len - 16, null);
        if (plain == null || !s.replay.accept(ctr)) return;
        if (plain.length == 0) return; // keepalive
        int ipLen = plain.length;
        if ((plain[0] >> 4) == 4 && plain.length >= 20) ipLen = Math.min(plain.length, ((plain[2] & 0xff) << 8) | (plain[3] & 0xff));
        receiver.onPacket(plain, 0, ipLen);
    }

    private void timerLoop() {
        while (!closed) {
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                return;
            }
            synchronized (this) {
                long now = System.currentTimeMillis();
                Session s = current;
                boolean pending = hsEphPriv != null;
                if (s != null && now - s.created > REKEY_AFTER_MS && (!pending || now - hsSentAt > REKEY_TIMEOUT_MS)) {
                    initiate();
                } else if (pending && s == null && now - hsSentAt > REKEY_TIMEOUT_MS) {
                    endpointIndex = (endpointIndex + 1) % endpoints.size();
                    initiate();
                } else if (s != null && now - lastSentAt > KEEPALIVE_MS) {
                    try {
                        send(new byte[0], 0, 0);
                    } catch (IOException ignored) {
                    }
                }
            }
        }
    }

    /** Sliding-window replay protection (RFC 6479 style, 2048 packets). */
    private static final class Replay {
        private final long[] bits = new long[32];
        private long highest = -1;

        synchronized boolean accept(long ctr) {
            if (ctr > highest) {
                long shift = ctr - highest;
                if (shift >= 2048) {
                    java.util.Arrays.fill(bits, 0);
                } else {
                    for (long i = highest + 1; i <= ctr; i++) clear(i);
                }
                highest = ctr;
                set(ctr);
                return true;
            }
            if (highest - ctr >= 2048 || get(ctr)) return false;
            set(ctr);
            return true;
        }

        private void set(long c) {
            bits[(int) ((c >>> 6) & 31)] |= 1L << (c & 63);
        }

        private void clear(long c) {
            bits[(int) ((c >>> 6) & 31)] &= ~(1L << (c & 63));
        }

        private boolean get(long c) {
            return (bits[(int) ((c >>> 6) & 31)] & (1L << (c & 63))) != 0;
        }
    }

    private static byte[] tai64n() {
        long ms = System.currentTimeMillis();
        long secs = 0x400000000000000aL + ms / 1000;
        int nanos = (int) (ms % 1000) * 1_000_000;
        byte[] t = new byte[12];
        for (int i = 0; i < 8; i++) t[i] = (byte) (secs >>> (56 - 8 * i));
        for (int i = 0; i < 4; i++) t[8 + i] = (byte) (nanos >>> (24 - 8 * i));
        return t;
    }

    static void putLe32(byte[] b, int i, int v) {
        b[i] = (byte) v;
        b[i + 1] = (byte) (v >>> 8);
        b[i + 2] = (byte) (v >>> 16);
        b[i + 3] = (byte) (v >>> 24);
    }

    private static byte[] bytes(String s) {
        try {
            return s.getBytes("US-ASCII");
        } catch (java.io.UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }
}
