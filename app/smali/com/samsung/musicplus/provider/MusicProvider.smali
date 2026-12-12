.class public Lcom/samsung/musicplus/provider/MusicProvider;
.super Landroid/content/ContentProvider;
.source "MusicProvider.java"

# interfaces
.implements Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/provider/MusicProvider$MusicDBHelper;
    }
.end annotation


# static fields
.field private static final ALBUM_SEARCH_KEY:Ljava/lang/String;

.field private static final ARTIST_SEARCH_KEY:Ljava/lang/String;

.field private static final AUDIO_ALBUMART:I = 0x460

.field private static final AUDIO_ALBUMART_FILE_ID:I = 0x462

.field private static final AUDIO_ALBUMART_ID:I = 0x461

.field private static final AUDIO_ALBUMS:I = 0x45d

.field private static final AUDIO_ALBUMS_ID:I = 0x45e

.field private static final AUDIO_ARTISTS:I = 0x45b

.field private static final AUDIO_ARTISTS_ID:I = 0x45c

.field private static final AUDIO_ARTISTS_ID_ALBUMS:I = 0x45f

.field public static final AUDIO_MEDIA:I = 0x44c

.field public static final AUDIO_MEDIA_BASE:I = 0x3e8

.field public static final AUDIO_MEDIA_ID:I = 0x44d

.field public static final AUDIO_MEDIA_ID_PLAYLISTS:I = 0x450

.field public static final AUDIO_MEDIA_ID_PLAYLISTS_ID:I = 0x451

.field public static final AUDIO_MEDIA_SYNC_UPDATE:I = 0x473

.field private static final AUDIO_MUSIC_FOLDERS_VIEW:I = 0x470

.field private static final AUDIO_MUSIC_GENRES_VIEW:I = 0x471

.field public static final AUDIO_PLAYLISTS:I = 0x456

.field public static final AUDIO_PLAYLISTS_ID:I = 0x457

.field public static final AUDIO_PLAYLISTS_ID_MEMBERS:I = 0x458

.field private static final AUDIO_PLAYLISTS_ID_MEMBERS_CACHE:I = 0x463

.field public static final AUDIO_PLAYLISTS_ID_MEMBERS_FOR_CLOUD:I = 0x459

.field public static final AUDIO_PLAYLISTS_ID_MEMBERS_ID:I = 0x45a

.field private static final AUDIO_SEARCH_FANCY:I = 0x472

.field private static final AUDIO_TABLE_COLUMNS_DEFINITION:Ljava/lang/String; = "_id INTEGER PRIMARY KEY AUTOINCREMENT,source_id INTEGER NOT NULL,_data TEXT unique on conflict ignore,_display_name TEXT,_size INTEGER,date_added INTEGER,date_modified INTEGER,mime_type TEXT,title TEXT,title_key TEXT,duration INTEGER,composer TEXT,track INTEGER,year INTEGER,bucket_id TEXT,bucket_display_name TEXT,bucket_order INTEGER default 1,artist_id INTEGER,artist_group_id INTEGER,artist TEXT,artist_key TEXT,album_id INTEGER,album_group_id INTEGER,album TEXT,album_key TEXT,album_artist TEXT,genre_name TEXT default \'<unknown>\',year_name TEXT default \'<unknown>\',recently_played INTEGER default 0,most_played INTEGER default 0,recently_added_remove_flag INTEGER default 0,is_favorite INTEGER default 0,is_music INTEGER default 1,sampling_rate INTEGER, bit_depth INTEGER, media_type INTEGER"

.field private static final CLASSNAME:Ljava/lang/String;

.field static final DATABASE_VERSION:I = 0x2

.field private static final EXTERNAL_STORAGE_SD_PATH:Ljava/lang/String; = "/storage/extSdCard"

.field private static final SEARCH_QUERY_FORMAT:Ljava/lang/String;

.field static final SEC_PLAYLIST_COLUMNS_ADDED:Ljava/lang/String; = ",mini_thumb_data"

.field private static final SYNC_TYPE_BASE:I = 0x64

.field private static final SYNC_TYPE_DELETE:I = 0x66

.field private static final SYNC_TYPE_INSERT:I = 0x65

.field private static final SYNC_TYPE_UPDATE:I = 0x67

.field private static final TITLE_PINYIN:Ljava/lang/String; = "title_pinyin"

.field private static final TITLE_SEARCH_KEY:Ljava/lang/String;

.field private static final URI_MATCHER:Landroid/content/UriMatcher;

.field protected static mCollator:Ljava/text/Collator;

.field public static final sAudioMapSyncTable:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final sPlaylistsMapSyncTable:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBackupFavoriteList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mLocaleChangeReceiver:Landroid/content/BroadcastReceiver;

.field private mShutdownReceiver:Landroid/content/BroadcastReceiver;

.field private mSrcProviderObserver:Landroid/database/ContentObserver;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .prologue
    const/16 v4, 0x472

    .line 66
    const-class v0, Lcom/samsung/musicplus/provider/MusicProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    .line 68
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_299

    const-string v0, "||\' \'||artist_search_key"

    :goto_10
    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->ARTIST_SEARCH_KEY:Ljava/lang/String;

    .line 71
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_29d

    const-string v0, "||\' \'||album_search_key"

    :goto_18
    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->ALBUM_SEARCH_KEY:Ljava/lang/String;

    .line 74
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_2a1

    const-string v0, "||\' \'||title_search_key"

    :goto_20
    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->TITLE_SEARCH_KEY:Ljava/lang/String;

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SELECT artist_id as _id,\'artist\' AS mime_type,artist,media_type,artist_group_id,artist_key,NULL AS album,album_id,NULL AS album_group_id,NULL AS album_key,NULL AS title,artist AS text1,NULL AS text2,count(distinct album) AS data1,count(*) AS data2,artist_key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicProvider;->ARTIST_SEARCH_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AS match,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'content://media/external/audio/artists/\'||_id AS suggest_intent_data,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "1 AS grouporder "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "FROM audio WHERE (artist!=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "<unknown>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\') AND (%1$s) group by artist_group_id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "UNION ALL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "SELECT album_id as _id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'album\' AS mime_type,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "media_type,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS artist_group_id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS artist_key,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "album,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS album_id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "album_group_id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "album_key,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS title,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "album AS text1,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist AS text2,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS data1,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS data2,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist_key||\' \'||album_key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicProvider;->ARTIST_SEARCH_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicProvider;->ALBUM_SEARCH_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AS match,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'content://media/external/audio/albums/\'||_id AS suggest_intent_data,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "2 AS grouporder "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "FROM audio WHERE (album!=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "<unknown>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\')  AND (%2$s) group by album_group_id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "UNION ALL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "SELECT searchhelpertitle._id as _id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mime_type,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "media_type,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist_group_id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist_key,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "album,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "searchhelpertitle.album_id AS album_id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "album_group_id,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "album_key,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "title,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "title AS text1,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist AS text2,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS data1,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NULL AS data2,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "artist_key||\' \'||album_key||\' \'||title_key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicProvider;->ARTIST_SEARCH_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicProvider;->ALBUM_SEARCH_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicProvider;->TITLE_SEARCH_KEY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AS match,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'content://media/external/audio/media/\'||searchhelpertitle._id AS "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "suggest_intent_data,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "3 AS grouporder "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "FROM searchhelpertitle WHERE (title != \'\') AND (%3$s)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->SEARCH_QUERY_FORMAT:Ljava/lang/String;

    .line 260
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    .line 321
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/media"

    const/16 v3, 0x44c

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 322
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/media/#"

    const/16 v3, 0x44d

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 323
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/media/sync_update"

    const/16 v3, 0x473

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 325
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/media/#/playlists"

    const/16 v3, 0x450

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 327
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/media/#/playlists/#"

    const/16 v3, 0x451

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 329
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/playlists"

    const/16 v3, 0x456

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 330
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/playlists/#"

    const/16 v3, 0x457

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 331
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/playlists/#/members"

    const/16 v3, 0x458

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 333
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/playlists/members/cache"

    const/16 v3, 0x463

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 337
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/playlists/#/members_cloud"

    const/16 v3, 0x459

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 339
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/playlists/#/members/#"

    const/16 v3, 0x45a

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 341
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/artists"

    const/16 v3, 0x45b

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 342
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/artists/#"

    const/16 v3, 0x45c

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 343
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/artists/#/albums"

    const/16 v3, 0x45f

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 345
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/albums"

    const/16 v3, 0x45d

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 346
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/albums/#"

    const/16 v3, 0x45e

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 347
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/albumart"

    const/16 v3, 0x460

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 348
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/albumart/#"

    const/16 v3, 0x461

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 349
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/media/#/albumart"

    const/16 v3, 0x462

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 352
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/music_folders"

    const/16 v3, 0x470

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 355
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/music_genres"

    const/16 v3, 0x471

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "audio/music_composers"

    const/16 v3, 0x4f0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "audio/music_years"

    const/16 v3, 0x4f1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 358
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/search/fancy"

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 359
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    const-string v1, "com.sori.music.library"

    const-string v2, "audio/search/fancy/*"

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1933
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sPlaylistsMapSyncTable:Ljava/util/HashMap;

    .line 1935
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sAudioMapSyncTable:Ljava/util/HashMap;

    return-void

    .line 68
    :cond_299
    const-string v0, ""

    goto/16 :goto_10

    .line 71
    :cond_29d
    const-string v0, ""

    goto/16 :goto_18

    .line 74
    :cond_2a1
    const-string v0, ""

    goto/16 :goto_20
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    .line 317
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 894
    new-instance v0, Lcom/samsung/musicplus/provider/MusicProvider$1;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/provider/MusicProvider$1;-><init>(Lcom/samsung/musicplus/provider/MusicProvider;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mSrcProviderObserver:Landroid/database/ContentObserver;

    .line 964
    new-instance v0, Lcom/samsung/musicplus/provider/MusicProvider$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/provider/MusicProvider$2;-><init>(Lcom/samsung/musicplus/provider/MusicProvider;)V

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mLocaleChangeReceiver:Landroid/content/BroadcastReceiver;

    .line 980
    new-instance v0, Lcom/samsung/musicplus/provider/MusicProvider$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/provider/MusicProvider$3;-><init>(Lcom/samsung/musicplus/provider/MusicProvider;)V

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mShutdownReceiver:Landroid/content/BroadcastReceiver;

    .line 1826
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mBackupFavoriteList:Ljava/util/List;

    .line 318
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4
    .param p0, "x0"    # Landroid/content/Context;
    .param p1, "x1"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "x2"    # I
    .param p3, "x3"    # I

    .prologue
    .line 64
    invoke-static {p0, p1, p2, p3}, Lcom/samsung/musicplus/provider/MusicProvider;->updateDatabase(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/provider/MusicProvider;)Landroid/database/sqlite/SQLiteDatabase;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/provider/MusicProvider;

    .prologue
    .line 64
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .registers 1

    .prologue
    .line 64
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/provider/MusicProvider;)Landroid/database/ContentObserver;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/provider/MusicProvider;

    .prologue
    .line 64
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mSrcProviderObserver:Landroid/database/ContentObserver;

    return-object v0
.end method

.method private bulkInsertInternal(Landroid/net/Uri;[Landroid/content/ContentValues;I)I
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # [Landroid/content/ContentValues;
    .param p3, "match"    # I

    .prologue
    .line 1270
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1271
    const/4 v2, 0x0

    .line 1273
    .local v2, "numInserted":I
    :try_start_6
    array-length v1, p2

    .line 1274
    .local v1, "len":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_8
    if-ge v0, v1, :cond_16

    .line 1275
    aget-object v3, p2, v0

    if-eqz v3, :cond_13

    .line 1276
    aget-object v3, p2, v0

    invoke-direct {p0, p1, p3, v3}, Lcom/samsung/musicplus/provider/MusicProvider;->insertInternal(Landroid/net/Uri;ILandroid/content/ContentValues;)Landroid/net/Uri;

    .line 1274
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 1280
    :cond_16
    move v2, v1

    .line 1281
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1c
    .catchall {:try_start_6 .. :try_end_1c} :catchall_25

    .line 1283
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1286
    invoke-direct {p0, p1, p3}, Lcom/samsung/musicplus/provider/MusicProvider;->notifyMultipleChanges(Landroid/net/Uri;I)V

    .line 1287
    return v2

    .line 1283
    .end local v0    # "i":I
    .end local v1    # "len":I
    :catchall_25
    move-exception v3

    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v3
.end method

.method private bulkUpdate(I[Landroid/content/ContentValues;)I
    .registers 9
    .param p1, "match"    # I
    .param p2, "values"    # [Landroid/content/ContentValues;

    .prologue
    .line 1943
    sget-object v4, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v5, "bulkUpdate() is called."

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1945
    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1946
    const/4 v3, 0x0

    .line 1948
    .local v3, "numInserted":I
    :try_start_d
    array-length v2, p2

    .line 1949
    .local v2, "len":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_f
    if-ge v1, v2, :cond_1d

    .line 1950
    aget-object v4, p2, v1

    if-eqz v4, :cond_1a

    .line 1951
    aget-object v4, p2, v1

    invoke-direct {p0, p1, v4}, Lcom/samsung/musicplus/provider/MusicProvider;->updateInternal(ILandroid/content/ContentValues;)I

    .line 1949
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 1954
    :cond_1d
    move v3, v2

    .line 1955
    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_23
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_d .. :try_end_23} :catch_29
    .catchall {:try_start_d .. :try_end_23} :catchall_31

    .line 1962
    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1964
    .end local v1    # "i":I
    .end local v2    # "len":I
    :goto_28
    return v3

    .line 1956
    :catch_29
    move-exception v0

    .line 1960
    .local v0, "e":Landroid/database/sqlite/SQLiteException;
    const/4 v3, 0x0

    .line 1962
    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    goto :goto_28

    .end local v0    # "e":Landroid/database/sqlite/SQLiteException;
    :catchall_31
    move-exception v4

    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v4
.end method

.method public static cleanHashTable()V
    .registers 1

    .prologue
    .line 1924
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sPlaylistsMapSyncTable:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1925
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sAudioMapSyncTable:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1926
    return-void
.end method

.method private combine(Ljava/util/List;[Ljava/lang/String;)[Ljava/lang/String;
    .registers 9
    .param p2, "userArgs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")[",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 1203
    .local p1, "prepend":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    .line 1204
    .local v2, "presize":I
    if-nez v2, :cond_7

    .line 1216
    .end local p2    # "userArgs":[Ljava/lang/String;
    :goto_6
    return-object p2

    .line 1208
    .restart local p2    # "userArgs":[Ljava/lang/String;
    :cond_7
    if-eqz p2, :cond_1c

    array-length v3, p2

    .line 1209
    .local v3, "usersize":I
    :goto_a
    add-int v4, v2, v3

    new-array v0, v4, [Ljava/lang/String;

    .line 1210
    .local v0, "combined":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_f
    if-ge v1, v2, :cond_1e

    .line 1211
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v0, v1

    .line 1210
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 1208
    .end local v0    # "combined":[Ljava/lang/String;
    .end local v1    # "i":I
    .end local v3    # "usersize":I
    :cond_1c
    const/4 v3, 0x0

    goto :goto_a

    .line 1213
    .restart local v0    # "combined":[Ljava/lang/String;
    .restart local v1    # "i":I
    .restart local v3    # "usersize":I
    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    if-ge v1, v3, :cond_2a

    .line 1214
    add-int v4, v2, v1

    aget-object v5, p2, v1

    aput-object v5, v0, v4

    .line 1213
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_2a
    move-object p2, v0

    .line 1216
    goto :goto_6
.end method

.method private static computeChineseSortKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 16
    .param p0, "displayName"    # Ljava/lang/String;

    .prologue
    .line 2055
    const-string v13, "<unknown>"

    invoke-virtual {p0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b

    .line 2056
    const-string v10, "\u0001"

    .line 2118
    :cond_a
    :goto_a
    return-object v10

    .line 2058
    :cond_b
    const-string v13, "[\\[\\]\\(\\)\"\'.,?!]"

    const-string v14, ""

    invoke-virtual {p0, v13, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2059
    invoke-static {}, Lcom/samsung/musicplus/util/HanziToPinyin;->getInstance()Lcom/samsung/musicplus/util/HanziToPinyin;

    move-result-object v13

    invoke-virtual {v13, p0}, Lcom/samsung/musicplus/util/HanziToPinyin;->get(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v12

    .line 2060
    .local v12, "tokens":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/samsung/musicplus/util/HanziToPinyin$Token;>;"
    const-string v6, ""

    .line 2062
    .local v6, "result":Ljava/lang/String;
    if-eqz v12, :cond_1da

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-lez v13, :cond_1da

    .line 2063
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 2064
    .local v5, "n":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 2065
    .local v3, "keyBuilder":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_33
    if-ge v1, v5, :cond_7c

    .line 2066
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/samsung/musicplus/util/HanziToPinyin$Token;

    .line 2067
    .local v11, "token":Lcom/samsung/musicplus/util/HanziToPinyin$Token;
    iget v13, v11, Lcom/samsung/musicplus/util/HanziToPinyin$Token;->type:I

    const/4 v14, 0x2

    if-ne v13, v14, :cond_60

    .line 2068
    iget-object v13, v11, Lcom/samsung/musicplus/util/HanziToPinyin$Token;->source:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->toCharArray()[C

    move-result-object v7

    .line 2069
    .local v7, "sources":[C
    iget-object v13, v11, Lcom/samsung/musicplus/util/HanziToPinyin$Token;->target:Ljava/lang/String;

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 2070
    .local v9, "targets":[Ljava/lang/String;
    array-length v13, v7

    array-length v14, v9

    if-ge v13, v14, :cond_5e

    array-length v4, v7

    .line 2072
    .local v4, "m":I
    :goto_53
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_54
    if-ge v2, v4, :cond_79

    .line 2073
    aget-object v13, v9, v2

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2072
    add-int/lit8 v2, v2, 0x1

    goto :goto_54

    .line 2070
    .end local v2    # "j":I
    .end local v4    # "m":I
    :cond_5e
    array-length v4, v9

    goto :goto_53

    .line 2079
    .end local v7    # "sources":[C
    .end local v9    # "targets":[Ljava/lang/String;
    :cond_60
    iget-object v13, v11, Lcom/samsung/musicplus/util/HanziToPinyin$Token;->target:Ljava/lang/String;

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 2080
    .restart local v9    # "targets":[Ljava/lang/String;
    const/4 v2, 0x0

    .restart local v2    # "j":I
    :goto_69
    array-length v13, v9

    if-ge v2, v13, :cond_79

    .line 2081
    aget-object v13, v9, v2

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2082
    const/16 v13, 0x20

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2080
    add-int/lit8 v2, v2, 0x1

    goto :goto_69

    .line 2065
    :cond_79
    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 2087
    .end local v2    # "j":I
    .end local v9    # "targets":[Ljava/lang/String;
    .end local v11    # "token":Lcom/samsung/musicplus/util/HanziToPinyin$Token;
    :cond_7c
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    .line 2088
    .local v10, "tmp":Ljava/lang/String;
    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2089
    .local v0, "firstLetter":Ljava/lang/String;
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v13

    sput-object v13, Lcom/samsung/musicplus/provider/MusicProvider;->mCollator:Ljava/text/Collator;

    .line 2090
    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2093
    .local v8, "symbol":Ljava/lang/String;
    sget-object v13, Lcom/samsung/musicplus/provider/MusicProvider;->mCollator:Ljava/text/Collator;

    const-string v14, "#"

    invoke-virtual {v13, v0, v14}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    const/4 v14, -0x1

    if-ne v13, v14, :cond_b8

    .line 2094
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2095
    :cond_b8
    const-string v13, "%7C"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_d5

    .line 2096
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2097
    :cond_d5
    const-string v13, "%5B"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_f2

    .line 2098
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2099
    :cond_f2
    const-string v13, "~"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_10f

    .line 2100
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2101
    :cond_10f
    const-string v13, "_"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_12c

    .line 2102
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2103
    :cond_12c
    const-string v13, "%C2%A2"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_149

    .line 2104
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2105
    :cond_149
    const-string v13, "%C2%A3"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_166

    .line 2106
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2107
    :cond_166
    const-string v13, "%C2%A5"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_183

    .line 2108
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2109
    :cond_183
    const-string v13, "%C3%97"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_1a0

    .line 2110
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2111
    :cond_1a0
    const-string v13, "%C3%B7"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_1bd

    .line 2112
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .line 2113
    :cond_1bd
    const-string v13, "%E2%82%AC"

    invoke-virtual {v8, v13}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v13

    if-nez v13, :cond_a

    .line 2114
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "#"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto/16 :goto_a

    .end local v0    # "firstLetter":Ljava/lang/String;
    .end local v1    # "i":I
    .end local v3    # "keyBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "n":I
    .end local v8    # "symbol":Ljava/lang/String;
    .end local v10    # "tmp":Ljava/lang/String;
    :cond_1da
    move-object v10, v6

    .line 2118
    goto/16 :goto_a
.end method

.method private static convertVersion(I)I
    .registers 1
    .param p0, "fromVersion"    # I

    .prologue
    .line 606
    return p0
.end method

.method private static createAlbumArtTable(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 624
    const-string v0, "DROP TABLE IF EXISTS album_art"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 625
    const-string v0, "CREATE TABLE IF NOT EXISTS album_art (album_id INTEGER PRIMARY KEY,album_art TEXT);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 627
    return-void
.end method

.method private static createAudioTable(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 630
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v1, "createAudioTable"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    const-string v0, "DROP TABLE IF EXISTS audio_meta"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 636
    const-string v0, "CREATE TABLE IF NOT EXISTS audio_meta (_id INTEGER PRIMARY KEY AUTOINCREMENT,source_id INTEGER NOT NULL,_data TEXT unique on conflict ignore,_display_name TEXT,_size INTEGER,date_added INTEGER,date_modified INTEGER,mime_type TEXT,title TEXT,title_key TEXT,duration INTEGER,composer TEXT,track INTEGER,year INTEGER,bucket_id TEXT,bucket_display_name TEXT,bucket_order INTEGER default 1,artist_id INTEGER,artist_group_id INTEGER,artist TEXT,artist_key TEXT,album_id INTEGER,album_group_id INTEGER,album TEXT,album_key TEXT,album_artist TEXT,genre_name TEXT default \'<unknown>\',year_name TEXT default \'<unknown>\',recently_played INTEGER default 0,most_played INTEGER default 0,recently_added_remove_flag INTEGER default 0,is_favorite INTEGER default 0,is_music INTEGER default 1,sampling_rate INTEGER, bit_depth INTEGER, media_type INTEGER);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 638
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_42

    .line 639
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN title_pinyin TEXT;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 640
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN artist_pinyin TEXT default \'<unknown>\';"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 641
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN album_pinyin TEXT default \'<unknown>\';"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 642
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN genre_name_pinyin TEXT default \'<unknown>\';"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 643
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN composer_pinyin TEXT default \'<unknown>\';"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 644
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN _display_name_pinyin TEXT;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 645
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN artist_search_key TEXT;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 646
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN album_search_key TEXT;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 647
    const-string v0, "ALTER TABLE audio_meta ADD COLUMN title_search_key TEXT;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 650
    :cond_42
    const-string v0, "CREATE INDEX albumkey_index on audio_meta(album_key);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 651
    const-string v0, "CREATE INDEX album_idx on audio_meta(album);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 652
    const-string v0, "CREATE INDEX album_id_idx ON audio_meta(album_id);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 653
    const-string v0, "CREATE INDEX artistkey_index on audio_meta(artist_key);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 654
    const-string v0, "CREATE INDEX artist_idx on audio_meta(artist);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 655
    const-string v0, "CREATE INDEX artist_id_idx ON audio_meta(artist_id);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 656
    const-string v0, "CREATE INDEX path_index ON audio_meta(_data);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 657
    const-string v0, "CREATE INDEX title_idx ON audio_meta(title);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 658
    const-string v0, "CREATE INDEX titlekey_index ON audio_meta(title_key);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 659
    const-string v0, "CREATE INDEX bucket_index on audio_meta(bucket_id);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 660
    const-string v0, "CREATE INDEX bucket_name on audio_meta(bucket_id, bucket_display_name);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 663
    const-string v0, "CREATE TABLE IF NOT EXISTS audio_playlists (_id INTEGER PRIMARY KEY,source_id TEXT,cloud_id TEXT, _data TEXT default \'\',name TEXT NOT NULL,date_added INTEGER,date_modified INTEGER,mini_thumb_data, UNIQUE(_data,name) ON CONFLICT IGNORE);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 680
    const-string v0, "CREATE TABLE IF NOT EXISTS audio_playlists_map (_id INTEGER PRIMARY KEY,audio_id INTEGER NOT NULL,playlist_id INTEGER NOT NULL,play_order INTEGER NOT NULL);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 685
    const-string v0, "CREATE TRIGGER IF NOT EXISTS audio_cleanup DELETE ON audio_meta BEGIN DELETE FROM audio_playlists_map WHERE audio_id = old._id;END"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 689
    const-string v0, "CREATE TRIGGER IF NOT EXISTS audio_playlist_map_cleanup DELETE ON audio_playlists  BEGIN  DELETE FROM audio_playlists_map WHERE playlist_id = old._id;END"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 692
    return-void
.end method

.method private static createAudioView(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 695
    const-string v0, "DROP VIEW IF EXISTS audio"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 700
    const-string v0, "CREATE VIEW IF NOT EXISTS audio AS SELECT * , album_art.album_art AS album_art FROM audio_meta LEFT OUTER JOIN album_art ON audio_meta.album_id=album_art.album_id;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 721
    return-void
.end method

.method private static createAudioWithAlbumArtView(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 754
    const-string v0, "DROP VIEW IF EXISTS audio_with_albumart"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 756
    const-string v0, "CREATE VIEW IF NOT EXISTS audio_with_albumart AS SELECT * , album_art.album_art AS album_art FROM audio_meta LEFT OUTER JOIN album_art ON audio_meta.album_id=album_art.album_id;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 761
    return-void
.end method

.method private static createPlaylistCacheTable(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 824
    const-string v0, "CREATE TABLE IF NOT EXISTS audio_playlists_map_cache (_id INTEGER PRIMARY KEY,audio_id INTEGER NOT NULL,playlist_id INTEGER NOT NULL,play_order INTEGER NOT NULL,_data TEXT);"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 828
    return-void
.end method

.method private static createSearchTable(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 764
    const-string v0, "CREATE VIEW IF NOT EXISTS searchhelpertitle AS SELECT * FROM audio ORDER BY title_key;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 814
    return-void
.end method

.method private doAudioSearch(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteQueryBuilder;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 25
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "qb"    # Landroid/database/sqlite/SQLiteQueryBuilder;
    .param p3, "uri"    # Landroid/net/Uri;
    .param p4, "projectionIn"    # [Ljava/lang/String;
    .param p5, "selection"    # Ljava/lang/String;
    .param p6, "selectionArgs"    # [Ljava/lang/String;
    .param p7, "sort"    # Ljava/lang/String;
    .param p8, "limit"    # Ljava/lang/String;

    .prologue
    .line 1684
    invoke-virtual/range {p3 .. p3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v13

    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_7e

    const-string v8, ""

    .line 1685
    .local v8, "search":Ljava/lang/String;
    :goto_e
    const-string v13, "  "

    const-string v14, " "

    invoke-virtual {v8, v13, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 1687
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_83

    const-string v13, " "

    invoke-virtual {v8, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1688
    .local v9, "searchWords":[Ljava/lang/String;
    :goto_2a
    array-length v13, v9

    new-array v12, v13, [Ljava/lang/String;

    .line 1689
    .local v12, "wildcardWords":[Ljava/lang/String;
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v2

    .line 1690
    .local v2, "col":Ljava/text/Collator;
    const/4 v13, 0x0

    invoke-virtual {v2, v13}, Ljava/text/Collator;->setStrength(I)V

    .line 1691
    array-length v6, v9

    .line 1692
    .local v6, "len":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_37
    if-ge v4, v6, :cond_a1

    .line 1700
    aget-object v13, v9, v4

    invoke-static {v13}, Lcom/samsung/musicplus/provider/SecDatabaseUtils;->keyFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1702
    .local v5, "key":Ljava/lang/String;
    if-eqz v5, :cond_7b

    .line 1703
    const-string v13, "\\"

    const-string v14, "\\\\"

    invoke-virtual {v5, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 1704
    const-string v13, "%"

    const-string v14, "\\%"

    invoke-virtual {v5, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 1705
    const-string v13, "_"

    const-string v14, "\\_"

    invoke-virtual {v5, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 1706
    aget-object v13, v9, v4

    const-string v14, "a"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_77

    aget-object v13, v9, v4

    const-string v14, "an"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_77

    aget-object v13, v9, v4

    const-string v14, "the"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_87

    :cond_77
    const-string v13, "%"

    :goto_79
    aput-object v13, v12, v4

    .line 1692
    :cond_7b
    add-int/lit8 v4, v4, 0x1

    goto :goto_37

    .line 1684
    .end local v2    # "col":Ljava/text/Collator;
    .end local v4    # "i":I
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "len":I
    .end local v8    # "search":Ljava/lang/String;
    .end local v9    # "searchWords":[Ljava/lang/String;
    .end local v12    # "wildcardWords":[Ljava/lang/String;
    :cond_7e
    invoke-virtual/range {p3 .. p3}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v8

    goto :goto_e

    .line 1687
    .restart local v8    # "search":Ljava/lang/String;
    :cond_83
    const/4 v13, 0x0

    new-array v9, v13, [Ljava/lang/String;

    goto :goto_2a

    .line 1706
    .restart local v2    # "col":Ljava/text/Collator;
    .restart local v4    # "i":I
    .restart local v5    # "key":Ljava/lang/String;
    .restart local v6    # "len":I
    .restart local v9    # "searchWords":[Ljava/lang/String;
    .restart local v12    # "wildcardWords":[Ljava/lang/String;
    :cond_87
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "%"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "%"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_79

    .line 1711
    .end local v5    # "key":Ljava/lang/String;
    :cond_a1
    const-string v11, ""

    .line 1712
    .local v11, "where":Ljava/lang/String;
    const/4 v4, 0x0

    :goto_a4
    array-length v13, v9

    if-ge v4, v13, :cond_c2

    .line 1713
    if-nez v4, :cond_ae

    .line 1714
    const-string v11, "match LIKE ? ESCAPE \'\\\'"

    .line 1712
    :goto_ab
    add-int/lit8 v4, v4, 0x1

    goto :goto_a4

    .line 1716
    :cond_ae
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " AND match LIKE ? ESCAPE \'\\\'"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_ab

    .line 1720
    :cond_c2
    const-string v3, ""

    .line 1721
    .local v3, "combinedWhere":Ljava/lang/String;
    if-eqz p5, :cond_c8

    .line 1722
    move-object/from16 v3, p5

    .line 1725
    :cond_c8
    if-eqz v11, :cond_fa

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_fa

    .line 1726
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_e9

    .line 1727
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " AND "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1729
    :cond_e9
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1732
    :cond_fa
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :sori_search_nonempty

    const-string v3, "1"

    :sori_search_nonempty
    sget-object v13, Lcom/samsung/musicplus/provider/MusicProvider;->SEARCH_QUERY_FORMAT:Ljava/lang/String;

    const/4 v14, 0x3

    new-array v14, v14, [Ljava/lang/Object;

    const/4 v15, 0x0

    aput-object v3, v14, v15

    const/4 v15, 0x1

    aput-object v3, v14, v15

    const/4 v15, 0x2

    aput-object v3, v14, v15

    invoke-static {v13, v14}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 1735
    .local v10, "sql":Ljava/lang/String;
    array-length v13, v12

    mul-int/lit8 v13, v13, 0x3

    new-array v7, v13, [Ljava/lang/String;

    .line 1736
    .local v7, "newWildcardWord":[Ljava/lang/String;
    const/4 v4, 0x0

    :goto_112
    array-length v13, v12

    mul-int/lit8 v13, v13, 0x3

    if-ge v4, v13, :cond_121

    .line 1737
    array-length v13, v12

    rem-int v13, v4, v13

    aget-object v13, v12, v13

    aput-object v13, v7, v4

    .line 1736
    add-int/lit8 v4, v4, 0x1

    goto :goto_112

    .line 1740
    :cond_121
    move-object/from16 v0, p1

    invoke-virtual {v0, v10, v7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1741
    .local v1, "c":Landroid/database/Cursor;
    if-eqz v1, :cond_136

    .line 1743
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    move-object/from16 v0, p3

    invoke-interface {v1, v13, v0}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 1746
    :cond_136
    return-object v1
.end method

.method private insertInternal(Landroid/net/Uri;ILandroid/content/ContentValues;)Landroid/net/Uri;
    .registers 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "match"    # I
    .param p3, "initialValues"    # Landroid/content/ContentValues;

    .prologue
    const-wide/16 v6, 0x0

    const/4 v5, 0x0

    .line 1553
    const/4 v0, 0x0

    .line 1554
    .local v0, "newUri":Landroid/net/Uri;
    sparse-switch p2, :sswitch_data_aa

    .line 1582
    new-instance v3, Ljava/lang/UnsupportedOperationException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid URI "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1556
    :sswitch_20
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "audio_meta"

    invoke-virtual {v3, v4, v5, p3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    .line 1557
    .local v1, "rowId":J
    cmp-long v3, v1, v6

    if-lez v3, :cond_32

    .line 1558
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v3, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 1561
    :cond_32
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "source_id"

    invoke-virtual {p3, v4}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {p2, v3, v4, v1, v2}, Lcom/samsung/musicplus/provider/MusicProvider;->makeHashTable(IJJ)V

    .line 1584
    :cond_56
    :goto_56
    return-object v0

    .line 1565
    .end local v1    # "rowId":J
    :sswitch_57
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "audio_playlists"

    invoke-virtual {v3, v4, v5, p3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    .line 1566
    .restart local v1    # "rowId":J
    cmp-long v3, v1, v6

    if-lez v3, :cond_69

    .line 1567
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v3, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 1570
    :cond_69
    const-string v3, "source_id"

    invoke-virtual {p3, v3}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_56

    .line 1571
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "source_id"

    invoke-virtual {p3, v4}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {p2, v3, v4, v1, v2}, Lcom/samsung/musicplus/provider/MusicProvider;->makeHashTable(IJJ)V

    goto :goto_56

    .line 1575
    .end local v1    # "rowId":J
    :sswitch_96
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "album_art"

    invoke-virtual {v3, v4, v5, p3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    .line 1576
    .restart local v1    # "rowId":J
    cmp-long v3, v1, v6

    if-lez v3, :cond_56

    .line 1577
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$AlbumArt;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v3, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    goto :goto_56

    .line 1554
    nop

    :sswitch_data_aa
    .sparse-switch
        0x44c -> :sswitch_20
        0x456 -> :sswitch_57
        0x460 -> :sswitch_96
    .end sparse-switch
.end method

.method public static makeHashTable(IJJ)V
    .registers 8
    .param p0, "match"    # I
    .param p1, "key"    # J
    .param p3, "value"    # J

    .prologue
    .line 1903
    sparse-switch p0, :sswitch_data_38

    .line 1921
    :cond_3
    :goto_3
    return-void

    .line 1908
    :sswitch_4
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sAudioMapSyncTable:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1909
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sAudioMapSyncTable:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 1915
    :sswitch_1e
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sPlaylistsMapSyncTable:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1916
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->sPlaylistsMapSyncTable:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 1903
    :sswitch_data_38
    .sparse-switch
        0x44c -> :sswitch_4
        0x456 -> :sswitch_1e
    .end sparse-switch
.end method

.method private static makePlaylistName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "origin"    # Ljava/lang/String;

    .prologue
    .line 538
    const/4 v8, 0x2

    .line 540
    .local v8, "num":I
    const/4 v6, 0x0

    .line 541
    .local v6, "c":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 543
    .local v7, "count":I
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "count(*)"

    aput-object v4, v2, v3

    const-string v3, "name=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 550
    if-eqz v6, :cond_2b

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 551
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_34

    move-result v7

    .line 555
    :cond_2b
    if-eqz v6, :cond_31

    .line 556
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 557
    const/4 v6, 0x0

    .line 561
    :cond_31
    if-nez v7, :cond_3c

    .line 592
    .end local p1    # "origin":Ljava/lang/String;
    :goto_33
    return-object p1

    .line 555
    .restart local p1    # "origin":Ljava/lang/String;
    :catchall_34
    move-exception v0

    if-eqz v6, :cond_3b

    .line 556
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 557
    const/4 v6, 0x0

    :cond_3b
    throw v0

    .line 565
    :cond_3c
    move-object v10, p1

    .line 567
    .local v10, "suggestedname":Ljava/lang/String;
    :goto_3d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v9, v8, 0x1

    .end local v8    # "num":I
    .local v9, "num":I
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 569
    :try_start_56
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "count(*)"

    aput-object v4, v2, v3

    const-string v3, "name=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v10, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 576
    if-eqz v6, :cond_7e

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 577
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_7d
    .catchall {:try_start_56 .. :try_end_7d} :catchall_89

    move-result v7

    .line 581
    :cond_7e
    if-eqz v6, :cond_84

    .line 582
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 583
    const/4 v6, 0x0

    .line 587
    :cond_84
    if-nez v7, :cond_91

    move v8, v9

    .end local v9    # "num":I
    .restart local v8    # "num":I
    move-object p1, v10

    .line 592
    goto :goto_33

    .line 581
    .end local v8    # "num":I
    .restart local v9    # "num":I
    :catchall_89
    move-exception v0

    if-eqz v6, :cond_90

    .line 582
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 583
    const/4 v6, 0x0

    :cond_90
    throw v0

    :cond_91
    move v8, v9

    .end local v9    # "num":I
    .restart local v8    # "num":I
    goto :goto_3d
.end method

.method private movePlaylistEntry(Landroid/database/sqlite/SQLiteDatabase;JII)I
    .registers 22
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "playlist"    # J
    .param p4, "from"    # I
    .param p5, "to"    # I

    .prologue
    .line 1499
    move/from16 v0, p4

    move/from16 v1, p5

    if-ne v0, v1, :cond_8

    .line 1500
    const/4 v13, 0x0

    .line 1547
    :goto_7
    return v13

    .line 1502
    :cond_8
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1504
    const/4 v13, 0x0

    .line 1505
    .local v13, "numlines":I
    :try_start_c
    const-string v3, "audio_playlists_map"

    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v5, "play_order"

    aput-object v5, v4, v2

    const-string v5, "playlist_id=?"

    const/4 v2, 0x1

    new-array v6, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-wide/from16 v0, p2

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "play_order"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v0, p4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, ",1"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 1510
    .local v11, "c":Landroid/database/Cursor;
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1511
    const/4 v2, 0x0

    invoke-interface {v11, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 1512
    .local v12, "from_play_order":I
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 1513
    const-string v3, "audio_playlists_map"

    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v5, "play_order"

    aput-object v5, v4, v2

    const-string v5, "playlist_id=?"

    const/4 v2, 0x1

    new-array v6, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-wide/from16 v0, p2

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "play_order"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, ",1"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 1518
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1519
    const/4 v2, 0x0

    invoke-interface {v11, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 1520
    .local v14, "to_play_order":I
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 1521
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UPDATE audio_playlists_map SET play_order=-1 WHERE play_order="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " AND playlist_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v0, p2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1528
    move/from16 v0, p4

    move/from16 v1, p5

    if-ge v0, v1, :cond_154

    .line 1529
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UPDATE audio_playlists_map SET play_order=play_order-1 WHERE play_order<="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " AND play_order>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " AND playlist_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v0, p2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1532
    sub-int v2, p5, p4

    add-int/lit8 v13, v2, 0x1

    .line 1539
    :goto_10a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UPDATE audio_playlists_map SET play_order="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " WHERE play_order=-1 AND playlist_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v0, p2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1541
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 1542
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-static/range {p2 .. p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v15

    .line 1544
    .local v15, "uri":Landroid/net/Uri;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v15, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_14f
    .catchall {:try_start_c .. :try_end_14f} :catchall_187

    .line 1547
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    goto/16 :goto_7

    .line 1534
    .end local v15    # "uri":Landroid/net/Uri;
    :cond_154
    :try_start_154
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UPDATE audio_playlists_map SET play_order=play_order+1 WHERE play_order>="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " AND play_order<"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " AND playlist_id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-wide/from16 v0, p2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_182
    .catchall {:try_start_154 .. :try_end_182} :catchall_187

    .line 1537
    sub-int v2, p4, p5

    add-int/lit8 v13, v2, 0x1

    goto :goto_10a

    .line 1547
    .end local v11    # "c":Landroid/database/Cursor;
    .end local v12    # "from_play_order":I
    .end local v14    # "to_play_order":I
    :catchall_187
    move-exception v2

    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v2
.end method

.method private notifyMultipleChanges(Landroid/net/Uri;I)V
    .registers 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "match"    # I

    .prologue
    .line 1416
    const-string v1, "notifyChange"

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1417
    .local v0, "notifyChange":Ljava/lang/String;
    const-string v1, "disable"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 1418
    const/16 v1, 0x3e8

    if-lt p2, v1, :cond_13

    .line 1435
    :cond_12
    :goto_12
    return-void

    .line 1432
    :cond_13
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    goto :goto_12
.end method

.method private playlistBulkInsert(Landroid/database/sqlite/SQLiteDatabase;Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 21
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "values"    # [Landroid/content/ContentValues;

    .prologue
    .line 1291
    const-string v12, "INSERT INTO audio_playlists_map (audio_id, playlist_id, play_order) VALUES (?,?,?)"

    .line 1292
    .local v12, "sql":Ljava/lang/String;
    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v13

    .line 1293
    .local v13, "stmt":Landroid/database/sqlite/SQLiteStatement;
    invoke-virtual/range {p2 .. p2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v14

    const/4 v15, 0x2

    invoke-interface {v14, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 1295
    .local v9, "playlistId":J
    const/4 v7, 0x0

    .line 1296
    .local v7, "ordinal":Landroid/database/Cursor;
    const/4 v8, -0x1

    .line 1299
    .local v8, "playOrderBase":I
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "SELECT ifnull(max(play_order), 0)  FROM audio_playlists_map WHERE playlist_id = "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v14, v15}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 1302
    if-eqz v7, :cond_41

    .line 1303
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1304
    const/4 v14, 0x0

    invoke-interface {v7, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 1305
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 1306
    const/4 v7, 0x0

    .line 1310
    :cond_41
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1311
    const/4 v5, 0x0

    .line 1313
    .local v5, "numInserted":I
    :try_start_45
    move-object/from16 v0, p3

    array-length v4, v0

    .line 1314
    .local v4, "len":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_49
    if-ge v3, v4, :cond_89

    .line 1315
    aget-object v14, p3, v3

    const-string v15, "audio_id"

    invoke-virtual {v14, v15}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    .line 1317
    .local v1, "audioid":J
    const/4 v14, 0x1

    invoke-virtual {v13, v14, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 1318
    const/4 v14, 0x2

    invoke-virtual {v13, v14, v9, v10}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 1321
    aget-object v14, p3, v3

    const-string v15, "play_order"

    invoke-virtual {v14, v15}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 1322
    .local v6, "order":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 1324
    .local v11, "playorder":I
    if-nez v6, :cond_7e

    .line 1326
    add-int/lit8 v11, v8, 0x1

    .line 1327
    add-int/lit8 v8, v8, 0x1

    .line 1333
    .end local v6    # "order":Ljava/lang/Object;
    :cond_70
    :goto_70
    const/4 v14, 0x3

    int-to-long v15, v11

    invoke-virtual/range {v13 .. v16}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 1335
    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteStatement;->execute()V

    .line 1336
    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 1314
    add-int/lit8 v3, v3, 0x1

    goto :goto_49

    .line 1329
    .restart local v6    # "order":Ljava/lang/Object;
    :cond_7e
    instance-of v14, v6, Ljava/lang/Number;

    if-eqz v14, :cond_70

    .line 1330
    check-cast v6, Ljava/lang/Number;

    .end local v6    # "order":Ljava/lang/Object;
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v11

    goto :goto_70

    .line 1338
    .end local v1    # "audioid":J
    .end local v11    # "playorder":I
    :cond_89
    move v5, v4

    .line 1339
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_8d
    .catchall {:try_start_45 .. :try_end_8d} :catchall_a2

    .line 1341
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1342
    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 1344
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    const/4 v15, 0x0

    move-object/from16 v0, p2

    invoke-virtual {v14, v0, v15}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1346
    return v5

    .line 1341
    .end local v3    # "i":I
    .end local v4    # "len":I
    :catchall_a2
    move-exception v14

    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1342
    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteStatement;->close()V

    throw v14
.end method

.method private static recreateAudioView(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 725
    const-string v0, "DROP VIEW IF EXISTS artist_info"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 726
    const-string v0, "DROP VIEW IF EXISTS album_info"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 727
    const-string v0, "DROP VIEW IF EXISTS music_folders_view;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 731
    const-string v0, "CREATE VIEW IF NOT EXISTS artist_info AS SELECT artist_id AS _id, artist, artist_key, album_id, COUNT(DISTINCT album) AS number_of_albums, COUNT(*) AS number_of_tracks FROM audio_meta GROUP BY artist_key;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 737
    const-string v0, "CREATE VIEW IF NOT EXISTS album_info AS SELECT audio_meta.album_id AS _id, album, album_key, artist, artist_id, artist_key, count(*) AS numsongs,album_art.album_art AS album_art FROM audio_meta LEFT OUTER JOIN album_art ON audio_meta.album_id=album_art.album_id GROUP BY album_key;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 747
    const-string v0, "CREATE VIEW IF NOT EXISTS music_folders_view AS SELECT _id, bucket_id, bucket_display_name, album_id, _data, count(_id) AS count FROM (SELECT _id, bucket_id, bucket_display_name, album_id, _data FROM audio_meta ORDER BY title_key DESC) GROUP BY bucket_id;"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 751
    return-void
.end method

.method private restoreFavoriteConfiguration()V
    .registers 10

    .prologue
    .line 1793
    sget-object v5, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v6, "restoreFavoriteConfiguration started"

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1794
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mBackupFavoriteList:Ljava/util/List;

    if-nez v5, :cond_c

    .line 1824
    :goto_b
    return-void

    .line 1797
    :cond_c
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mBackupFavoriteList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    .line 1798
    .local v0, "count":I
    if-nez v0, :cond_1c

    .line 1799
    sget-object v5, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v6, "restoreFavoriteConfiguration no restore list"

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    .line 1802
    :cond_1c
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/musicplus/provider/VolumeStateCompat;->isMountedSDCard(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_91

    .line 1803
    sget-object v5, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v6, "restoreFavoriteConfiguration"

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1804
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1805
    .local v3, "where":Ljava/lang/StringBuilder;
    new-array v4, v0, [Ljava/lang/String;

    .line 1806
    .local v4, "whereArgs":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_35
    if-ge v1, v0, :cond_50

    .line 1807
    if-eqz v1, :cond_3e

    .line 1808
    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1810
    :cond_3e
    const-string v5, "?"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1811
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mBackupFavoriteList:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v4, v1

    .line 1806
    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    .line 1814
    :cond_50
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 1815
    .local v2, "value":Landroid/content/ContentValues;
    const-string v5, "is_favorite"

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1816
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v6, "audio_meta"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_data IN ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v2, v7, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1819
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mBackupFavoriteList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 1823
    .end local v1    # "i":I
    .end local v2    # "value":Landroid/content/ContentValues;
    .end local v3    # "where":Ljava/lang/StringBuilder;
    .end local v4    # "whereArgs":[Ljava/lang/String;
    :goto_88
    sget-object v5, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v6, "restoreFavoriteConfiguration finished"

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_b

    .line 1821
    :cond_91
    sget-object v5, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v6, "restoreFavoriteConfiguration extSdCard isn\'t mounted"

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_88
.end method

.method private restorePlaylistTableConfiguration()V
    .registers 7

    .prologue
    .line 1757
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "restorePlaylistTableConfiguration started"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1759
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/musicplus/provider/VolumeStateCompat;->isMountedSDCard(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_6b

    .line 1760
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "restorePlaylistTableConfiguration"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1761
    const/4 v2, 0x0

    .line 1763
    .local v2, "ss1":Landroid/database/sqlite/SQLiteStatement;
    :try_start_19
    const-string v1, "INSERT INTO audio_playlists_map ( audio_id, playlist_id, play_order ) SELECT audio_meta._id, audio_playlists_map_cache.playlist_id,  audio_playlists_map_cache.play_order FROM audio_playlists_map_cache, audio_meta WHERE  audio_meta._data = audio_playlists_map_cache._data ;"

    .line 1771
    .local v1, "sqlstatement2":Ljava/lang/String;
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v2

    .line 1773
    if-eqz v2, :cond_34

    .line 1774
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    .line 1775
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "delete from audio_playlists_map_cache"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1776
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "DELETE FROM audio_playlists_map_cache"

    invoke-virtual {v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_34
    .catch Landroid/database/SQLException; {:try_start_19 .. :try_end_34} :catch_41
    .catchall {:try_start_19 .. :try_end_34} :catchall_64

    .line 1783
    :cond_34
    if-eqz v2, :cond_39

    .line 1784
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 1789
    .end local v1    # "sqlstatement2":Ljava/lang/String;
    .end local v2    # "ss1":Landroid/database/sqlite/SQLiteStatement;
    :cond_39
    :goto_39
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "restorePlaylistTableConfiguration finished"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1790
    return-void

    .line 1779
    .restart local v2    # "ss1":Landroid/database/sqlite/SQLiteStatement;
    :catch_41
    move-exception v0

    .line 1780
    .local v0, "e":Landroid/database/SQLException;
    :try_start_42
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " restorePlaylistTableConfiguration(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_42 .. :try_end_5e} :catchall_64

    .line 1783
    if-eqz v2, :cond_39

    .line 1784
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V

    goto :goto_39

    .line 1783
    .end local v0    # "e":Landroid/database/SQLException;
    :catchall_64
    move-exception v3

    if-eqz v2, :cond_6a

    .line 1784
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_6a
    throw v3

    .line 1787
    .end local v2    # "ss1":Landroid/database/sqlite/SQLiteStatement;
    :cond_6b
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "restorePlaylistTableConfiguration extSdCard isn\'t mounted"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_39
.end method

.method private saveFavoriteConfiguration()V
    .registers 12

    .prologue
    .line 1829
    const/4 v8, 0x0

    .line 1830
    .local v8, "c":Landroid/database/Cursor;
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v1, "saveFavoriteConfiguration started"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1832
    :try_start_8
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "audio_meta"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_data"

    aput-object v4, v2, v3

    const-string v3, "is_favorite = 1"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 1835
    const/4 v9, 0x0

    .line 1836
    .local v9, "count":I
    if-eqz v8, :cond_25

    .line 1837
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v9

    .line 1839
    :cond_25
    if-eqz v9, :cond_59

    .line 1840
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_28
    if-ge v10, v9, :cond_3a

    .line 1841
    invoke-interface {v8, v10}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 1842
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mBackupFavoriteList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v8, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1840
    add-int/lit8 v10, v10, 0x1

    goto :goto_28

    .line 1844
    :cond_3a
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saveFavoriteConfiguration for saving count : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catchall {:try_start_8 .. :try_end_52} :catchall_61

    .line 1849
    .end local v10    # "i":I
    :goto_52
    if-eqz v8, :cond_58

    .line 1850
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 1851
    const/4 v8, 0x0

    .line 1855
    :cond_58
    return-void

    .line 1846
    :cond_59
    :try_start_59
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v1, "saveFavoriteConfiguration we have no favorite list for saving"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_61

    goto :goto_52

    .line 1849
    .end local v9    # "count":I
    :catchall_61
    move-exception v0

    if-eqz v8, :cond_68

    .line 1850
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 1851
    const/4 v8, 0x0

    :cond_68
    throw v0
.end method

.method private savePlaylistTableConfiguration()V
    .registers 7

    .prologue
    .line 1863
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "savePlaylistTableConfiguration started"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1864
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "savePlaylistTableConfiguration(for SD card)"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1866
    const/4 v2, 0x0

    .line 1868
    .local v2, "ss1":Landroid/database/sqlite/SQLiteStatement;
    :try_start_f
    const-string v1, "INSERT INTO audio_playlists_map_cache ( _id, audio_id, playlist_id, play_order, _data ) SELECT audio_playlists_map._id, audio_playlists_map.audio_id, audio_playlists_map.playlist_id, audio_playlists_map.play_order, audio_meta._data FROM audio_playlists_map, audio_meta WHERE audio_meta._id = audio_playlists_map.audio_id AND audio_meta._data LIKE \'/storage/extSdCard/%\';"

    .line 1878
    .local v1, "sqlstatement1":Ljava/lang/String;
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v2

    .line 1880
    if-eqz v2, :cond_1c

    .line 1881
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J
    :try_end_1c
    .catch Landroid/database/SQLException; {:try_start_f .. :try_end_1c} :catch_29
    .catchall {:try_start_f .. :try_end_1c} :catchall_4c

    .line 1887
    :cond_1c
    if-eqz v2, :cond_21

    .line 1888
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V

    .line 1890
    .end local v1    # "sqlstatement1":Ljava/lang/String;
    :cond_21
    :goto_21
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "savePlaylistTableConfiguration finished"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1892
    return-void

    .line 1884
    :catch_29
    move-exception v0

    .line 1885
    .local v0, "e":Landroid/database/SQLException;
    :try_start_2a
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " savePlaylistTableConfiguration(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_46
    .catchall {:try_start_2a .. :try_end_46} :catchall_4c

    .line 1887
    if-eqz v2, :cond_21

    .line 1888
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V

    goto :goto_21

    .line 1887
    .end local v0    # "e":Landroid/database/SQLException;
    :catchall_4c
    move-exception v3

    if-eqz v2, :cond_52

    .line 1888
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_52
    throw v3
.end method

.method private static subConvertOrgin2PinyinForSort(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "values"    # Landroid/content/ContentValues;
    .param p1, "orginKey"    # Ljava/lang/String;
    .param p2, "pinyinKey"    # Ljava/lang/String;

    .prologue
    .line 2034
    const/4 v1, 0x0

    .line 2035
    .local v1, "pinyin":Ljava/lang/String;
    invoke-virtual {p0, p1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2037
    .local v0, "orgin":Ljava/lang/String;
    if-eqz v0, :cond_19

    .line 2038
    const-string v2, "<unknown>"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 2039
    const-string v1, "\u0001"

    .line 2043
    :goto_11
    if-eqz v1, :cond_19

    .line 2044
    invoke-virtual {p0, p2}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 2045
    invoke-virtual {p0, p2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2049
    :cond_19
    return-object v1

    .line 2041
    :cond_1a
    invoke-static {v0}, Lcom/samsung/musicplus/provider/MusicProvider;->computeChineseSortKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_11
.end method

.method private static syncFavoriteList(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 504
    const/4 v8, 0x0

    .line 507
    .local v8, "favorite":Landroid/database/Cursor;
    :try_start_1
    const-string v1, "audio_meta"

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "source_id"

    aput-object v3, v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 511
    new-instance v10, Lcom/samsung/musicplus/provider/MediaInserter;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/16 v1, 0x1f4

    invoke-direct {v10, v0, v1}, Lcom/samsung/musicplus/provider/MediaInserter;-><init>(Landroid/content/ContentResolver;I)V

    .line 513
    .local v10, "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_21
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-ge v9, v0, :cond_56

    .line 514
    invoke-interface {v8, v9}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 515
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    .line 516
    .local v11, "value":Landroid/content/ContentValues;
    const-string v0, "audio_id"

    const/4 v1, 0x0

    invoke-interface {v8, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 517
    const-string v0, "play_order"

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 519
    const-string v0, "external"

    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Landroid/provider/MediaStore$Audio$Playlists$Members;->getContentUri(Ljava/lang/String;J)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v10, v0, v11}, Lcom/samsung/musicplus/provider/MediaInserter;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 513
    add-int/lit8 v9, v9, 0x1

    goto :goto_21

    .line 524
    .end local v11    # "value":Landroid/content/ContentValues;
    :cond_56
    invoke-virtual {v10}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V
    :try_end_59
    .catchall {:try_start_1 .. :try_end_59} :catchall_60

    .line 528
    if-eqz v8, :cond_5f

    .line 529
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 530
    const/4 v8, 0x0

    .line 534
    :cond_5f
    return-void

    .line 528
    .end local v9    # "i":I
    .end local v10    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    :catchall_60
    move-exception v0

    if-eqz v8, :cond_67

    .line 529
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 530
    const/4 v8, 0x0

    :cond_67
    throw v0
.end method

.method private static syncPlaylists(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 19
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 436
    const/4 v14, 0x0

    .line 439
    .local v14, "playlists":Landroid/database/Cursor;
    :try_start_1
    const-string v3, "audio_playlists"

    const/4 v2, 0x2

    new-array v4, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v5, "_id"

    aput-object v5, v4, v2

    const/4 v2, 0x1

    const-string v5, "name"

    aput-object v5, v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v14

    .line 442
    invoke-interface {v14}, Landroid/database/Cursor;->getCount()I

    move-result v10

    .line 443
    .local v10, "count":I
    if-eqz v10, :cond_6c

    .line 444
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_22
    if-ge v11, v10, :cond_6c

    .line 446
    invoke-interface {v14, v11}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 447
    new-instance v16, Landroid/content/ContentValues;

    invoke-direct/range {v16 .. v16}, Landroid/content/ContentValues;-><init>()V

    .line 448
    .local v16, "value":Landroid/content/ContentValues;
    const-string v2, "name"

    const-string v3, "name"

    invoke-interface {v14, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v14, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-static {v0, v3}, Lcom/samsung/musicplus/provider/MusicProvider;->makePlaylistName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v16

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    move-object/from16 v0, v16

    invoke-static {v2, v3, v0}, Lcom/sori/shim/S;->ContentResolver_insert(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v15

    .line 454
    .local v15, "uri":Landroid/net/Uri;
    invoke-virtual {v15}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    .line 457
    .local v12, "newId":J
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v0, v1, v14, v12, v13}, Lcom/samsung/musicplus/provider/MusicProvider;->syncPlaylistsMap(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;J)V
    :try_end_69
    .catchall {:try_start_1 .. :try_end_69} :catchall_73

    .line 444
    add-int/lit8 v11, v11, 0x1

    goto :goto_22

    .line 461
    .end local v11    # "i":I
    .end local v12    # "newId":J
    .end local v15    # "uri":Landroid/net/Uri;
    .end local v16    # "value":Landroid/content/ContentValues;
    :cond_6c
    if-eqz v14, :cond_72

    .line 462
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 463
    const/4 v14, 0x0

    .line 467
    :cond_72
    return-void

    .line 461
    .end local v10    # "count":I
    :catchall_73
    move-exception v2

    if-eqz v14, :cond_7a

    .line 462
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 463
    const/4 v14, 0x0

    :cond_7a
    throw v2
.end method

.method private static syncPlaylistsMap(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;Landroid/database/Cursor;J)V
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "playlists"    # Landroid/database/Cursor;
    .param p3, "newId"    # J

    .prologue
    .line 471
    const/4 v2, 0x0

    .line 474
    .local v2, "playlistsMap":Landroid/database/Cursor;
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SELECT source_id, play_order from audio_playlists_map, audio where (audio._id = audio_playlists_map.audio_id) AND playlist_id = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {p2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {p1, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 479
    new-instance v1, Lcom/samsung/musicplus/provider/MediaInserter;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/16 v5, 0x1f4

    invoke-direct {v1, v4, v5}, Lcom/samsung/musicplus/provider/MediaInserter;-><init>(Landroid/content/ContentResolver;I)V

    .line 481
    .local v1, "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_2a
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-ge v0, v4, :cond_60

    .line 482
    invoke-interface {v2, v0}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 483
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 484
    .local v3, "values":Landroid/content/ContentValues;
    const-string v4, "audio_id"

    const/4 v5, 0x0

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 485
    const-string v4, "play_order"

    const/4 v5, 0x1

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 487
    const-string v4, "external"

    invoke-static {v4, p3, p4}, Landroid/provider/MediaStore$Audio$Playlists$Members;->getContentUri(Ljava/lang/String;J)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Lcom/samsung/musicplus/provider/MediaInserter;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 481
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 492
    .end local v3    # "values":Landroid/content/ContentValues;
    :cond_60
    invoke-virtual {v1}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V
    :try_end_63
    .catchall {:try_start_1 .. :try_end_63} :catchall_6a

    .line 496
    if-eqz v2, :cond_69

    .line 497
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 498
    const/4 v2, 0x0

    .line 501
    :cond_69
    return-void

    .line 496
    .end local v0    # "j":I
    .end local v1    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    :catchall_6a
    move-exception v4

    if-eqz v2, :cond_71

    .line 497
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 498
    const/4 v2, 0x0

    :cond_71
    throw v4
.end method

.method private syncSourceProvider(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;II)V
    .registers 23
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "match"    # I
    .param p6, "syncType"    # I

    .prologue
    .line 1596
    const/4 v14, 0x0

    .line 1597
    .local v14, "srcWhereCol":Ljava/lang/String;
    const/4 v12, 0x0

    .line 1598
    .local v12, "srcUri":Landroid/net/Uri;
    new-instance v1, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v1}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 1599
    .local v1, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const/4 v3, 0x0

    .line 1602
    .local v3, "projection":[Ljava/lang/String;
    sparse-switch p5, :sswitch_data_102

    .line 1625
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid URI "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1605
    :sswitch_26
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    .end local v3    # "projection":[Ljava/lang/String;
    const/4 v2, 0x0

    const-string v4, "source_id"

    aput-object v4, v3, v2

    .line 1608
    .restart local v3    # "projection":[Ljava/lang/String;
    const-string v14, "_id"

    .line 1609
    sget-object v12, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1610
    const-string v2, "audio_meta"

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1630
    :goto_37
    const/4 v9, 0x0

    .line 1631
    .local v9, "c":Landroid/database/Cursor;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 1633
    .local v13, "srcWhere":Ljava/lang/StringBuilder;
    :try_start_3d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_d3

    move-result-object v9

    .line 1635
    if-nez v9, :cond_88

    .line 1659
    if-eqz v9, :cond_54

    .line 1660
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 1661
    const/4 v9, 0x0

    .line 1678
    :cond_54
    :goto_54
    :pswitch_54
    return-void

    .line 1614
    .end local v9    # "c":Landroid/database/Cursor;
    .end local v13    # "srcWhere":Ljava/lang/StringBuilder;
    :sswitch_55
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    .end local v3    # "projection":[Ljava/lang/String;
    const/4 v2, 0x0

    const-string v4, "source_id"

    aput-object v4, v3, v2

    .line 1617
    .restart local v3    # "projection":[Ljava/lang/String;
    const-string v14, "_id"

    .line 1618
    sget-object v12, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1620
    const-string v15, "_data like \'%m3u\' or _data like \'%pla\' or _data like \'%wpl\'"

    .line 1621
    .local v15, "syncPlaylistFormat":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " AND ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1622
    const-string v2, "audio_playlists"

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    goto :goto_37

    .line 1639
    .end local v15    # "syncPlaylistFormat":Ljava/lang/String;
    .restart local v9    # "c":Landroid/database/Cursor;
    .restart local v13    # "srcWhere":Ljava/lang/StringBuilder;
    :cond_88
    :try_start_88
    invoke-interface {v9}, Landroid/database/Cursor;->getCount()I

    move-result v10

    .line 1640
    .local v10, "count":I
    if-nez v10, :cond_9b

    .line 1641
    if-eqz v9, :cond_94

    .line 1642
    invoke-interface {v9}, Landroid/database/Cursor;->close()V
    :try_end_93
    .catchall {:try_start_88 .. :try_end_93} :catchall_d3

    .line 1643
    const/4 v9, 0x0

    .line 1659
    :cond_94
    if-eqz v9, :cond_54

    .line 1660
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 1661
    const/4 v9, 0x0

    goto :goto_54

    .line 1648
    :cond_9b
    :try_start_9b
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1649
    const-string v2, " IN ("

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1650
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_a4
    if-ge v11, v10, :cond_bd

    .line 1651
    invoke-interface {v9, v11}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 1652
    const/4 v2, 0x0

    invoke-interface {v9, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1653
    add-int/lit8 v2, v10, -0x1

    if-ge v11, v2, :cond_ba

    .line 1654
    const-string v2, ","

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1650
    :cond_ba
    add-int/lit8 v11, v11, 0x1

    goto :goto_a4

    .line 1657
    :cond_bd
    const-string v2, ")"

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_c2
    .catchall {:try_start_9b .. :try_end_c2} :catchall_d3

    .line 1659
    if-eqz v9, :cond_c8

    .line 1660
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 1661
    const/4 v9, 0x0

    .line 1666
    :cond_c8
    packed-switch p6, :pswitch_data_114

    .line 1676
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    const-string v4, "Invalid SYNC_TYPE"

    invoke-direct {v2, v4}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1659
    .end local v10    # "count":I
    .end local v11    # "i":I
    :catchall_d3
    move-exception v2

    if-eqz v9, :cond_da

    .line 1660
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 1661
    const/4 v9, 0x0

    :cond_da
    throw v2

    .line 1670
    .restart local v10    # "count":I
    .restart local v11    # "i":I
    :pswitch_db
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v12, v4, v5}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto/16 :goto_54

    .line 1673
    :pswitch_ed
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object/from16 v0, p2

    invoke-static {v2, v12, v0, v4, v5}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto/16 :goto_54

    .line 1602
    nop

    :sswitch_data_102
    .sparse-switch
        0x44c -> :sswitch_26
        0x44d -> :sswitch_26
        0x456 -> :sswitch_55
        0x457 -> :sswitch_55
    .end sparse-switch

    .line 1666
    :pswitch_data_114
    .packed-switch 0x65
        :pswitch_54
        :pswitch_db
        :pswitch_ed
    .end packed-switch
.end method

.method private static updateAdditionalDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 10
    .param p0, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p1, "fromVersion"    # I
    .param p2, "toVersion"    # I

    .prologue
    const/4 v6, 0x1

    .line 840
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "updateAdditionalDatabase fromVersion[%d],  toVersion[%d])"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 845
    if-le p1, p2, :cond_4e

    .line 846
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal update request: can\'t downgrade from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Did you forget to wipe data?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 848
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 851
    :cond_4e
    if-ge p1, v6, :cond_56

    .line 852
    invoke-static {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->createAudioView(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 854
    invoke-static {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->createSearchTable(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 856
    :cond_56
    return-void
.end method

.method private static updateDatabase(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "fromVersion"    # I
    .param p3, "toVersion"    # I

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    .line 402
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "updateDatabase fromVersion[%d],  toVersion[%d])"

    new-array v3, v7, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    if-le p2, p3, :cond_4e

    .line 406
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal update request: can\'t downgrade from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Did you forget to wipe data?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 412
    :cond_4e
    invoke-static {p2}, Lcom/samsung/musicplus/provider/MusicProvider;->convertVersion(I)I

    move-result p2

    .line 414
    if-ge p2, v6, :cond_63

    .line 416
    invoke-static {p1}, Lcom/samsung/musicplus/provider/MusicProvider;->createAlbumArtTable(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 417
    invoke-static {p1}, Lcom/samsung/musicplus/provider/MusicProvider;->createAudioTable(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 418
    invoke-static {p1}, Lcom/samsung/musicplus/provider/MusicProvider;->recreateAudioView(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 419
    invoke-static {p1}, Lcom/samsung/musicplus/provider/MusicProvider;->createAudioWithAlbumArtView(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 420
    invoke-static {p1}, Lcom/samsung/musicplus/provider/MusicProvider;->createPlaylistCacheTable(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 423
    :cond_63
    if-ge p2, v7, :cond_6b

    .line 429
    invoke-static {p0, p1}, Lcom/samsung/musicplus/provider/MusicProvider;->syncPlaylists(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 430
    invoke-static {p0, p1}, Lcom/samsung/musicplus/provider/MusicProvider;->syncFavoriteList(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 433
    :cond_6b
    return-void
.end method

.method private updateInternal(ILandroid/content/ContentValues;)I
    .registers 8
    .param p1, "match"    # I
    .param p2, "initialValues"    # Landroid/content/ContentValues;

    .prologue
    .line 1968
    const/4 v0, 0x0

    .line 1969
    .local v0, "count":I
    packed-switch p1, :pswitch_data_28

    .line 1977
    :goto_4
    return v0

    .line 1971
    :pswitch_5
    iget-object v1, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "audio_meta"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_id"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, p2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 1973
    goto :goto_4

    .line 1969
    :pswitch_data_28
    .packed-switch 0x44c
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # [Landroid/content/ContentValues;

    .prologue
    .line 1240
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bulkInsert uri : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1242
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v3, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    .line 1243
    .local v1, "match":I
    const/4 v0, 0x0

    .line 1244
    .local v0, "count":I
    sparse-switch v1, :sswitch_data_8a

    .line 1263
    invoke-direct {p0, p1, p2, v1}, Lcom/samsung/musicplus/provider/MusicProvider;->bulkInsertInternal(Landroid/net/Uri;[Landroid/content/ContentValues;I)I

    move-result v2

    .line 1264
    .local v2, "numInserted":I
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bulkInsert : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " items are inserted"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1265
    .end local v2    # "numInserted":I
    :goto_48
    return v2

    .line 1247
    :sswitch_49
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {p0, v3, p1, p2}, Lcom/samsung/musicplus/provider/MusicProvider;->playlistBulkInsert(Landroid/database/sqlite/SQLiteDatabase;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result v2

    goto :goto_48

    .line 1250
    :sswitch_50
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->savePlaylistTableConfiguration()V

    .line 1252
    const/4 v2, 0x1

    goto :goto_48

    .line 1256
    :sswitch_55
    const/16 v3, 0x44c

    invoke-direct {p0, v3, p2}, Lcom/samsung/musicplus/provider/MusicProvider;->bulkUpdate(I[Landroid/content/ContentValues;)I

    move-result v0

    .line 1257
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1259
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bulkInsert : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " items are updated"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v2, v0

    .line 1260
    goto :goto_48

    .line 1244
    nop

    :sswitch_data_8a
    .sparse-switch
        0x457 -> :sswitch_49
        0x458 -> :sswitch_49
        0x463 -> :sswitch_50
        0x473 -> :sswitch_55
    .end sparse-switch
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 13
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    const/16 v6, 0x66

    const/4 v8, 0x2

    .line 1352
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "delete uri : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " selection : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1354
    const/4 v7, 0x0

    .line 1355
    .local v7, "count":I
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v5

    .line 1356
    .local v5, "match":I
    sparse-switch v5, :sswitch_data_f2

    .line 1405
    :goto_34
    invoke-direct {p0, p1, v5}, Lcom/samsung/musicplus/provider/MusicProvider;->notifyMultipleChanges(Landroid/net/Uri;I)V

    .line 1406
    return v7

    .line 1368
    :sswitch_38
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "audio_meta"

    invoke-virtual {v0, v1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v7

    .line 1369
    goto :goto_34

    :sswitch_41
    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    .line 1371
    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/provider/MusicProvider;->syncSourceProvider(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;II)V

    .line 1372
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "audio_playlists"

    invoke-virtual {v0, v1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v7

    .line 1373
    goto :goto_34

    .line 1376
    :sswitch_51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1377
    .local v3, "where":Ljava/lang/String;
    if-eqz p2, :cond_8d

    .line 1378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AND ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_8d
    move-object v0, p0

    move-object v1, p1

    move-object v4, p3

    .line 1380
    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/provider/MusicProvider;->syncSourceProvider(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;II)V

    .line 1381
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "audio_playlists"

    invoke-virtual {v0, v1, v3, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v7

    .line 1382
    goto :goto_34

    .line 1385
    .end local v3    # "where":Ljava/lang/String;
    :sswitch_9c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "playlist_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1386
    .restart local v3    # "where":Ljava/lang/String;
    if-eqz p2, :cond_d8

    .line 1387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AND ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1389
    :cond_d8
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "audio_playlists_map"

    invoke-virtual {v0, v1, v3, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v7

    .line 1391
    goto/16 :goto_34

    .line 1393
    .end local v3    # "where":Ljava/lang/String;
    :sswitch_e2
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "album_art"

    invoke-virtual {v0, v1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v7

    .line 1394
    goto/16 :goto_34

    .line 1397
    :sswitch_ec
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->restorePlaylistTableConfiguration()V

    goto/16 :goto_34

    .line 1356
    nop

    :sswitch_data_f2
    .sparse-switch
        0x44c -> :sswitch_38
        0x456 -> :sswitch_41
        0x457 -> :sswitch_51
        0x458 -> :sswitch_9c
        0x45a -> :sswitch_9c
        0x460 -> :sswitch_e2
        0x463 -> :sswitch_ec
    .end sparse-switch
.end method

.method public getDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .registers 2

    .prologue
    .line 2024
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object v0
.end method

.method public getProvider()Landroid/content/ContentProvider;
    .registers 1

    .prologue
    .line 2029
    return-object p0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 3
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 1221
    const-string v0, "vnd.android.cursor.dir/audio"

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 1227
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "insert uri : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1228
    const/4 v1, 0x0

    .line 1229
    .local v1, "newUri":Landroid/net/Uri;
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v3, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    .line 1230
    .local v0, "match":I
    invoke-direct {p0, p1, v0, p2}, Lcom/samsung/musicplus/provider/MusicProvider;->insertInternal(Landroid/net/Uri;ILandroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 1231
    const-string v3, "notifyChange"

    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1232
    .local v2, "notifyChange":Ljava/lang/String;
    if-nez v1, :cond_37

    const-string v3, "disable"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_43

    .line 1233
    :cond_37
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, p1, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1235
    :cond_43
    return-object v1
.end method

.method public matchUri(Landroid/net/Uri;)I
    .registers 3
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 1982
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    return v0
.end method

.method public onCreate()Z
    .registers 7

    .prologue
    .line 863
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v4, "onCreate"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    const-string v3, "content://media/external/audio/media"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 880
    .local v2, "notifyUri":Landroid/net/Uri;
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mSrcProviderObserver:Landroid/database/ContentObserver;

    invoke-virtual {v3, v2, v4, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 883
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 884
    .local v0, "iLocaleChangeFilter":Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 885
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mLocaleChangeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 887
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 888
    .local v1, "iShutdownFilter":Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 889
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mShutdownReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 891
    const/4 v3, 0x1

    return v3
.end method

.method public onCreateDatabase(Landroid/database/sqlite/SQLiteDatabase;I)V
    .registers 5
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "databaseVersion"    # I

    .prologue
    .line 2003
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1, p2}, Lcom/samsung/musicplus/provider/MusicProvider;->updateDatabase(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 2004
    sget-object v0, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    const-string v1, "onCreateDatabase()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2014
    return-void
.end method

.method public onDatabaseCreated(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2
    .param p1, "database"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 1987
    iput-object p1, p0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    .line 1988
    return-void
.end method

.method public onPostCreateDatabase(Landroid/database/sqlite/SQLiteDatabase;I)V
    .registers 4
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "databaseVersion"    # I

    .prologue
    .line 2019
    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lcom/samsung/musicplus/provider/MusicProvider;->updateAdditionalDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 2020
    return-void
.end method

.method public onPostUpgradeDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 1998
    invoke-static {p1, p2, p3}, Lcom/samsung/musicplus/provider/MusicProvider;->updateAdditionalDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 1999
    return-void
.end method

.method public onUpgradeDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 5
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 1992
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lcom/samsung/musicplus/provider/MusicProvider;->updateDatabase(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 1993
    return-void
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 32
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .prologue
    invoke-static/range {p1 .. p3}, Lcom/sori/plus/Streaming;->librarySelection(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static/range {p1 .. p2}, Lcom/sori/shim/S;->MusicProvider_fixProjection(Landroid/net/Uri;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2


    invoke-static/range {p0 .. p5}, Lcom/sori/shim/S;->MusicProvider_extraQuery(Landroid/content/ContentProvider;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :sori_no_extra_query

    return-object v3

    :sori_no_extra_query

    .line 995
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "query uri : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 997
    new-instance v7, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v7}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 998
    .local v7, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v3, "limit"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1000
    .local v13, "limit":Ljava/lang/String;
    const/16 v19, 0x0

    .line 1001
    .local v19, "groupBy":Ljava/lang/String;
    new-instance v24, Ljava/util/ArrayList;

    invoke-direct/range {v24 .. v24}, Ljava/util/ArrayList;-><init>()V

    .line 1003
    .local v24, "prependArgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v25

    .line 1004
    .local v25, "uriMatch":I
    packed-switch v25, :pswitch_data_1f8

    .line 1192
    :goto_3b
    :pswitch_3b
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, p4

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/provider/MusicProvider;->combine(Ljava/util/List;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v18

    const/16 v20, 0x0

    move-object v14, v7

    move-object/from16 v16, p2

    move-object/from16 v17, p3

    move-object/from16 v21, p5

    move-object/from16 v22, v13

    invoke-virtual/range {v14 .. v22}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v23

    .line 1195
    .local v23, "c":Landroid/database/Cursor;
    if-eqz v23, :cond_69

    .line 1196
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    move-object/from16 v0, v23

    move-object/from16 v1, p1

    invoke-interface {v0, v3, v1}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 1199
    .end local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .end local v23    # "c":Landroid/database/Cursor;
    :cond_69
    :goto_69
    return-object v23

    .line 1007
    .restart local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    :pswitch_6a
    const-string v3, "audio"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    goto :goto_3b

    .line 1012
    :pswitch_70
    const-string v3, "audio"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1013
    const-string v3, "_id=?"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 1014
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v0, v24

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 1018
    :pswitch_89
    const-string v3, "audio_playlists"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1019
    const-string v3, "_id IN (SELECT playlist_id FROM audio_playlists_map WHERE audio_id=?)"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 1021
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v0, v24

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 1025
    :pswitch_a2
    const-string v3, "audio_playlists"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1026
    const-string v3, "_id=?"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 1027
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x4

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v0, v24

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 1034
    :pswitch_bb
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .end local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    move-result-object v23

    .line 1037
    .restart local v23    # "c":Landroid/database/Cursor;
    goto :goto_69

    .line 1047
    .end local v23    # "c":Landroid/database/Cursor;
    .restart local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    :pswitch_d2
    sget-object v3, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x2

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    .line 1050
    .local v4, "mediaUri":Landroid/net/Uri;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .end local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    move-result-object v23

    .line 1052
    .restart local v23    # "c":Landroid/database/Cursor;
    goto/16 :goto_69

    .line 1086
    .end local v4    # "mediaUri":Landroid/net/Uri;
    .end local v23    # "c":Landroid/database/Cursor;
    .restart local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    :pswitch_103
    const-string v5, "external"

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v6, 0x2

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-static {v5, v8, v9}, Landroid/provider/MediaStore$Audio$Playlists$Members;->getContentUri(Ljava/lang/String;J)Landroid/net/Uri;

    move-result-object v4

    .line 1088
    .restart local v4    # "mediaUri":Landroid/net/Uri;
    const/16 v3, 0x45a

    move/from16 v0, v25

    if-ne v0, v3, :cond_14c

    .line 1089
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v6, 0x4

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 1092
    :cond_14c
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .end local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    move-result-object v23

    .line 1094
    .restart local v23    # "c":Landroid/database/Cursor;
    goto/16 :goto_69

    .line 1099
    .end local v4    # "mediaUri":Landroid/net/Uri;
    .end local v23    # "c":Landroid/database/Cursor;
    .restart local v7    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    :pswitch_162
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1100
    const-string v19, "artist_group_id"

    .line 1101
    goto/16 :goto_3b

    .line 1104
    :pswitch_16b
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1105
    const-string v3, "artist_id=?"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 1106
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v0, v24

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1107
    const-string v19, "artist_group_id"

    .line 1108
    goto/16 :goto_3b

    .line 1134
    :pswitch_187
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1135
    const-string v19, "album_group_id"

    .line 1136
    goto/16 :goto_3b

    .line 1139
    :pswitch_190
    const-string v3, "audio_meta"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1140
    const-string v3, "album_id=?"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 1141
    const-string v19, "album_group_id"

    .line 1142
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v0, v24

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3b

    .line 1146
    :pswitch_1ac
    const-string v3, "album_art"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    goto/16 :goto_3b

    .line 1150
    :pswitch_1b3
    const-string v3, "audio_playlists_map_cache"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    goto/16 :goto_3b

    .line 1154
    :pswitch_1ba
    const-string v3, "(SELECT _id, bucket_id,bucket_display_name,album_id,_data,media_type,bucket_order FROM audio ORDER BY title_key DESC)"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1158
    const-string v19, "bucket_id"

    .line 1159
    goto/16 :goto_3b

    .line 1171
    :pswitch_1c3
    sget-boolean v3, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v3, :cond_1d0

    .line 1172
    const-string v3, "(SELECT _id, genre_name, genre_name_pinyin, album_id, media_type FROM audio_meta WHERE is_music=1 ORDER BY title_key ASC)"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1175
    const-string v19, "genre_name_pinyin"

    goto/16 :goto_3b

    .line 1177
    :cond_1d0
    const-string v3, "(SELECT _id, genre_name, album_id, media_type FROM audio_meta WHERE is_music=1 ORDER BY title_key ASC)"

    invoke-virtual {v7, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1180
    const-string v19, "genre_name"

    .line 1182
    goto/16 :goto_3b

    .line 1185
    :pswitch_1d9
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, p4

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/provider/MusicProvider;->combine(Ljava/util/List;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    move-object/from16 v5, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v12, p5

    invoke-direct/range {v5 .. v13}, Lcom/samsung/musicplus/provider/MusicProvider;->doAudioSearch(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteQueryBuilder;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v23

    goto/16 :goto_69

    .line 1004
    nop

    :pswitch_data_1f8
    .packed-switch 0x44c
        :pswitch_6a
        :pswitch_70
        :pswitch_3b
        :pswitch_3b
        :pswitch_89
        :pswitch_a2
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_bb
        :pswitch_d2
        :pswitch_103
        :pswitch_3b
        :pswitch_103
        :pswitch_162
        :pswitch_16b
        :pswitch_187
        :pswitch_190
        :pswitch_3b
        :pswitch_1ac
        :pswitch_3b
        :pswitch_3b
        :pswitch_1b3
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_1ba
        :pswitch_1c3
        :pswitch_1d9
    .end packed-switch
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 25
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .prologue
    .line 1440
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "update uri : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " selection : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p3

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1442
    const/4 v15, 0x0

    .line 1444
    .local v15, "count":I
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->URI_MATCHER:Landroid/content/UriMatcher;

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v8

    .line 1446
    .local v8, "match":I
    sparse-switch v8, :sswitch_data_19c

    .line 1490
    :cond_34
    :goto_34
    const-string v3, "notifyChange"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 1491
    .local v18, "notifyChange":Ljava/lang/String;
    const-string v3, "disable"

    move-object/from16 v0, v18

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_54

    .line 1492
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v3, v0, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    :cond_54
    move v3, v15

    .line 1495
    .end local v18    # "notifyChange":Ljava/lang/String;
    :goto_55
    return v3

    .line 1448
    :sswitch_56
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "audio_meta"

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v15

    .line 1449
    goto :goto_34

    .line 1452
    :sswitch_67
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1453
    .local v6, "where":Ljava/lang/String;
    if-eqz p3, :cond_a6

    .line 1454
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " AND ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1456
    :cond_a6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "audio_meta"

    move-object/from16 v0, p2

    move-object/from16 v1, p4

    invoke-virtual {v3, v4, v0, v6, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v15

    .line 1457
    const/16 v9, 0x67

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v7, p4

    invoke-direct/range {v3 .. v9}, Lcom/samsung/musicplus/provider/MusicProvider;->syncSourceProvider(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;II)V

    goto/16 :goto_34

    .line 1460
    .end local v6    # "where":Ljava/lang/String;
    :sswitch_c3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "audio_playlists"

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v15

    .line 1461
    goto/16 :goto_34

    .line 1464
    :sswitch_d5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x2

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1465
    .restart local v6    # "where":Ljava/lang/String;
    if-eqz p3, :cond_114

    .line 1466
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " AND ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1468
    :cond_114
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "audio_playlists"

    move-object/from16 v0, p2

    move-object/from16 v1, p4

    invoke-virtual {v3, v4, v0, v6, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v15

    .line 1469
    goto/16 :goto_34

    .line 1472
    .end local v6    # "where":Ljava/lang/String;
    :sswitch_124
    const-string v3, "move"

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 1473
    .local v17, "moveit":Ljava/lang/String;
    if-eqz v17, :cond_34

    .line 1474
    const-string v16, "play_order"

    .line 1475
    .local v16, "key":Ljava/lang/String;
    if-eqz p2, :cond_17a

    move-object/from16 v0, p2

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_17a

    .line 1476
    move-object/from16 v0, p2

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 1477
    .local v14, "newpos":I
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v19

    .line 1478
    .local v19, "segments":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x2

    move-object/from16 v0, v19

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 1479
    .local v11, "playlist":J
    const/4 v3, 0x4

    move-object/from16 v0, v19

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 1480
    .local v13, "oldpos":I
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/samsung/musicplus/provider/MusicProvider;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    move-object/from16 v9, p0

    invoke-direct/range {v9 .. v14}, Lcom/samsung/musicplus/provider/MusicProvider;->movePlaylistEntry(Landroid/database/sqlite/SQLiteDatabase;JII)I

    move-result v3

    goto/16 :goto_55

    .line 1482
    .end local v11    # "playlist":J
    .end local v13    # "oldpos":I
    .end local v14    # "newpos":I
    .end local v19    # "segments":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_17a
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Need to specify "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " when using \'move\' parameter"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1446
    nop

    :sswitch_data_19c
    .sparse-switch
        0x44c -> :sswitch_56
        0x44d -> :sswitch_67
        0x456 -> :sswitch_c3
        0x457 -> :sswitch_d5
        0x45a -> :sswitch_124
    .end sparse-switch
.end method
