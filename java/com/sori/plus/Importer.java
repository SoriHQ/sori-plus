package com.sori.plus;

import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;

import com.sori.plus.yt.Yt;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;

/**
 * YouTube Music playlists into the library: songs are saved and a playlist of the same name is
 * created (or refreshed, matched by its YouTube id). The sign-in cookie lives in filesDir only.
 */
public final class Importer {
    public interface Progress {
        void update(String text);
    }

    private Importer() {
    }

    /** Import one playlist; returns the number of songs. */
    public static int importPlaylist(Context ctx, Yt yt, String idOrUrl, Progress p) throws Exception {
        p.update("Reading playlist…");
        Yt.Playlist pl = yt.playlist(idOrUrl);
        long[] ids = new long[pl.tracks.size()];
        for (int i = 0; i < ids.length; i++) {
            if (i % 10 == 0) p.update(pl.title + ": saving " + (i + 1) + " of " + ids.length + "…");
            ids[i] = Library.put(ctx, pl.tracks.get(i), true);
        }
        writePlaylist(ctx.getContentResolver(), pl.id, pl.title, ids);
        return ids.length;
    }

    static void writePlaylist(ContentResolver cr, String ytId, String name, long[] audioIds) {
        long id = -1;
        Cursor c = cr.query(PlaylistProvider.PLAYLISTS, new String[] {"_id"}, "yt_id=?", new String[] {ytId}, null);
        if (c != null) {
            if (c.moveToFirst()) id = c.getLong(0);
            c.close();
        }
        if (id < 0) {
            ContentValues v = new ContentValues();
            v.put("name", uniqueName(cr, name));
            v.put("yt_id", ytId);
            Uri u = cr.insert(PlaylistProvider.PLAYLISTS, v);
            id = ContentUris.parseId(u);
        } else {
            cr.delete(PlaylistProvider.members(id), null, null);
        }
        ContentValues[] rows = new ContentValues[audioIds.length];
        for (int i = 0; i < audioIds.length; i++) {
            rows[i] = new ContentValues();
            rows[i].put("audio_id", audioIds[i]);
            rows[i].put("play_order", i);
        }
        cr.bulkInsert(PlaylistProvider.members(id), rows);
    }

    private static String uniqueName(ContentResolver cr, String name) {
        String n = name;
        for (int i = 2; ; i++) {
            Cursor c = cr.query(PlaylistProvider.PLAYLISTS, new String[] {"_id"}, "name=?", new String[] {n}, null);
            boolean taken = c != null && c.moveToFirst();
            if (c != null) c.close();
            if (!taken) return n;
            n = name + " (" + i + ")";
        }
    }

    // ---- sign-in cookie ----

    private static File cookieFile(Context c) {
        return new File(c.getFilesDir(), "yt_cookie");
    }

    public static String cookie(Context c) {
        File f = cookieFile(c);
        if (!f.isFile()) return null;
        try {
            FileInputStream in = new FileInputStream(f);
            byte[] b = new byte[(int) f.length()];
            int n = 0;
            for (int r; n < b.length && (r = in.read(b, n, b.length - n)) > 0; ) n += r;
            in.close();
            return new String(b, 0, n, "UTF-8");
        } catch (Exception e) {
            return null;
        }
    }

    public static void setCookie(Context c, String cookie) throws Exception {
        File f = cookieFile(c);
        if (cookie == null) {
            f.delete();
            return;
        }
        FileOutputStream out = new FileOutputStream(f);
        out.write(cookie.getBytes("UTF-8"));
        out.close();
    }
}
