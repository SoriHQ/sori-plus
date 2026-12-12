package com.sori.plus;

import android.app.Notification;
import android.app.NotificationManager;
import android.content.Context;
import android.database.Cursor;
import android.util.Log;

import com.sori.plus.yt.Yt;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Offline copies of streamed songs in filesDir/offline (private to the app, no storage permission).
 * Streaming.path plays the local copy when there is one. Downloads run one at a time in the
 * process that asked for them, with a progress notification.
 */
public final class Downloads {
    private static final String TAG = "sori+";
    private static final int NOTIFY_ID = 0x6d70;
    private static final long CHUNK = 2L << 20;
    private static final ExecutorService QUEUE = Executors.newSingleThreadExecutor();
    private static final LinkedHashSet<String> PENDING = new LinkedHashSet<String>();
    private static int done, total;

    private Downloads() {
    }

    static File dir(Context c) {
        return new File(c.getFilesDir(), "offline");
    }

    /** The finished offline copy of a song, or null. */
    public static File local(Context c, String videoId) {
        File f = new File(dir(c), videoId + ".m4a");
        if (f.isFile()) return f;
        f = new File(dir(c), videoId + ".webm");
        return f.isFile() ? f : null;
    }

    /** Save the songs to the library and download them; returns how many were queued. */
    public static int enqueue(Context ctx, List<Yt.Track> tracks) {
        final Context app = ctx.getApplicationContext();
        int n = 0;
        for (final Yt.Track t : tracks) {
            synchronized (PENDING) {
                if (local(app, t.videoId) != null || !PENDING.add(t.videoId)) continue;
                total++;
            }
            n++;
            QUEUE.execute(new Runnable() {
                public void run() {
                    try {
                        Library.put(app, t, true);
                        download(app, t);
                    } catch (Throwable e) {
                        Log.w(TAG, "download " + t.videoId + ": " + e);
                        post(app, "Couldn't download " + t.title, e.getMessage(), -1, false);
                    } finally {
                        synchronized (PENDING) {
                            PENDING.remove(t.videoId);
                            done++;
                            if (PENDING.isEmpty()) {
                                post(app, "Downloads finished", done + (done == 1 ? " song" : " songs") + " available offline", -1, false);
                                done = total = 0;
                            }
                        }
                    }
                }
            });
        }
        return n;
    }

    private static void download(Context app, Yt.Track t) throws IOException {
        Yt yt = Streaming.audioYt();
        Yt.Stream s = yt.stream(t.videoId);
        String ext = s.mime != null && s.mime.contains("webm") ? ".webm" : ".m4a";
        File dir = dir(app);
        dir.mkdirs();
        File part = new File(dir, t.videoId + ext + ".part");
        FileOutputStream out = new FileOutputStream(part);
        long got = 0;
        int lastPct = -1;
        byte[] buf = new byte[64 * 1024];
        try {
            while (got < s.size) {
                long end = Math.min(s.size, got + CHUNK) - 1;
                HttpURLConnection c = null;
                InputStream in = null;
                for (int attempt = 0; in == null; attempt++) {
                    try {
                        c = yt.openStream(s, got, end);
                        int code = c.getResponseCode();
                        if (code != 206 && code != 200) throw new IOException("upstream HTTP " + code);
                        in = c.getInputStream();
                    } catch (IOException e) {
                        if (c != null) c.disconnect();
                        if (attempt >= 3) throw e;
                        // Expired URL, or YouTube refusing this visitor/address: resolve again and carry on.
                        Yt.Stream fresh = yt.restream(t.videoId, s);
                        if (fresh.size != s.size) throw new IOException("YouTube switched to a different stream");
                        s = fresh;
                    }
                }
                try {
                    for (int r; (r = in.read(buf)) > 0; ) {
                        out.write(buf, 0, r);
                        got += r;
                    }
                } finally {
                    in.close();
                    c.disconnect();
                }
                int pct = (int) (got * 100 / s.size);
                if (pct != lastPct) {
                    lastPct = pct;
                    int[] counts = counts();
                    post(app, "Downloading " + t.title, (counts[0] + 1) + " of " + counts[1], pct, true);
                }
            }
        } finally {
            out.close();
        }
        if (got != s.size || !part.renameTo(new File(dir, t.videoId + ext))) {
            part.delete();
            throw new IOException("incomplete download (" + got + " of " + s.size + " bytes)");
        }
        Log.i(TAG, "downloaded " + t.videoId + ": " + got + " bytes");
    }

    private static int[] counts() {
        synchronized (PENDING) {
            return new int[] {done, total};
        }
    }

    /** Every song saved in the library, for "download all". */
    public static List<Yt.Track> librarySongs(Context c) {
        List<Yt.Track> r = new ArrayList<Yt.Track>();
        Cursor cur = c.getContentResolver().query(Library.MEDIA, new String[] {"_data", "title", "artist", "album", "duration"},
                "is_music=1 AND _data LIKE 'yt:%'", null, "title");
        if (cur == null) return r;
        while (cur.moveToNext()) {
            Yt.Track t = new Yt.Track();
            t.videoId = cur.getString(0).substring(3);
            t.title = cur.getString(1);
            t.artist = cur.getString(2);
            t.album = cur.getString(3);
            t.durationMs = cur.getLong(4);
            r.add(t);
        }
        cur.close();
        return r;
    }

    /** Size of all offline copies in bytes. */
    public static long size(Context c) {
        long n = 0;
        File[] fs = dir(c).listFiles();
        if (fs != null) for (File f : fs) n += f.length();
        return n;
    }

    public static int deleteAll(Context c) {
        int n = 0;
        File[] fs = dir(c).listFiles();
        if (fs != null) for (File f : fs) if (f.delete() && !f.getName().endsWith(".part")) n++;
        return n;
    }

    @SuppressWarnings("deprecation")
    private static void post(Context c, String title, String text, int pct, boolean ongoing) {
        Notification.Builder b = new Notification.Builder(c)
                .setSmallIcon(android.R.drawable.stat_sys_download)
                .setContentTitle(title)
                .setContentText(text)
                .setOngoing(ongoing)
                .setOnlyAlertOnce(true);
        if (pct >= 0) b.setProgress(100, pct, false);
        else b.setSmallIcon(android.R.drawable.stat_sys_download_done).setAutoCancel(true);
        NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
        nm.notify(NOTIFY_ID, b.build());
    }
}
