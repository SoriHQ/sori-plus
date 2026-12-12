package com.sori.plus;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Log;

import com.sori.plus.net.Warp;
import com.sori.plus.yt.Yt;

import java.io.File;
import java.io.IOException;

/**
 * Entry points called from the patched app (see features/streaming/patch.py).
 *  - path(): the player asks for a track's file; "yt:<videoId>" becomes a local stream URL.
 *  - art(): album art for streamed songs (YouTube thumbnails cached by Library).
 * The player runs in its own process (":service"); WARP and the stream proxy live there.
 */
public final class Streaming {
    static final String TAG = "sori+";
    private static Context sApp;
    private static StreamProxy sProxy;
    private static Yt sYt;
    private static Warp sWarp;
    private static boolean sWarpStarting;

    private Streaming() {}

    static void log(String msg) {
        Log.i(TAG, msg);
    }

    /** The application context, from any process (the hooks get no Context). */
    public static synchronized Context app() {
        if (sApp == null) {
            try {
                sApp = (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
            } catch (Throwable t) {
                Log.w(TAG, "no application context", t);
            }
        }
        return sApp;
    }

    // ---- WARP setting (a flag file, so every process sees changes at once) ----

    public static boolean warpEnabled(Context c) {
        return !new File(c.getFilesDir(), "warp_off").exists();
    }

    public static void setWarpEnabled(Context c, boolean on) {
        File f = new File(c.getFilesDir(), "warp_off");
        try {
            if (on) f.delete();
            else f.createNewFile();
        } catch (IOException ignored) {
        }
    }

    // ---- player hook ----

    /** Called right before MediaPlayer.setDataSource(path). */
    public static String path(String p) {
        if (p == null || !p.startsWith("yt:")) return p;
        java.io.File offline = Downloads.local(app(), p.substring(3));
        if (offline != null) return offline.getPath();
        try {
            return "http://127.0.0.1:" + proxy().port() + "/yt/" + p.substring(3);
        } catch (IOException e) {
            Log.w(TAG, "stream proxy failed to start", e);
            return p;
        }
    }

    private static synchronized StreamProxy proxy() throws IOException {
        if (sProxy == null) {
            sProxy = new StreamProxy(new StreamProxy.Resolver() {
                public Yt yt() {
                    return audioYt();
                }
            });
        }
        return sProxy;
    }

    /**
     * The mini yt-dlp for audio: through WARP when the setting is on and the tunnel is up (it is
     * started in the background on first use; until then, and when it fails, streams go direct).
     */
    static synchronized Yt audioYt() {
        if (sYt == null) sYt = new Yt(null);
        final Context c = app();
        boolean want = c != null && warpEnabled(c);
        if (want && sWarp == null && !sWarpStarting) {
            sWarpStarting = true;
            Thread t = new Thread(new Runnable() {
                public void run() {
                    Warp w = null;
                    try {
                        w = Warp.start(new File(c.getFilesDir(), "warp"));
                        log("WARP up, socks port " + w.socksPort());
                    } catch (IOException e) {
                        log("WARP failed: " + e.getMessage());
                    }
                    synchronized (Streaming.class) {
                        sWarp = w;
                        sWarpStarting = false;
                        if (w != null && warpEnabled(c)) sYt.setAudioProxy(w.proxy());
                        Streaming.class.notifyAll();
                    }
                }
            }, "warp-start");
            t.setDaemon(true);
            t.start();
        }
        if (want && sWarpStarting) {
            try {
                Streaming.class.wait(15000); // first song: give the tunnel a moment
            } catch (InterruptedException ignored) {
            }
        }
        if (!want && sWarp != null) {
            sWarp.stop();
            sWarp = null;
            sYt.setAudioProxy(null);
        } else if (want && sWarp != null) {
            sYt.setAudioProxy(sWarp.proxy());
        }
        return sYt;
    }

    // ---- library lists hook (MusicProvider.query, ":provider" process) ----

    /**
     * Albums/artists/folders/composers/years are grouped straight from audio_meta without the
     * is_music filter the track lists use, so songs that were only queued (radio, is_music=0)
     * and hidden local files would show up there. Add the filter to those list queries.
     */
    public static String librarySelection(android.net.Uri uri, String[] projection, String sel) {
        String p = uri == null ? null : uri.getPath();
        if (p == null) return sel;
        String filter;
        if (p.equals("/audio/music_folders")) {
            // Its sub-query has no is_music column; streamed songs all live in one "folder".
            filter = "bucket_id='youtube'";
            // The folder subtitle is _data's directory; streamed songs have none, so label them.
            if (projection != null) {
                for (int i = 0; i < projection.length; i++) {
                    if ("_data".equalsIgnoreCase(projection[i])) {
                        projection[i] = "CASE WHEN _data LIKE 'yt:%' THEN 'Streamed songs' ELSE _data END AS _data";
                    }
                }
            }
        } else if (p.equals("/audio/albums") || p.equals("/audio/artists") || p.matches("/audio/artists/\\d+/albums")
                || p.equals("/audio/music_composers") || p.equals("/audio/music_years")) {
            // Songs without an album (track -1, see Library) aren't albums of their own.
            filter = p.equals("/audio/albums") || p.endsWith("/albums") ? "is_music=1 AND track>=0" : "is_music=1";
        } else {
            return sel;
        }
        return sel == null || sel.trim().isEmpty() ? filter : "(" + sel + ") AND " + filter;
    }

    // ---- album art hook ----

    /** Called at the start of AlbumArtUtils.getArtworkQuickInternal; null = not a streamed album. */
    public static Bitmap art(Context c, long albumId, int w, int h) {
        if (c == null || !Library.isStreamedAlbum(albumId)) return null;
        File f = Library.artFile(c, albumId);
        if (!f.isFile()) return null;
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(f.getPath(), o);
        int sample = 1;
        while (w > 0 && h > 0 && o.outWidth / (sample * 2) >= w && o.outHeight / (sample * 2) >= h) sample *= 2;
        o = new BitmapFactory.Options();
        o.inSampleSize = sample;
        Bitmap b = BitmapFactory.decodeFile(f.getPath(), o);
        if (b == null || w <= 0 || h <= 0 || (b.getWidth() == w && b.getHeight() == h)) return b;
        return Bitmap.createScaledBitmap(b, w, h, true);
    }
}
