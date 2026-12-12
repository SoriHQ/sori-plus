package com.sori.plus.net;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;

/**
 * Local SOCKS5 server (127.0.0.1, CONNECT only, no auth) whose connections go through the WARP
 * tunnel, like korimako's warp/socks.rs. Hostnames are resolved with the normal system resolver.
 */
final class Socks {
    private final ServerSocket server;
    private final TcpStack stack;

    Socks(TcpStack stack) throws IOException {
        this.stack = stack;
        server = new ServerSocket(0, 50, InetAddress.getByName("127.0.0.1"));
        Thread t = new Thread(new Runnable() {
            public void run() {
                acceptLoop();
            }
        }, "warp-socks");
        t.setDaemon(true);
        t.start();
    }

    int port() {
        return server.getLocalPort();
    }

    void close() {
        try {
            server.close();
        } catch (IOException ignored) {
        }
    }

    private void acceptLoop() {
        while (!server.isClosed()) {
            final Socket s;
            try {
                s = server.accept();
            } catch (IOException e) {
                return;
            }
            Thread t = new Thread(new Runnable() {
                public void run() {
                    handle(s);
                }
            }, "warp-socks-conn");
            t.setDaemon(true);
            t.start();
        }
    }

    private void handle(Socket s) {
        TcpStack.Conn c = null;
        try {
            s.setTcpNoDelay(true);
            DataInputStream in = new DataInputStream(s.getInputStream());
            OutputStream out = s.getOutputStream();
            if (in.readUnsignedByte() != 5) throw new IOException("not SOCKS5");
            int nm = in.readUnsignedByte();
            in.readFully(new byte[nm]);
            out.write(new byte[] {5, 0});
            byte[] h = new byte[4];
            in.readFully(h);
            if (h[1] != 1) {
                out.write(new byte[] {5, 7, 0, 1, 0, 0, 0, 0, 0, 0});
                throw new IOException("only CONNECT");
            }
            InetAddress addr;
            if (h[3] == 1) {
                byte[] a = new byte[4];
                in.readFully(a);
                addr = InetAddress.getByAddress(a);
            } else if (h[3] == 3) {
                byte[] name = new byte[in.readUnsignedByte()];
                in.readFully(name);
                addr = ipv4(new String(name, "US-ASCII"));
            } else {
                out.write(new byte[] {5, 8, 0, 1, 0, 0, 0, 0, 0, 0});
                throw new IOException("IPv6 not supported");
            }
            int port = in.readUnsignedShort();
            try {
                c = stack.connect(addr, port, 15000);
            } catch (IOException e) {
                out.write(new byte[] {5, 5, 0, 1, 0, 0, 0, 0, 0, 0});
                throw e;
            }
            out.write(new byte[] {5, 0, 0, 1, 0, 0, 0, 0, 0, 0});
            out.flush();
            final TcpStack.Conn conn = c;
            final InputStream local = in;
            Thread up = new Thread(new Runnable() {
                public void run() {
                    copy(local, conn.outputStream(), true);
                }
            }, "warp-socks-up");
            up.setDaemon(true);
            up.start();
            copy(conn.inputStream(), out, false);
        } catch (IOException ignored) {
        } finally {
            if (c != null) c.close();
            try {
                s.close();
            } catch (IOException ignored) {
            }
        }
    }

    private static InetAddress ipv4(String host) throws IOException {
        for (InetAddress a : InetAddress.getAllByName(host)) {
            if (a instanceof java.net.Inet4Address) return a;
        }
        throw new IOException("no IPv4 address for " + host);
    }

    private static void copy(InputStream in, OutputStream out, boolean halfClose) {
        byte[] buf = new byte[16384];
        try {
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                out.flush();
            }
        } catch (IOException ignored) {
        } finally {
            try {
                if (halfClose) out.close();
            } catch (IOException ignored) {
            }
        }
    }
}
