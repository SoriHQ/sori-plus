package com.sori.plus;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;

import com.sori.plus.yt.Yt;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;

/**
 * Streamed songs in the app's own library (audio_meta, in the ":provider" process). A row's
 * _data is "yt:<videoId>". Saved songs have is_music=1 and show in the library tabs; songs only
 * queued (radio) have is_music=0. Ids live in their own ranges so they never meet MediaStore ids.
 */
public final class Library {
    static final Uri MEDIA = Uri.parse("content://com.sori.music.library/audio/media");
    private static final long ID_BASE = 1_000_000_000L;      // track ids: 1e9 .. 1e9 + 2^30
    private static final long ALBUM_BASE = 0x40000000L;      // album/artist ids: 2^30 .. 2^31
    private static Method sKeyFor;

    private Library() {}

    static long trackId(String videoId) {
        return ID_BASE + (videoId.hashCode() & 0x3fffffff);
    }

    static long groupId(String name) {
        return ALBUM_BASE | (name.toLowerCase().hashCode() & 0x3fffffffL);
    }

    static boolean isStreamedAlbum(long albumId) {
        return albumId >= ALBUM_BASE && albumId < 2 * ALBUM_BASE;
    }

    static File artFile(Context c, long albumId) {
        return new File(new File(c.getFilesDir(), "yt_art"), albumId + ".jpg");
    }

    /** Insert (or update) a song; returns its library id. */
    public static long put(Context c, Yt.Track t, boolean save) {
        ContentResolver cr = c.getContentResolver();
        long id = trackId(t.videoId);
        boolean exists = false;
        int saved = 0;
        Cursor cur = cr.query(MEDIA, new String[] {"_id", "is_music"}, "_data=?", new String[] {"yt:" + t.videoId}, null);
        if (cur != null) {
            try {
                if (cur.moveToFirst()) {
                    exists = true;
                    id = cur.getLong(0);
                    saved = cur.getInt(1);
                }
            } finally {
                cur.close();
            }
        }
        if (!exists && t.trackNo > 0 && t.album != null && t.albumArtist != null) {
            // YouTube Music often has two uploads of a song; one saved earlier from a search (no
            // track number yet) becomes this album's song instead of a duplicate.
            Cursor twin = cr.query(MEDIA, new String[] {"_id", "is_music"},
                    "_data LIKE 'yt:%' AND title=? AND album=? AND album_artist=? AND track<=0",
                    new String[] {t.title, t.album, firstArtist(t.albumArtist)}, null);
            if (twin != null) {
                try {
                    if (twin.moveToFirst()) {
                        exists = true;
                        id = twin.getLong(0);
                        saved = twin.getInt(1);
                    }
                } finally {
                    twin.close();
                }
            }
        }
        if (exists) {
            ContentValues v = new ContentValues();
            if (save && saved == 0) {
                v.put("is_music", 1);
                v.put("date_added", System.currentTimeMillis() / 1000);
            }
            // Songs read from an album page carry the album's details: they win over search's.
            if (t.trackNo > 0) {
                long albumId = putAlbum(v, t);
                fetchArt(c, albumId, t.thumb);
            }
            if (v.size() > 0) cr.update(MEDIA, v, "_id=" + id, null);
            return id;
        }
        String artist = t.artist == null || t.artist.isEmpty() ? "<unknown>" : t.artist;
        long artistId = groupId("artist\u0000" + firstArtist(artist));
        long now = System.currentTimeMillis() / 1000;
        ContentValues v = new ContentValues();
        v.put("_id", id);
        v.put("source_id", id);
        v.put("_data", "yt:" + t.videoId);
        v.put("_display_name", t.title);
        v.put("_size", 0);
        v.put("date_added", now);
        v.put("date_modified", now);
        v.put("mime_type", "audio/mp4");
        v.put("title", t.title);
        v.put("duration", t.durationMs);
        // No album (music videos): track -1 keeps the song out of the Albums tab.
        v.put("track", t.album == null || t.album.isEmpty() ? -1 : 0);
        v.put("year", 0);
        long albumId = putAlbum(v, t);
        v.put("bucket_id", "youtube");
        v.put("bucket_display_name", "YouTube Music");
        v.put("artist_id", artistId);
        v.put("artist_group_id", artistId);
        v.put("artist", artist);
        v.put("is_music", save ? 1 : 0);
        v.put("media_type", 0);
        putKey(v, "title", "title_key");
        putKey(v, "artist", "artist_key");
        cr.insert(MEDIA, v);
        fetchArt(c, albumId, t.thumb);
        return id;
    }

    /** Album columns (album, album id, album artist, track, year); returns the album id. */
    private static long putAlbum(ContentValues v, Yt.Track t) {
        String artist = t.artist == null || t.artist.isEmpty() ? "<unknown>" : t.artist;
        String album = t.album == null || t.album.isEmpty() ? t.title : t.album;
        String albumArtist = t.albumArtist != null && !t.albumArtist.isEmpty() ? firstArtist(t.albumArtist) : firstArtist(artist);
        long albumId = groupId(album + "\u0000" + albumArtist);
        v.put("album_id", albumId);
        v.put("album_group_id", albumId);
        v.put("album", album);
        v.put("album_artist", albumArtist);
        putKey(v, "album", "album_key");
        if (t.trackNo > 0) v.put("track", t.trackNo);
        if (t.year > 0) {
            v.put("year", t.year);
            v.put("year_name", String.valueOf(t.year));
        }
        return albumId;
    }

    public static long[] putAll(Context c, List<Yt.Track> tracks, boolean save) {
        long[] ids = new long[tracks.size()];
        for (int i = 0; i < ids.length; i++) ids[i] = put(c, tracks.get(i), save);
        return ids;
    }

    /** Streaming-only library: hide rows that came from local files (kept, so nothing is lost). */
    public static void hideLocal(Context c) {
        ContentValues v = new ContentValues();
        v.put("is_music", 0);
        try {
            c.getContentResolver().update(MEDIA, v, "is_music=1 AND _data NOT LIKE 'yt:%'", null);
        } catch (RuntimeException e) {
            Streaming.log("hideLocal: " + e);
        }
    }

    private static String firstArtist(String a) {
        int i = a.indexOf(", ");
        return i > 0 ? a.substring(0, i) : a;
    }

    private static void putKey(ContentValues v, String col, String keyCol) {
        try {
            if (sKeyFor == null) {
                sKeyFor = Class.forName("com.samsung.musicplus.provider.SecDatabaseUtils").getMethod("keyFor", String.class);
            }
            v.put(keyCol, (String) sKeyFor.invoke(null, v.getAsString(col)));
        } catch (Throwable e) {
            v.put(keyCol, v.getAsString(col).toLowerCase());
        }
    }

    private static void fetchArt(final Context c, final long albumId, final String url) {
        if (url == null || artFile(c, albumId).isFile()) return;
        Thread t = new Thread(new Runnable() {
            public void run() {
                File f = artFile(c, albumId);
                f.getParentFile().mkdirs();
                File tmp = new File(f.getPath() + ".tmp");
                try {
                    HttpURLConnection h = (HttpURLConnection) new URL(url).openConnection();
                    h.setConnectTimeout(15000);
                    h.setReadTimeout(15000);
                    InputStream in = h.getInputStream();
                    OutputStream out = new FileOutputStream(tmp);
                    try {
                        byte[] b = new byte[16384];
                        int n;
                        while ((n = in.read(b)) > 0) out.write(b, 0, n);
                    } finally {
                        out.close();
                        in.close();
                    }
                    tmp.renameTo(f);
                    c.getContentResolver().notifyChange(MEDIA, null);
                } catch (Exception e) {
                    tmp.delete();
                }
            }
        }, "yt-art");
        t.setDaemon(true);
        t.start();
    }
}
