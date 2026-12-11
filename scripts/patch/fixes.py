#!/usr/bin/env python3
"""Targeted smali fixes found while running the port on modern Android. Idempotent.

Each entry: (file relative to smali dir, old text, new text, reason).
Usage: fixes.py <smali_dir>
"""
import os, re, sys

FIXES = [
    # Hidden AudioManager "media silent mode" (Samsung framework) doesn't exist on stock Android:
    # report it off and ignore changes.
    ('com/samsung/library/music/audio/SecAudioManager.smali',
     '''    .line 481
    invoke-static {}, Landroid/media/AudioManager;->isMediaSilentMode()Z

    move-result v0
''',
     '''    .line 481
    const/4 v0, 0x0
''',
     'hidden API: AudioManager.isMediaSilentMode'),
    ('com/samsung/library/music/audio/SecAudioManager.smali',
     '''    .line 469
    invoke-static {p1}, Landroid/media/AudioManager;->setMediaSilentMode(Z)V
''',
     '''    .line 469
    nop
''',
     'hidden API: AudioManager.setMediaSilentMode'),
    # The app refers to its own package by name (media-button receiver, package checks).
    ('com/samsung/musicplus/service/PlayerService.smali',
     '''    const-string v1, "com.sec.android.app.music"

    const-class v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;''',
     '''    const-string v1, "com.sec.android.app.music.legacy"

    const-class v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;''',
     'package rename: media button receiver'),
    ('com/samsung/musicplus/util/UiUtils.smali',
     '''.field public static final PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.music"''',
     '''.field public static final PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.music.legacy"''',
     'package rename: UiUtils.PACKAGE_NAME'),
    # baksmali couldn't resolve one odexed (quickened) call and left a throw; it is View.getId()
    # on the fragment's parent view (support library, FragmentActivity.onCreateView).
    ('android/support/v4/app/FragmentActivity.smali',
     '''    .local v5, "parent":Landroid/view/View;
    if-eqz v5, :cond_41

    #Replaced unresolvable odex instruction with a throw
    throw v5
''',
     '''    .local v5, "parent":Landroid/view/View;
    if-eqz v5, :cond_41

    invoke-virtual {v5}, Landroid/view/View;->getId()I
''',
     'deodex: unresolved View.getId()'),
    # Samsung's artists/# meant the artist id, as the app's lists now use for row ids.
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     '''    :pswitch_16b
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1105
    const-string v3, "_id=?"''',
     '''    :pswitch_16b
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1105
    const-string v3, "artist_id=?"''',
     'own provider: artists/# by artist_id'),
    # Samsung's albums/# meant the album id, as the app's lists now use for row ids.
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     '''    :pswitch_190
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1140
    const-string v3, "_id=?"''',
     '''    :pswitch_190
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1140
    const-string v3, "album_id=?"''',
     'own provider: albums/# by album_id'),
    # AlarmManager.set became inexact for targets >= 19; the sleep timer (Music auto off) must be exact.
    ('com/samsung/musicplus/service/PlayerService.smali',
     'invoke-virtual {v1, v2, v3, v4, v5}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V',
     'invoke-virtual {v1, v2, v3, v4, v5}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V',
     'exact alarm'),
    ('com/samsung/musicplus/service/PlayerService.smali',
     'invoke-virtual {v0, v3, v4, v5, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V',
     'invoke-virtual {v0, v3, v4, v5, v1}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V',
     'exact alarm'),
    ('com/samsung/musicplus/settings/PlayerSettingFragment.smali',
     'invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V',
     'invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V',
     'exact alarm'),
    # ...and let the provider's matcher accept them (S.MusicProvider_extraQuery answers them).
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     '''    const-string v2, "audio/music_genres"

    const/16 v3, 0x471

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
''',
     '''    const-string v2, "audio/music_genres"

    const/16 v3, 0x471

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "audio/music_composers"

    const/16 v3, 0x4f0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "audio/music_years"

    const/16 v3, 0x4f1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
''',
     'own provider: match composer/year URIs'),
    # Composer/year lists were Samsung MediaProvider views; serve them from the app's own provider.
    ('com/samsung/musicplus/util/ListUtils.smali',
     'const-string v0, "content://media/external/audio/media/music_composers"',
     'const-string v0, "content://com.sec.android.app.music.legacy.musicplus/audio/music_composers"',
     'composers list: own provider'),
    ('com/samsung/musicplus/util/ListUtils.smali',
     'const-string v0, "content://media/external/audio/media/music_years"',
     'const-string v0, "content://com.sec.android.app.music.legacy.musicplus/audio/music_years"',
     'years list: own provider'),
    # Modern MediaProvider uses strict SQL: double-quoted strings are identifiers, not literals.
    ('com/samsung/musicplus/util/UiUtils.smali',
     r'''const-string v3, "_data LIKE \"%FavoriteList#328795!432@1341\""''',
     r'''const-string v3, "_data LIKE '%FavoriteList#328795!432@1341'"''',
     'strict SQL: favourites playlist lookup'),
    ('com/samsung/musicplus/service/NowPlayingDbUpdater.smali',
     r'''const-string v3, "_data LIKE \"%now playing list 0123456789\""''',
     r'''const-string v3, "_data LIKE '%now playing list 0123456789'"''',
     'strict SQL: now-playing playlist lookup'),
    # Samsung's MediaProvider hid the app's internal playlists; the app's own provider doesn't.
    ('com/samsung/musicplus/util/ListUtils$PlaylistTabQueryArgs.smali',
     r'''const-string v0, "name NOT IN (\'Reorder playlist\')"''',
     r'''const-string v0, "name NOT IN (\'Reorder playlist\', \'FavoriteList#328795!432@1341\', \'now playing list 0123456789\')"''',
     'hide internal playlists in playlist tab'),
    # Own provider's search SQL (unused on the Grand Prime, which searched Samsung's MediaProvider)
    # has a stray comma before FROM, and yields "AND ()" when there is no keyword.
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     'const-string v1, "1 AS grouporder, "', 'const-string v1, "1 AS grouporder "', 'search SQL: comma 1'),
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     'const-string v1, "2 AS grouporder, "', 'const-string v1, "2 AS grouporder "', 'search SQL: comma 2'),
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     'const-string v1, "3 AS grouporder, "', 'const-string v1, "3 AS grouporder "', 'search SQL: comma 3'),
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     '''    :cond_fa
    sget-object v13, Lcom/samsung/musicplus/provider/MusicProvider;->SEARCH_QUERY_FORMAT:Ljava/lang/String;
''',
     '''    :cond_fa
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :musicport_search_nonempty

    const-string v3, "1"

    :musicport_search_nonempty
    sget-object v13, Lcom/samsung/musicplus/provider/MusicProvider;->SEARCH_QUERY_FORMAT:Ljava/lang/String;
''', 'search SQL: empty filter'),
    # MediaStore's title/artist/album keys are hex strings nowadays; the app's search matches keys
    # built by its own SecDatabaseUtils.keyFor(), so recompute them while syncing.
    ('com/samsung/musicplus/provider/MusicContents$Audio$Media.smali',
     '''    :cond_1da
    return-object v4
''',
     '''    :cond_1da
    invoke-static {v4}, Lcom/musicport/shim/S;->Media_fixKeys(Landroid/content/ContentValues;)V

    return-object v4
''', 'sync: app-style collation keys'),
    # List loaders on MediaStore URIs (playlist members) request Samsung-only columns.
    ('com/samsung/musicplus/widget/fragment/CommonListFragment.smali',
     '''    invoke-direct/range {v0 .. v6}, Landroid/content/CursorLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
''',
     '''    invoke-static {v2, v3}, Lcom/musicport/shim/S;->MediaStore_fixProjection(Landroid/net/Uri;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct/range {v0 .. v6}, Landroid/content/CursorLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
''', 'list loader: MediaStore-safe projection'),
    # "Set as": the track URI handed in points at the unexported own provider.
    ('com/samsung/musicplus/player/SetAsActivity.smali',
     '''    check-cast v7, Landroid/net/Uri;

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;
''',
     '''    check-cast v7, Landroid/net/Uri;

    invoke-static {v7}, Lcom/musicport/shim/S;->SetAs_publicUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v7

    iput-object v7, p0, Lcom/samsung/musicplus/player/SetAsActivity;->mUri:Landroid/net/Uri;
''', 'set as: MediaStore track URI'),
]

# Replacements limited to one method body: (file, method-name regex, [(old, new), ...], reason).
SCOPED = [
    # Sync from MediaStore reads a positional projection; swap Samsung-only MediaProvider columns
    # for stock columns of the same type (genre/year exist since API 30; no sampling-rate/bit-depth
    # on AOSP -> is_drm, always 0).
    ('com/samsung/musicplus/provider/MusicContents$Audio$Media.smali', r'static constructor <clinit>',
     [('"genre_name"', '"genre"'), ('"year_name"', '"year"'),
      ('"sampling_rate"', '"is_drm"'), ('"bit_depth"', '"is_drm"')],
     'MediaStore sync projection: stock column names'),
]


def apply_scoped(root):
    for rel, meth, pairs, why in SCOPED:
        p = os.path.join(root, rel)
        s = open(p, encoding='utf-8').read()
        m = re.search(r'^\.method [^\n]*' + meth + r'.*?^\.end method', s, re.S | re.M)
        if not m:
            sys.exit(f'fix "{why}": method not found in {rel}')
        body = m.group(0)
        new = body
        for old, rep in pairs:
            new = re.sub(r'(const-string v\d+, )' + re.escape(old), lambda mm: mm.group(1) + rep, new)
        if new != body:
            open(p, 'w', encoding='utf-8').write(s.replace(body, new))
            print(f'applied: {why}')


# Whole-method replacements: (file, exact .method line, new body without .method/.end lines, reason).
AUTH_URI = 'content://com.sec.android.app.music.legacy.musicplus'


def _uri_body(uri):
    return f'''    .registers 1

    const-string v0, "{uri}"

    invoke-static {{v0}}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
'''


METHODS = [
    # The UI reads the library through these getters. On the Grand Prime they pointed at Samsung's
    # extended MediaProvider; stock Android lacks those paths/columns, so point them at the app's own
    # MusicProvider, which mirrors that schema and syncs itself from MediaStore.
    ('com/samsung/musicplus/provider/MusicContents.smali',
     '.method private static final getContentUri()Landroid/net/Uri;', _uri_body(AUTH_URI + '/audio/media'),
     'library source: tracks -> own provider'),
    ('com/samsung/musicplus/provider/MusicContents.smali',
     '.method private static getSearchContentUri()Landroid/net/Uri;', _uri_body(AUTH_URI + '/audio/search/fancy'),
     'library source: search -> own provider'),
    ('com/samsung/musicplus/util/ListUtils.smali',
     '.method private static final getAlbumContentUri()Landroid/net/Uri;', _uri_body(AUTH_URI + '/audio/albums'),
     'library source: albums -> own provider'),
    ('com/samsung/musicplus/util/ListUtils.smali',
     '.method private static final getArtistsContentUri()Landroid/net/Uri;', _uri_body(AUTH_URI + '/audio/artists'),
     'library source: artists -> own provider'),
    ('com/samsung/musicplus/util/ListUtils.smali',
     '.method private static final getFoldersContentUri()Landroid/net/Uri;', _uri_body(AUTH_URI + '/audio/music_folders'),
     'library source: folders -> own provider'),
    ('com/samsung/musicplus/util/ListUtils.smali',
     '.method private static final getGenresContentUri()Landroid/net/Uri;', _uri_body(AUTH_URI + '/audio/music_genres'),
     'library source: genres -> own provider'),
    ('com/samsung/musicplus/util/ListUtils.smali',
     '.method private static final getPlaylistContentUri()Landroid/net/Uri;',
     # Kept on MediaStore (the original target): the own provider only forwards playlist *queries*
     # there, so inserts through it (e.g. creating the favourites list) never reached MediaStore.
     '''    .registers 1

    sget-object v0, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    return-object v0
''',
     'library source: playlists -> MediaStore'),
    ('com/samsung/musicplus/util/ListUtils.smali',
     '.method public static final getPlaylistMembersContentUri(J)Landroid/net/Uri;',
     # Also kept on MediaStore (original). Track ids match MediaStore's (see Media_fixKeys), and the
     # own provider forwards member reads there anyway, so writes must go there as well.
     '''    .registers 4

    const-string v1, "external"

    invoke-static {v1, p0, p1}, Landroid/provider/MediaStore$Audio$Playlists$Members;->getContentUri(Ljava/lang/String;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
''',
     'library source: playlist members -> MediaStore'),
]

# Code inserted right after a method's .prologue: (file, exact .method line, smali text, reason).
INSERTS = [
    # Samsung's MediaProvider computed these columns for its grouped album/artist views; the app's
    # own provider passes the projection straight to SQLite, so turn them into aggregates there.
    ('com/samsung/musicplus/provider/MusicProvider.smali',
     '.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;',
     '''    invoke-static/range {p1 .. p2}, Lcom/musicport/shim/S;->MusicProvider_fixProjection(Landroid/net/Uri;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2


    invoke-static/range {p0 .. p5}, Lcom/musicport/shim/S;->MusicProvider_extraQuery(Landroid/content/ContentProvider;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :musicport_no_extra_query

    return-object v3

    :musicport_no_extra_query

''', 'own provider: computed album/artist columns'),
    # Album ids reach the art loader truncated to int in many places; restore the 64-bit id.
    ('com/samsung/musicplus/util/AlbumArtUtils.smali',
     '.method private static getArtworkQuickInternal(Landroid/content/Context;Landroid/net/Uri;JII)Landroid/graphics/Bitmap;',
     '''    invoke-static/range {p2 .. p3}, Lcom/musicport/shim/S;->Album_fullId(J)J

    move-result-wide p2

''', 'album art: full album id'),
]


def apply_inserts(root):
    for rel, header, code, why in INSERTS:
        p = os.path.join(root, rel)
        s = open(p, encoding='utf-8').read()
        start = s.find(header + '\n')
        if start < 0:
            sys.exit(f'fix "{why}": method header not found in {rel}')
        end = s.find('.end method', start)
        body = s[start:end]
        if code in body:
            continue
        anchor = body.find('    .prologue\n')
        if anchor < 0:
            sys.exit(f'fix "{why}": no .prologue in method')
        pos = start + anchor + len('    .prologue\n')
        s = s[:pos] + code + s[pos:]
        open(p, 'w', encoding='utf-8').write(s)
        print(f'applied: {why}')


def apply_methods(root):
    for rel, header, body, why in METHODS:
        p = os.path.join(root, rel)
        s = open(p, encoding='utf-8').read()
        start = s.find(header + '\n')
        if start < 0:
            sys.exit(f'fix "{why}": method header not found in {rel}')
        end = s.find('.end method', start)
        new_method = header + '\n' + body + '.end method'
        if s[start:end + len('.end method')] == new_method:
            continue
        s = s[:start] + new_method + s[end + len('.end method'):]
        open(p, 'w', encoding='utf-8').write(s)
        print(f'applied: {why}')


def main(root):
    apply_scoped(root)
    apply_methods(root)
    apply_inserts(root)
    for rel, old, new, why in FIXES:
        p = os.path.join(root, rel)
        s = open(p, encoding='utf-8').read()
        if new in s:  # already applied (also when new contains old)
            continue
        n = s.count(old)
        if n != 1:
            sys.exit(f'fix "{why}": expected 1 match in {rel}, found {n}')
        open(p, 'w', encoding='utf-8').write(s.replace(old, new))
        print(f'applied: {why}')


if __name__ == '__main__':
    main(sys.argv[1])
