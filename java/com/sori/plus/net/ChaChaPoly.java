package com.sori.plus.net;

/** ChaCha20-Poly1305 AEAD (RFC 8439) with WireGuard's nonce layout: 4 zero bytes + 64-bit counter. */
final class ChaChaPoly {
    private ChaChaPoly() {}

    static byte[] seal(byte[] key, long counter, byte[] plain, int off, int len, byte[] ad) {
        byte[] out = new byte[len + 16];
        int[] st = state(key, counter);
        chacha(st, 1, plain, off, out, 0, len);
        byte[] tag = tag(st, ad, out, 0, len);
        System.arraycopy(tag, 0, out, len, 16);
        return out;
    }

    /** Returns the plaintext, or null if the tag doesn't match. */
    static byte[] open(byte[] key, long counter, byte[] sealed, int off, int len, byte[] ad) {
        if (len < 16) return null;
        int n = len - 16;
        int[] st = state(key, counter);
        byte[] tag = tag(st, ad, sealed, off, n);
        int diff = 0;
        for (int i = 0; i < 16; i++) diff |= tag[i] ^ sealed[off + n + i];
        if (diff != 0) return null;
        byte[] out = new byte[n];
        chacha(st, 1, sealed, off, out, 0, n);
        return out;
    }

    private static int[] state(byte[] key, long counter) {
        int[] s = new int[16];
        s[0] = 0x61707865;
        s[1] = 0x3320646e;
        s[2] = 0x79622d32;
        s[3] = 0x6b206574;
        for (int i = 0; i < 8; i++) s[4 + i] = le32(key, 4 * i);
        s[13] = 0;
        s[14] = (int) counter;
        s[15] = (int) (counter >>> 32);
        return s;
    }

    private static void block(int[] in, int ctr, byte[] out) {
        int[] x = in.clone();
        x[12] = ctr;
        int[] w = x.clone();
        for (int i = 0; i < 10; i++) {
            qr(w, 0, 4, 8, 12);
            qr(w, 1, 5, 9, 13);
            qr(w, 2, 6, 10, 14);
            qr(w, 3, 7, 11, 15);
            qr(w, 0, 5, 10, 15);
            qr(w, 1, 6, 11, 12);
            qr(w, 2, 7, 8, 13);
            qr(w, 3, 4, 9, 14);
        }
        for (int i = 0; i < 16; i++) {
            int v = w[i] + x[i];
            out[4 * i] = (byte) v;
            out[4 * i + 1] = (byte) (v >>> 8);
            out[4 * i + 2] = (byte) (v >>> 16);
            out[4 * i + 3] = (byte) (v >>> 24);
        }
    }

    private static void qr(int[] w, int a, int b, int c, int d) {
        w[a] += w[b]; w[d] = Integer.rotateLeft(w[d] ^ w[a], 16);
        w[c] += w[d]; w[b] = Integer.rotateLeft(w[b] ^ w[c], 12);
        w[a] += w[b]; w[d] = Integer.rotateLeft(w[d] ^ w[a], 8);
        w[c] += w[d]; w[b] = Integer.rotateLeft(w[b] ^ w[c], 7);
    }

    private static void chacha(int[] st, int ctr, byte[] in, int inOff, byte[] out, int outOff, int len) {
        byte[] ks = new byte[64];
        for (int pos = 0; pos < len; pos += 64, ctr++) {
            block(st, ctr, ks);
            int n = Math.min(64, len - pos);
            for (int i = 0; i < n; i++) out[outOff + pos + i] = (byte) (in[inOff + pos + i] ^ ks[i]);
        }
    }

    private static byte[] tag(int[] st, byte[] ad, byte[] ct, int off, int len) {
        byte[] k = new byte[64];
        block(st, 0, k);
        Poly1305 p = new Poly1305(k);
        if (ad == null) ad = new byte[0];
        p.update(ad, 0, ad.length);
        p.pad();
        p.update(ct, off, len);
        p.pad();
        byte[] lens = new byte[16];
        put64(lens, 0, ad.length);
        put64(lens, 8, len);
        p.update(lens, 0, 16);
        return p.finish();
    }

    static int le32(byte[] b, int i) {
        return (b[i] & 0xff) | (b[i + 1] & 0xff) << 8 | (b[i + 2] & 0xff) << 16 | (b[i + 3] & 0xff) << 24;
    }

    static void put64(byte[] b, int i, long v) {
        for (int j = 0; j < 8; j++) b[i + j] = (byte) (v >>> (8 * j));
    }

    /** Poly1305 with 26-bit limbs (poly1305-donna, 32-bit). */
    private static final class Poly1305 {
        private final int r0, r1, r2, r3, r4, s1, s2, s3, s4;
        private final int[] pad = new int[4];
        private int h0, h1, h2, h3, h4;
        private final byte[] buf = new byte[16];
        private int bufLen;

        Poly1305(byte[] key) {
            int t0 = le32(key, 0), t1 = le32(key, 4), t2 = le32(key, 8), t3 = le32(key, 12);
            r0 = t0 & 0x3ffffff;
            r1 = ((t0 >>> 26) | (t1 << 6)) & 0x3ffff03;
            r2 = ((t1 >>> 20) | (t2 << 12)) & 0x3ffc0ff;
            r3 = ((t2 >>> 14) | (t3 << 18)) & 0x3f03fff;
            r4 = (t3 >>> 8) & 0x00fffff;
            s1 = r1 * 5; s2 = r2 * 5; s3 = r3 * 5; s4 = r4 * 5;
            for (int i = 0; i < 4; i++) pad[i] = le32(key, 16 + 4 * i);
        }

        void update(byte[] m, int off, int len) {
            while (len > 0) {
                int n = Math.min(len, 16 - bufLen);
                System.arraycopy(m, off, buf, bufLen, n);
                bufLen += n;
                off += n;
                len -= n;
                if (bufLen == 16) {
                    blockOf(buf, 1 << 24);
                    bufLen = 0;
                }
            }
        }

        /** Zero-pad the current partial block (AEAD construction). */
        void pad() {
            if (bufLen > 0) {
                for (int i = bufLen; i < 16; i++) buf[i] = 0;
                blockOf(buf, 1 << 24);
                bufLen = 0;
            }
        }

        private void blockOf(byte[] m, int hibit) {
            int t0 = le32(m, 0), t1 = le32(m, 4), t2 = le32(m, 8), t3 = le32(m, 12);
            h0 += t0 & 0x3ffffff;
            h1 += ((t0 >>> 26) | (t1 << 6)) & 0x3ffffff;
            h2 += ((t1 >>> 20) | (t2 << 12)) & 0x3ffffff;
            h3 += ((t2 >>> 14) | (t3 << 18)) & 0x3ffffff;
            h4 += (t3 >>> 8) | hibit;
            long d0 = (long) h0 * r0 + (long) h1 * s4 + (long) h2 * s3 + (long) h3 * s2 + (long) h4 * s1;
            long d1 = (long) h0 * r1 + (long) h1 * r0 + (long) h2 * s4 + (long) h3 * s3 + (long) h4 * s2;
            long d2 = (long) h0 * r2 + (long) h1 * r1 + (long) h2 * r0 + (long) h3 * s4 + (long) h4 * s3;
            long d3 = (long) h0 * r3 + (long) h1 * r2 + (long) h2 * r1 + (long) h3 * r0 + (long) h4 * s4;
            long d4 = (long) h0 * r4 + (long) h1 * r3 + (long) h2 * r2 + (long) h3 * r1 + (long) h4 * r0;
            long c = d0 >>> 26; h0 = (int) d0 & 0x3ffffff;
            d1 += c; c = d1 >>> 26; h1 = (int) d1 & 0x3ffffff;
            d2 += c; c = d2 >>> 26; h2 = (int) d2 & 0x3ffffff;
            d3 += c; c = d3 >>> 26; h3 = (int) d3 & 0x3ffffff;
            d4 += c; c = d4 >>> 26; h4 = (int) d4 & 0x3ffffff;
            h0 += (int) c * 5; c = h0 >>> 26; h0 &= 0x3ffffff;
            h1 += (int) c;
        }

        byte[] finish() {
            if (bufLen > 0) {
                buf[bufLen] = 1;
                for (int i = bufLen + 1; i < 16; i++) buf[i] = 0;
                blockOf(buf, 0);
            }
            int c = h1 >>> 26; h1 &= 0x3ffffff;
            h2 += c; c = h2 >>> 26; h2 &= 0x3ffffff;
            h3 += c; c = h3 >>> 26; h3 &= 0x3ffffff;
            h4 += c; c = h4 >>> 26; h4 &= 0x3ffffff;
            h0 += c * 5; c = h0 >>> 26; h0 &= 0x3ffffff;
            h1 += c;
            int g0 = h0 + 5; c = g0 >>> 26; g0 &= 0x3ffffff;
            int g1 = h1 + c; c = g1 >>> 26; g1 &= 0x3ffffff;
            int g2 = h2 + c; c = g2 >>> 26; g2 &= 0x3ffffff;
            int g3 = h3 + c; c = g3 >>> 26; g3 &= 0x3ffffff;
            int g4 = h4 + c - (1 << 26);
            int mask = (g4 >>> 31) - 1;
            g0 &= mask; g1 &= mask; g2 &= mask; g3 &= mask; g4 &= mask;
            mask = ~mask;
            h0 = (h0 & mask) | g0; h1 = (h1 & mask) | g1; h2 = (h2 & mask) | g2;
            h3 = (h3 & mask) | g3; h4 = (h4 & mask) | g4;
            long f0 = ((h0) | (h1 << 26)) & 0xffffffffL;
            long f1 = ((h1 >>> 6) | (h2 << 20)) & 0xffffffffL;
            long f2 = ((h2 >>> 12) | (h3 << 14)) & 0xffffffffL;
            long f3 = ((h3 >>> 18) | (h4 << 8)) & 0xffffffffL;
            f0 += pad[0] & 0xffffffffL;
            f1 += (pad[1] & 0xffffffffL) + (f0 >>> 32);
            f2 += (pad[2] & 0xffffffffL) + (f1 >>> 32);
            f3 += (pad[3] & 0xffffffffL) + (f2 >>> 32);
            byte[] out = new byte[16];
            long[] f = {f0, f1, f2, f3};
            for (int i = 0; i < 4; i++) {
                for (int j = 0; j < 4; j++) out[4 * i + j] = (byte) (f[i] >>> (8 * j));
            }
            return out;
        }
    }
}
