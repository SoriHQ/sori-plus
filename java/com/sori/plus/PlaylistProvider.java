package com.sori.plus;

import android.content.ContentProvider;
import android.content.ContentUris;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;

import java.io.File;
import java.util.List;

/**
 * Playlists for the streaming library, with MediaStore's playlist API (the app was written for
 * Samsung's MediaProvider), with MediaStore's URI shape too, since the app reads ids from fixed
 * path positions: content://AUTH/external/audio/playlists[/#[/members[/#]]].
 * Stock MediaStore playlists can only hold MediaStore files, so streamed songs need their own.
 * The tables live in the app's library database, so a playlist's songs are a plain SQL join with
 * the library (audio_meta). Runs in the ":provider" process next to the library provider.
 */
public class PlaylistProvider extends ContentProvider {
    public static final String AUTHORITY = "com.sori.music.playlists";
    public static final Uri PLAYLISTS = Uri.parse("content://" + AUTHORITY + "/external/audio/playlists");
    private static final String P = "yt_playlists", M = "yt_playlists_map";
    private SQLiteDatabase db;

    public static Uri members(long playlistId) {
        return PLAYLISTS.buildUpon().appendPath(String.valueOf(playlistId)).appendPath("members").build();
    }

    @Override
    public boolean onCreate() {
        return true;
    }

    private synchronized SQLiteDatabase db() {
        if (db == null) {
            File dir = getContext().getDatabasePath("x").getParentFile();
            for (String name : new String[] {"musicplus.db", "music_player.db"}) {
                File f = new File(dir, name);
                if (!f.isFile()) continue;
                SQLiteDatabase d = SQLiteDatabase.openDatabase(f.getPath(), null, SQLiteDatabase.OPEN_READWRITE);
                Cursor c = d.rawQuery("SELECT 1 FROM sqlite_master WHERE type='table' AND name='audio_meta'", null);
                boolean has = c.moveToFirst();
                c.close();
                if (has) {
                    db = d;
                    break;
                }
                d.close();
            }
            if (db == null) throw new IllegalStateException("library database not found");
            db.execSQL("CREATE TABLE IF NOT EXISTS " + P + " (_id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL,"
                    + " _data TEXT, date_added INTEGER, date_modified INTEGER, yt_id TEXT)");
            db.execSQL("CREATE TABLE IF NOT EXISTS " + M + " (_id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    + " playlist_id INTEGER NOT NULL, audio_id INTEGER NOT NULL, play_order INTEGER NOT NULL)");
            db.execSQL("CREATE INDEX IF NOT EXISTS yt_playlists_map_pl ON " + M + " (playlist_id, play_order)");
        }
        return db;
    }

    /** {playlistId, memberId}: -1 where absent; null if the URI isn't ours. */
    private static long[] parse(Uri uri) {
        List<String> s = uri.getPathSegments(); // external, audio, playlists, #, members, #
        if (s.size() < 3 || !"playlists".equals(s.get(2))) return null;
        long pl = s.size() > 3 ? Long.parseLong(s.get(3)) : -1;
        boolean members = s.size() > 4 && "members".equals(s.get(4));
        long member = members && s.size() > 5 ? Long.parseLong(s.get(5)) : -1;
        return new long[] {pl, members ? 1 : 0, member};
    }

    private static String and(String a, String b) {
        if (a == null || a.trim().isEmpty()) return b;
        if (b == null || b.trim().isEmpty()) return a;
        return "(" + a + ") AND (" + b + ")";
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String sel, String[] args, String sort) {
        long[] p = parse(uri);
        if (p == null) return null;
        Cursor c;
        if (p[1] == 0) {
            String where = p[0] >= 0 ? and(sel, "_id=" + p[0]) : sel;
            c = db().query(P, projection, where, args, null, null, sort);
        } else {
            // Members, MediaStore-style: member columns plus the song's columns.
            StringBuilder cols = new StringBuilder();
            String[] proj = projection != null ? projection : new String[] {"_id", "audio_id", "playlist_id", "play_order", "title", "artist", "album", "duration", "_data", "album_id", "artist_id"};
            for (String col : proj) {
                if (cols.length() > 0) cols.append(',');
                cols.append(memberColumn(col));
            }
            String where = and(sel, "m.playlist_id=" + p[0]);
            if (p[2] >= 0) where = and(where, "m._id=" + p[2]);
            String order = sort == null || sort.trim().isEmpty() ? "m.play_order" : qualify(sort);
            c = db().rawQuery("SELECT " + cols + " FROM " + M + " m JOIN audio_meta a ON a._id=m.audio_id WHERE "
                    + qualifyWhere(where) + " ORDER BY " + order, args);
        }
        c.setNotificationUri(getContext().getContentResolver(), PLAYLISTS);
        return c;
    }

    private static String memberColumn(String col) {
        String t = col.trim();
        if (t.equals("_id")) return "m._id AS _id";
        if (t.equals("audio_id") || t.equals("playlist_id") || t.equals("play_order")) return "m." + t + " AS " + t;
        if (t.matches("[A-Za-z_][A-Za-z0-9_]*")) return "a." + t + " AS " + t;
        return t; // expression ("x AS y", "NULL AS col", ...)
    }

    private static String qualify(String sort) {
        return sort.replaceAll("\\bplay_order\\b", "m.play_order").replaceAll("(?<![.\\w])_id\\b", "m._id")
                .replaceAll("(?<![.\\w])audio_id\\b", "m.audio_id");
    }

    private static String qualifyWhere(String where) {
        return where.replaceAll("(?<![.\\w])_id\\b", "m._id").replaceAll("(?<![.\\w])audio_id\\b", "m.audio_id")
                .replaceAll("(?<![.\\w])play_order\\b", "m.play_order").replaceAll("(?<![.\\w])playlist_id\\b", "m.playlist_id");
    }

    @Override
    public Uri insert(Uri uri, ContentValues v) {
        long[] p = parse(uri);
        if (p == null || v == null) return null;
        long now = System.currentTimeMillis() / 1000;
        long id;
        if (p[1] == 0) {
            ContentValues c = new ContentValues(v);
            if (!c.containsKey("date_added")) c.put("date_added", now);
            c.put("date_modified", now);
            id = db().insert(P, null, c);
        } else {
            id = insertMember(p[0], v);
            touch(p[0]);
        }
        notifyChange();
        return id < 0 ? null : ContentUris.withAppendedId(uri, id);
    }

    @Override
    public int bulkInsert(Uri uri, ContentValues[] values) {
        long[] p = parse(uri);
        if (p == null || p[1] == 0) return super.bulkInsert(uri, values);
        int n = 0;
        SQLiteDatabase d = db();
        d.beginTransaction();
        try {
            for (ContentValues v : values) if (insertMember(p[0], v) >= 0) n++;
            d.setTransactionSuccessful();
        } finally {
            d.endTransaction();
        }
        touch(p[0]);
        notifyChange();
        return n;
    }

    private long insertMember(long playlist, ContentValues v) {
        ContentValues c = new ContentValues();
        c.put("playlist_id", playlist);
        c.put("audio_id", v.getAsLong("audio_id"));
        Integer order = v.getAsInteger("play_order");
        if (order == null) {
            Cursor q = db().rawQuery("SELECT IFNULL(MAX(play_order)+1,0) FROM " + M + " WHERE playlist_id=" + playlist, null);
            q.moveToFirst();
            order = q.getInt(0);
            q.close();
        }
        c.put("play_order", order);
        return db().insert(M, null, c);
    }

    @Override
    public int delete(Uri uri, String sel, String[] args) {
        long[] p = parse(uri);
        if (p == null) return 0;
        int n;
        if (p[1] == 0) {
            String where = p[0] >= 0 ? and(sel, "_id=" + p[0]) : sel;
            // Members of deleted playlists go too.
            Cursor c = db().query(P, new String[] {"_id"}, where, args, null, null, null);
            while (c.moveToNext()) db().delete(M, "playlist_id=" + c.getLong(0), null);
            c.close();
            n = db().delete(P, where, args);
        } else {
            String where = and(sel, "playlist_id=" + p[0]);
            if (p[2] >= 0) where = and(where, "_id=" + p[2]);
            n = db().delete(M, where, args);
            renumber(p[0]);
            touch(p[0]);
        }
        notifyChange();
        return n;
    }

    @Override
    public int update(Uri uri, ContentValues v, String sel, String[] args) {
        long[] p = parse(uri);
        if (p == null) return 0;
        int n;
        if (p[1] == 0) {
            String where = p[0] >= 0 ? and(sel, "_id=" + p[0]) : sel;
            ContentValues c = new ContentValues(v);
            c.put("date_modified", System.currentTimeMillis() / 1000);
            n = db().update(P, c, where, args);
        } else {
            String where = and(sel, "playlist_id=" + p[0]);
            if (p[2] >= 0) where = and(where, "_id=" + p[2]);
            n = db().update(M, v, where, args);
            touch(p[0]);
        }
        notifyChange();
        return n;
    }

    /** Move a member from one position to another (MediaStore.Audio.Playlists.Members.moveItem). */
    static boolean move(SQLiteDatabase d, long playlist, int from, int to) {
        Cursor c = d.rawQuery("SELECT _id FROM " + M + " WHERE playlist_id=" + playlist + " ORDER BY play_order", null);
        java.util.ArrayList<Long> ids = new java.util.ArrayList<Long>();
        while (c.moveToNext()) ids.add(c.getLong(0));
        c.close();
        if (from < 0 || to < 0 || from >= ids.size() || to >= ids.size()) return false;
        ids.add(to, ids.remove(from));
        d.beginTransaction();
        try {
            for (int i = 0; i < ids.size(); i++) d.execSQL("UPDATE " + M + " SET play_order=" + i + " WHERE _id=" + ids.get(i));
            d.setTransactionSuccessful();
        } finally {
            d.endTransaction();
        }
        return true;
    }

    @Override
    public android.os.Bundle call(String method, String arg, android.os.Bundle extras) {
        if ("move".equals(method) && extras != null) {
            boolean ok = move(db(), extras.getLong("playlist"), extras.getInt("from"), extras.getInt("to"));
            touch(extras.getLong("playlist"));
            notifyChange();
            android.os.Bundle r = new android.os.Bundle();
            r.putBoolean("ok", ok);
            return r;
        }
        return null;
    }

    private void renumber(long playlist) {
        Cursor c = db().rawQuery("SELECT _id FROM " + M + " WHERE playlist_id=" + playlist + " ORDER BY play_order", null);
        int i = 0;
        while (c.moveToNext()) db().execSQL("UPDATE " + M + " SET play_order=" + (i++) + " WHERE _id=" + c.getLong(0));
        c.close();
    }

    private void touch(long playlist) {
        db().execSQL("UPDATE " + P + " SET date_modified=" + System.currentTimeMillis() / 1000 + " WHERE _id=" + playlist);
    }

    private void notifyChange() {
        getContext().getContentResolver().notifyChange(PLAYLISTS, null);
    }

    @Override
    public String getType(Uri uri) {
        return null;
    }

    /** Hook for S.Members_moveItem: playlists of the streaming library move here. */
    public static boolean moveItem(android.content.ContentResolver res, long playlist, int from, int to) {
        android.os.Bundle b = new android.os.Bundle();
        b.putLong("playlist", playlist);
        b.putInt("from", from);
        b.putInt("to", to);
        android.os.Bundle r = res.call(PLAYLISTS, "move", null, b);
        return r != null && r.getBoolean("ok");
    }
}
