package com.sori.plus.net;

import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.security.SecureRandom;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.TreeMap;

/**
 * A small IPv4 TCP client stack on top of a WireGuard tunnel (korimako uses smoltcp for this).
 * Only outgoing connections. Receive side: in-order delivery with out-of-order buffering, window
 * scaling, immediate ACKs. Send side: retransmission with exponential backoff, peer-window bound.
 */
final class TcpStack implements WireGuard.Receiver {
    static final int MTU = 1280;
    private static final int MSS = MTU - 40;
    private static final int RCV_SHIFT = 5;
    private static final int RCV_CAP = 1 << 21; // 2 MiB per connection
    private static final int SYN = 0x02, ACK = 0x10, FIN = 0x01, RST = 0x04, PSH = 0x08;

    private final byte[] localIp;
    private WireGuard wg;
    private final Map<Long, Conn> conns = new HashMap<Long, Conn>();
    private final SecureRandom random = new SecureRandom();
    private volatile boolean closed;

    TcpStack(byte[] localIp) {
        this.localIp = localIp;
        Thread t = new Thread(new Runnable() {
            public void run() {
                timerLoop();
            }
        }, "warp-tcp");
        t.setDaemon(true);
        t.start();
    }

    void attach(WireGuard wg) {
        this.wg = wg;
    }

    void close() {
        closed = true;
        Conn[] all;
        synchronized (conns) {
            all = conns.values().toArray(new Conn[0]);
        }
        for (Conn c : all) {
            synchronized (c) {
                c.fail("tunnel closed");
            }
        }
    }

    Conn connect(InetAddress addr, int port, int timeoutMs) throws IOException {
        if (!(addr instanceof Inet4Address)) throw new IOException("WARP tunnel: IPv4 only");
        Conn c;
        synchronized (conns) {
            int lport;
            do {
                lport = 20000 + random.nextInt(40000);
            } while (conns.containsKey(key(addr.getAddress(), port, lport)));
            c = new Conn(addr.getAddress(), port, lport);
            conns.put(key(c.rip, port, lport), c);
        }
        c.open(timeoutMs);
        return c;
    }

    private static long key(byte[] ip, int rport, int lport) {
        long a = ((ip[0] & 0xffL) << 24) | ((ip[1] & 0xff) << 16) | ((ip[2] & 0xff) << 8) | (ip[3] & 0xff);
        return (a << 32) | ((long) rport << 16) | lport;
    }

    public void onPacket(byte[] p, int off, int len) {
        if (len < 40 || (p[off] >> 4) != 4 || p[off + 9] != 6) return;
        int ihl = (p[off] & 0x0f) * 4;
        int t = off + ihl;
        byte[] src = {p[off + 12], p[off + 13], p[off + 14], p[off + 15]};
        int sport = u16(p, t), dport = u16(p, t + 2);
        Conn c;
        synchronized (conns) {
            c = conns.get(key(src, sport, dport));
        }
        if (c == null) return;
        int doff = ((p[t + 12] >> 4) & 0x0f) * 4;
        c.onSegment(p, t, (int) u32(p, t + 4), (int) u32(p, t + 8), p[t + 13] & 0xff, u16(p, t + 14), doff, off + len - (t + doff));
    }

    private void timerLoop() {
        while (!closed) {
            try {
                Thread.sleep(50);
            } catch (InterruptedException e) {
                return;
            }
            Conn[] all;
            synchronized (conns) {
                all = conns.values().toArray(new Conn[0]);
            }
            long now = System.currentTimeMillis();
            for (Conn c : all) c.tick(now);
        }
    }

    private void remove(Conn c) {
        synchronized (conns) {
            conns.remove(key(c.rip, c.rport, c.lport));
        }
    }

    /** One TCP connection, usable through its input/output streams. */
    final class Conn {
        final byte[] rip;
        final int rport, lport;
        // send side (sequence numbers are 32-bit, compared with signed differences)
        private int iss, sndUna, sndNxt;
        private long sndWnd = 65535;
        private int sndShift, peerMss = 536;
        private final Buf out = new Buf(); // bytes from sndUna onwards
        private boolean finQueued, finSent, finAcked;
        private long rto = 1000, retransmitAt;
        private int retries;
        // receive side
        private int rcvNxt;
        private final Buf in = new Buf();
        private final TreeMap<Integer, byte[]> ooo = new TreeMap<Integer, byte[]>();
        private boolean finReceived, established;
        private String error;
        private int lastAdvertised;
        private int readTimeoutMs;
        private boolean released;

        Conn(byte[] rip, int rport, int lport) {
            this.rip = rip;
            this.rport = rport;
            this.lport = lport;
        }

        synchronized void open(int timeoutMs) throws IOException {
            iss = random.nextInt();
            sndUna = iss;
            sndNxt = iss + 1;
            emit(iss, SYN, null, 0, 0, true);
            retransmitAt = System.currentTimeMillis() + rto;
            long end = System.currentTimeMillis() + timeoutMs;
            while (!established && error == null) {
                long left = end - System.currentTimeMillis();
                if (left <= 0) {
                    fail("connect timed out");
                    break;
                }
                waitFor(left);
            }
            if (error != null) throw new IOException(error);
        }

        synchronized void onSegment(byte[] p, int t, int seq, int ack, int flags, int win, int doff, int dataLen) {
            if ((flags & RST) != 0) {
                fail("connection reset");
                return;
            }
            if (!established) {
                if ((flags & (SYN | ACK)) != (SYN | ACK) || ack != iss + 1) return;
                parseOptions(p, t + 20, doff - 20);
                rcvNxt = seq + 1;
                sndUna = ack;
                established = true;
                retries = 0;
                rto = 1000;
                retransmitAt = 0;
                sndWnd = (long) win << sndShift;
                emit(sndNxt, ACK, null, 0, 0, false);
                pump();
                notifyAll();
                return;
            }
            if ((flags & ACK) != 0) {
                int acked = ack - sndUna;
                int inFlight = sndNxt - sndUna;
                if (acked > 0 && acked <= inFlight) {
                    int dataAcked = Math.min(acked, out.size());
                    out.skip(dataAcked);
                    sndUna = ack;
                    if (finSent && sndUna == sndNxt) finAcked = true;
                    retries = 0;
                    rto = 1000;
                    retransmitAt = sndUna == sndNxt ? 0 : System.currentTimeMillis() + rto;
                    notifyAll();
                }
                sndWnd = (long) win << sndShift;
            }
            boolean needAck = false;
            if (dataLen > 0) {
                needAck = true;
                int dataOff = t + doff;
                int rel = seq - rcvNxt;
                if (rel <= 0 && rel + dataLen > 0) {
                    int skip = -rel;
                    in.write(p, dataOff + skip, dataLen - skip);
                    rcvNxt += dataLen - skip;
                    drainOoo();
                    notifyAll();
                } else if (rel > 0 && rel < RCV_CAP && !ooo.containsKey(seq)) {
                    byte[] d = new byte[dataLen];
                    System.arraycopy(p, dataOff, d, 0, dataLen);
                    ooo.put(seq, d);
                }
            }
            if ((flags & FIN) != 0 && seq + dataLen == rcvNxt && !finReceived) {
                finReceived = true;
                rcvNxt++;
                needAck = true;
                notifyAll();
            }
            if (needAck) emit(sndNxt, ACK, null, 0, 0, false);
            pump();
            maybeRelease();
        }

        private void drainOoo() {
            Iterator<Map.Entry<Integer, byte[]>> it = ooo.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry<Integer, byte[]> e = it.next();
                int rel = e.getKey() - rcvNxt;
                byte[] d = e.getValue();
                if (rel > 0) continue;
                it.remove();
                if (rel + d.length > 0) {
                    in.write(d, -rel, d.length + rel);
                    rcvNxt += d.length + rel;
                    it = ooo.entrySet().iterator();
                }
            }
        }

        private void parseOptions(byte[] p, int i, int len) {
            int end = i + len;
            boolean scale = false;
            while (i < end) {
                int kind = p[i] & 0xff;
                if (kind == 0) break;
                if (kind == 1) {
                    i++;
                    continue;
                }
                if (i + 1 >= end) break;
                int l = p[i + 1] & 0xff;
                if (l < 2) break;
                if (kind == 2 && l == 4) peerMss = u16(p, i + 2);
                if (kind == 3 && l == 3) {
                    sndShift = Math.min(14, p[i + 2] & 0xff);
                    scale = true;
                }
                i += l;
            }
            if (!scale) {
                sndShift = 0;
                shiftDisabled = true;
            }
        }

        private boolean shiftDisabled;

        /** Send queued data (and FIN) within the peer's window. */
        private void pump() {
            if (!established || error != null) return;
            int mss = Math.min(MSS, peerMss);
            while (true) {
                int inFlight = sndNxt - sndUna;
                int unsent = out.size() - inFlight;
                long room = Math.min(sndWnd, 256 * 1024) - inFlight;
                if (unsent <= 0 || room <= 0) break;
                int n = (int) Math.min(Math.min(unsent, mss), room);
                byte[] d = out.peek(inFlight, n);
                emit(sndNxt, ACK | PSH, d, 0, n, false);
                sndNxt += n;
                if (retransmitAt == 0) retransmitAt = System.currentTimeMillis() + rto;
            }
            if (finQueued && !finSent && sndNxt - sndUna == out.size()) {
                emit(sndNxt, ACK | FIN, null, 0, 0, false);
                sndNxt++;
                finSent = true;
                if (retransmitAt == 0) retransmitAt = System.currentTimeMillis() + rto;
            }
        }

        synchronized void tick(long now) {
            if (error != null || retransmitAt == 0 || now < retransmitAt) return;
            if (++retries > 8) {
                fail("connection timed out");
                return;
            }
            rto = Math.min(rto * 2, 16000);
            retransmitAt = now + rto;
            if (!established) {
                emit(iss, SYN, null, 0, 0, true);
                return;
            }
            int inFlight = sndNxt - sndUna;
            int dataInFlight = Math.min(inFlight, out.size());
            if (dataInFlight > 0) {
                int n = Math.min(dataInFlight, Math.min(MSS, peerMss));
                emit(sndUna, ACK | PSH, out.peek(0, n), 0, n, false);
            } else if (finSent && !finAcked) {
                emit(sndNxt - 1, ACK | FIN, null, 0, 0, false);
            }
        }

        private int window() {
            long free = Math.max(0, RCV_CAP - in.size());
            int shift = shiftDisabled ? 0 : RCV_SHIFT;
            return (int) Math.min(65535, free >> shift);
        }

        private void emit(int seq, int flags, byte[] d, int off, int n, boolean syn) {
            int optLen = syn ? 8 : 0;
            int tcpLen = 20 + optLen + n;
            byte[] pk = new byte[20 + tcpLen];
            pk[0] = 0x45;
            put16(pk, 2, pk.length);
            put16(pk, 4, random.nextInt(65536));
            pk[6] = 0x40; // don't fragment
            pk[8] = 64;
            pk[9] = 6;
            System.arraycopy(localIp, 0, pk, 12, 4);
            System.arraycopy(rip, 0, pk, 16, 4);
            put16(pk, 10, checksum(pk, 0, 20, 0));
            int t = 20;
            put16(pk, t, lport);
            put16(pk, t + 2, rport);
            put32(pk, t + 4, seq);
            if ((flags & ACK) != 0) put32(pk, t + 8, rcvNxt);
            pk[t + 12] = (byte) (((20 + optLen) / 4) << 4);
            pk[t + 13] = (byte) flags;
            int w = syn ? 65535 : window();
            lastAdvertised = w;
            put16(pk, t + 14, w);
            if (syn) {
                pk[t + 20] = 2;
                pk[t + 21] = 4;
                put16(pk, t + 22, MSS);
                pk[t + 24] = 1; // NOP
                pk[t + 25] = 3;
                pk[t + 26] = 3;
                pk[t + 27] = RCV_SHIFT;
            }
            if (n > 0) System.arraycopy(d, off, pk, t + 20 + optLen, n);
            long pseudo = sum(pk, 12, 8) + 6 + tcpLen;
            put16(pk, t + 16, checksum(pk, t, tcpLen, pseudo));
            try {
                wg.send(pk, 0, pk.length);
            } catch (IOException e) {
                // lost like any packet; retransmission covers it
            }
        }

        private void fail(String why) {
            if (error == null) error = why;
            notifyAll();
            remove(this);
        }

        private void maybeRelease() {
            if (!released && finReceived && finAcked) {
                released = true;
                remove(this);
            }
        }

        private void waitFor(long ms) {
            try {
                wait(ms);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                error = error == null ? "interrupted" : error;
            }
        }

        // ---- stream side ----

        synchronized int read(byte[] b, int off, int len) throws IOException {
            long end = readTimeoutMs > 0 ? System.currentTimeMillis() + readTimeoutMs : Long.MAX_VALUE;
            while (in.size() == 0) {
                if (finReceived) return -1;
                if (error != null) throw new IOException(error);
                long left = end - System.currentTimeMillis();
                if (left <= 0) throw new java.net.SocketTimeoutException("read timed out");
                waitFor(Math.min(left, 1000));
                if (Thread.currentThread().isInterrupted()) throw new InterruptedIOException();
            }
            int n = in.read(b, off, len);
            // Window update once a good share of the buffer has been freed.
            if (window() - lastAdvertised >= (RCV_CAP >> (shiftDisabled ? 0 : RCV_SHIFT)) / 4 || lastAdvertised == 0) {
                emit(sndNxt, ACK, null, 0, 0, false);
            }
            return n;
        }

        synchronized void write(byte[] b, int off, int len) throws IOException {
            while (len > 0) {
                if (error != null) throw new IOException(error);
                if (finQueued) throw new IOException("socket closed");
                while (out.size() >= 512 * 1024 && error == null) waitFor(1000);
                int n = Math.min(len, 64 * 1024);
                out.write(b, off, n);
                off += n;
                len -= n;
                pump();
            }
        }

        synchronized void shutdownOutput() {
            if (!finQueued) {
                finQueued = true;
                pump();
            }
        }

        synchronized void close() {
            shutdownOutput();
            if (!finReceived) {
                // Tell the server we're gone; nobody will read the rest.
                if (established && error == null) emit(sndNxt, RST | ACK, null, 0, 0, false);
                fail("closed");
            }
        }

        synchronized void setReadTimeout(int ms) {
            readTimeoutMs = ms;
        }

        InputStream inputStream() {
            return new InputStream() {
                public int read() throws IOException {
                    byte[] one = new byte[1];
                    return Conn.this.read(one, 0, 1) < 0 ? -1 : one[0] & 0xff;
                }

                public int read(byte[] b, int off, int len) throws IOException {
                    return len == 0 ? 0 : Conn.this.read(b, off, len);
                }

                public void close() {
                    Conn.this.close();
                }
            };
        }

        OutputStream outputStream() {
            return new OutputStream() {
                public void write(int b) throws IOException {
                    Conn.this.write(new byte[] {(byte) b}, 0, 1);
                }

                public void write(byte[] b, int off, int len) throws IOException {
                    Conn.this.write(b, off, len);
                }

                public void close() {
                    Conn.this.shutdownOutput();
                }
            };
        }
    }

    /** Growable FIFO byte buffer. */
    private static final class Buf {
        private byte[] a = new byte[4096];
        private int head, size;

        int size() {
            return size;
        }

        void write(byte[] b, int off, int n) {
            if (head + size + n > a.length) {
                byte[] na = a.length >= size + n ? a : new byte[Math.max(a.length * 2, size + n)];
                System.arraycopy(a, head, na, 0, size);
                a = na;
                head = 0;
            }
            System.arraycopy(b, off, a, head + size, n);
            size += n;
        }

        int read(byte[] b, int off, int n) {
            n = Math.min(n, size);
            System.arraycopy(a, head, b, off, n);
            skip(n);
            return n;
        }

        void skip(int n) {
            head += n;
            size -= n;
            if (size == 0) head = 0;
        }

        byte[] peek(int from, int n) {
            byte[] r = new byte[n];
            System.arraycopy(a, head + from, r, 0, n);
            return r;
        }
    }

    // ---- packet helpers ----

    static int u16(byte[] b, int i) {
        return ((b[i] & 0xff) << 8) | (b[i + 1] & 0xff);
    }

    static long u32(byte[] b, int i) {
        return ((long) u16(b, i) << 16) | u16(b, i + 2);
    }

    static void put16(byte[] b, int i, int v) {
        b[i] = (byte) (v >>> 8);
        b[i + 1] = (byte) v;
    }

    static void put32(byte[] b, int i, int v) {
        put16(b, i, v >>> 16);
        put16(b, i + 2, v);
    }

    private static long sum(byte[] b, int off, int len) {
        long s = 0;
        int i = off;
        for (; i + 1 < off + len; i += 2) s += u16(b, i);
        if (i < off + len) s += (b[i] & 0xff) << 8;
        return s;
    }

    private static int checksum(byte[] b, int off, int len, long initial) {
        long s = initial + sum(b, off, len);
        while ((s >>> 16) != 0) s = (s & 0xffff) + (s >>> 16);
        return (int) (~s & 0xffff);
    }
}
