package com.sori.plus;

import android.content.Context;
import android.database.Cursor;
import android.text.Layout;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.util.Log;
import android.view.ViewParent;
import android.widget.ScrollView;
import android.widget.TextView;

import com.sori.plus.net.Json;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Lyrics for streamed songs from LRCLIB (lrclib.net), cached in filesDir/lyrics. Synced (LRC)
 * lyrics are shown in the player's lyric view with the current line highlighted and kept in view.
 */
public final class Lyrics {
    private static final String TAG = "sori";
    private static final Pattern STAMP = Pattern.compile("\\[(\\d+):(\\d+)(?:[.:](\\d+))?\\]");
    private static final WeakHashMap<TextView, Ticker> TICKERS = new WeakHashMap<TextView, Ticker>();

    private Lyrics() {
    }

    // ---------------------------------------------------------------- fetching

    /** Hook in ID3TagLyricParser.getLyricFromFile (background thread): null = not a streamed song. */
    public static String forPath(String path) {
        if (path == null || !path.startsWith("yt:")) return null;
        try {
            String s = load(Streaming.app(), path.substring(3));
            return s == null ? "" : s;
        } catch (Throwable t) {
            Log.w(TAG, "lyrics " + path + ": " + t);
            return "";
        }
    }

    static String load(Context ctx, String videoId) throws Exception {
        File dir = new File(ctx.getFilesDir(), "lyrics");
        File f = new File(dir, videoId + ".lrc"), none = new File(dir, videoId + ".none");
        if (f.isFile()) return read(f);
        // A miss is remembered for a day, so songs without lyrics don't hit the network each time.
        if (none.isFile() && System.currentTimeMillis() - none.lastModified() < 86400000L) return null;
        String title = null, artist = null, album = null;
        long duration = 0;
        Cursor c = ctx.getContentResolver().query(Library.MEDIA, new String[] {"title", "artist", "album", "duration"},
                "_data=?", new String[] {"yt:" + videoId}, null);
        if (c != null) {
            if (c.moveToFirst()) {
                title = c.getString(0);
                artist = c.getString(1);
                album = c.getString(2);
                duration = c.getLong(3);
            }
            c.close();
        }
        if (title == null) return null;
        String lyric = fetch(title, artist, album, duration);
        dir.mkdirs();
        if (lyric == null) {
            new FileOutputStream(none).close();
            none.setLastModified(System.currentTimeMillis());
            return null;
        }
        FileOutputStream out = new FileOutputStream(f);
        out.write(lyric.getBytes("UTF-8"));
        out.close();
        return lyric;
    }

    /** The best LRCLIB match: synced lyrics if there are any, else plain. */
    static String fetch(String title, String artist, String album, long durationMs) throws Exception {
        String primaryArtist = artist == null ? "" : artist.split(",| & | feat\\.| ft\\.")[0].trim();
        String cleanTitle = title.replaceAll("\\s*[(\\[](feat\\.|ft\\.|with |Official|Remaster)[^)\\]]*[)\\]]", "").trim();
        StringBuilder q = new StringBuilder("https://lrclib.net/api/get?track_name=").append(enc(cleanTitle))
                .append("&artist_name=").append(enc(primaryArtist));
        if (album != null && !album.isEmpty()) q.append("&album_name=").append(enc(album));
        if (durationMs > 0) q.append("&duration=").append(Math.round(durationMs / 1000.0));
        Object hit = get(q.toString());
        String best = pick(hit);
        if (best != null) return best;
        // Fuzzy search; prefer synced results whose length is within 5 s of the song.
        Object list = get("https://lrclib.net/api/search?track_name=" + enc(cleanTitle) + "&artist_name=" + enc(primaryArtist));
        String plain = null;
        if (list instanceof List) {
            for (Object o : (List<?>) list) {
                Object d = Json.at(o, "duration");
                boolean close = durationMs <= 0 || !(d instanceof Number) || Math.abs(((Number) d).doubleValue() - durationMs / 1000.0) <= 5;
                if (!close) continue;
                String synced = Json.str(o, "syncedLyrics");
                if (synced != null && !synced.isEmpty()) return synced;
                if (plain == null) plain = Json.str(o, "plainLyrics");
            }
        }
        return plain != null && !plain.isEmpty() ? plain : null;
    }

    private static String pick(Object o) {
        if (o == null) return null;
        String s = Json.str(o, "syncedLyrics");
        if (s != null && !s.isEmpty()) return s;
        s = Json.str(o, "plainLyrics");
        return s != null && !s.isEmpty() ? s : null;
    }

    private static Object get(String url) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(15000);
        c.setRequestProperty("User-Agent", "sori-plus/1.0");
        int code = c.getResponseCode();
        if (code == 404) return null;
        if (code != 200) throw new java.io.IOException("lrclib HTTP " + code);
        InputStream in = c.getInputStream();
        try {
            return Json.parse(new String(bytes(in), "UTF-8"));
        } finally {
            in.close();
        }
    }

    private static String enc(String s) throws Exception {
        return URLEncoder.encode(s == null ? "" : s, "UTF-8");
    }

    private static String read(File f) throws Exception {
        FileInputStream in = new FileInputStream(f);
        try {
            return new String(bytes(in), "UTF-8");
        } finally {
            in.close();
        }
    }

    // ---------------------------------------------------------------- showing

    /** Hook for the player's lyric TextView.setText: synced lyrics follow the song. */
    public static void show(TextView tv, CharSequence text) {
        Ticker old = TICKERS.remove(tv);
        if (old != null) old.stop();
        Synced s = text == null ? null : parse(text.toString());
        if (s == null) {
            tv.setText(text);
            return;
        }
        tv.setText(s.text);
        Ticker t = new Ticker(tv, s);
        TICKERS.put(tv, t);
        tv.post(t);
    }

    static final class Synced {
        String text;
        long[] times;
        int[] starts, ends;
    }

    static Synced parse(String lrc) {
        if (!STAMP.matcher(lrc).find()) return null;
        List<long[]> rows = new ArrayList<long[]>(); // {time, index into lines}
        List<String> lines = new ArrayList<String>();
        for (String raw : lrc.split("\r?\n")) {
            Matcher m = STAMP.matcher(raw);
            List<Long> stamps = new ArrayList<Long>();
            int end = 0;
            while (m.find() && m.start() == end) {
                String frac = m.group(3);
                long ms = frac == null ? 0 : Long.parseLong((frac + "00").substring(0, 3));
                stamps.add(Long.parseLong(m.group(1)) * 60000 + Long.parseLong(m.group(2)) * 1000 + ms);
                end = m.end();
            }
            if (stamps.isEmpty()) continue; // [ar:...] tags and the like
            String words = raw.substring(end).trim();
            for (Long t : stamps) {
                rows.add(new long[] {t, lines.size()});
                lines.add(words.isEmpty() ? "♪" : words);
            }
        }
        if (rows.isEmpty()) return null;
        java.util.Collections.sort(rows, new java.util.Comparator<long[]>() {
            public int compare(long[] a, long[] b) {
                return a[0] < b[0] ? -1 : a[0] > b[0] ? 1 : 0;
            }
        });
        Synced s = new Synced();
        s.times = new long[rows.size()];
        s.starts = new int[rows.size()];
        s.ends = new int[rows.size()];
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < rows.size(); i++) {
            if (i > 0) b.append('\n');
            s.times[i] = rows.get(i)[0];
            s.starts[i] = b.length();
            b.append(lines.get((int) rows.get(i)[1]));
            s.ends[i] = b.length();
        }
        s.text = b.toString();
        return s;
    }

    private static final class Ticker implements Runnable {
        final TextView tv;
        final Synced s;
        int current = -2, lastScroll = -1;
        long userScrolledAt;
        boolean stopped;
        static java.lang.reflect.Method position;

        Ticker(TextView tv, Synced s) {
            this.tv = tv;
            this.s = s;
        }

        void stop() {
            stopped = true;
            tv.removeCallbacks(this);
        }

        public void run() {
            if (stopped || !tv.isAttachedToWindow()) return;
            if (tv.isShown()) update(position());
            tv.postDelayed(this, 200);
        }

        static long position() {
            try {
                if (position == null) position = Class.forName("com.samsung.musicplus.util.ServiceUtils").getMethod("getPosition");
                return (Long) position.invoke(null);
            } catch (Throwable t) {
                return -1;
            }
        }

        void update(long pos) {
            if (pos < 0) return;
            int line = -1;
            for (int i = 0; i < s.times.length && s.times[i] <= pos + 150; i++) line = i;
            if (line != current) {
                current = line;
                SpannableString sp = new SpannableString(s.text);
                int dim = (tv.getCurrentTextColor() & 0x00ffffff) | 0x80000000;
                sp.setSpan(new ForegroundColorSpan(dim), 0, s.text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                if (line >= 0) {
                    sp.setSpan(new ForegroundColorSpan(0xff3ea6ff), s.starts[line], s.ends[line], Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    sp.setSpan(new RelativeSizeSpan(1.1f), s.starts[line], s.ends[line], Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                }
                tv.setText(sp);
            }
            ScrollView sv = scrollView();
            Layout layout = tv.getLayout();
            if (sv == null || layout == null) return;
            // Leave the view alone for a few seconds after the user scrolls it.
            if (lastScroll >= 0 && Math.abs(sv.getScrollY() - lastScroll) > 4) userScrolledAt = System.currentTimeMillis();
            if (System.currentTimeMillis() - userScrolledAt < 4000) {
                lastScroll = sv.getScrollY();
                return;
            }
            int y = line < 0 ? 0 : layout.getLineTop(layout.getLineForOffset(s.starts[line])) + tv.getTop() + tv.getPaddingTop();
            int target = Math.max(0, y - sv.getHeight() / 3);
            if (target != sv.getScrollY()) sv.smoothScrollTo(0, target);
            lastScroll = target;
        }

        ScrollView scrollView() {
            for (ViewParent p = tv.getParent(); p != null; p = p.getParent()) if (p instanceof ScrollView) return (ScrollView) p;
            return null;
        }
    }

    private static byte[] bytes(InputStream in) throws java.io.IOException {
        java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
        byte[] b = new byte[8192];
        for (int n; (n = in.read(b)) > 0; ) out.write(b, 0, n);
        return out.toByteArray();
    }
}
