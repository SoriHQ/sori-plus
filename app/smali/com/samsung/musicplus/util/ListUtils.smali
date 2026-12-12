.class public Lcom/samsung/musicplus/util/ListUtils;
.super Ljava/lang/Object;
.source "ListUtils.java"

# interfaces
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/util/ListUtils$MediaInfo;,
        Lcom/samsung/musicplus/util/ListUtils$SongList;,
        Lcom/samsung/musicplus/util/ListUtils$PlaylistTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$FolderTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$GenreTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$YearTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$ComposerTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$ArtistTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$AlbumTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$SearchTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$FolderTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$YearTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$GenreTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$ComposerTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$ArtistTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$AlbumTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$PlaylistTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$MusicSquareTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$BuapTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$AllTrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$MusicPlusTabQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$QueryArgs;,
        Lcom/samsung/musicplus/util/ListUtils$TabListInfo;,
        Lcom/samsung/musicplus/util/ListUtils$TrackListInfo;,
        Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    }
.end annotation


# static fields
.field public static final ADD_TO_NOWPLAYING_ID:J = -0x11L

.field public static final ALBUMS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final ALBUM_ORDER_COLUMN:Ljava/lang/String;

.field public static final ALBUM_PROJECTION:[Ljava/lang/String;

.field public static final ALBUM_TAB:I = 0x10002

.field public static final ALBUM_TRACK:I = 0x20002

.field public static ALBUM_TRACK_PROJECTION:[Ljava/lang/String; = null

.field public static final ALL_TRACK:I = 0x20001

.field public static ALL_TRACK_PROJECTION:[Ljava/lang/String; = null

.field public static final ARTISTS_ALBUM_ID_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final ARTIST_ORDER_COLUMN:Ljava/lang/String;

.field public static final ARTIST_TAB:I = 0x10003

.field public static final ARTIST_TRACK:I = 0x20003

.field public static ARTIST_TRACK_PROJECTION:[Ljava/lang/String; = null

.field private static final AUTHORITY:Ljava/lang/String; = "media"

.field public static final BUAP_TRACK:I = 0x20010

.field public static final BUCKET_DISPLAY_NAME_ORDER_COLUMN:Ljava/lang/String;

.field public static final CATEGORY_TITLE_ID:J = -0xfL

.field public static final COMPOSERS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final COMPOSER_ORDER_COLUMN:Ljava/lang/String;

.field public static final COMPOSER_PROJECTION:[Ljava/lang/String;

.field public static final COMPOSER_TAB:I = 0x10008

.field public static final COMPOSER_TRACK:I = 0x20008

.field private static final CONTENT_AUTHORITY_SLASH:Ljava/lang/String; = "content://media/"

.field public static final COUNT_COLUMN:Ljava/lang/String; = "count"

.field public static final CREATE_PLAYLIST_ID:J = -0x10L

.field private static final DEFAULT_MEDIA_INFO_COLS:[Ljava/lang/String;

.field private static final DEFAULT_MUSIC_QUERY_NO_ITEM:Ljava/lang/String; = "_id = \'\' AND is_music=1"

.field public static final DEFAULT_MUSIC_QUERY_WHERE:Ljava/lang/String; = "title != \'\' AND is_music=1"

.field public static final DEFAULT_PLAYLIST_ORDER:Ljava/lang/String; = "-11|-12|-13|-14"

.field public static final DISPLAY_NAME_ORDER_COLUMN:Ljava/lang/String;

.field private static final EXTERNAL:Ljava/lang/String; = "external"

.field public static final FAVORITE_LIST_ID:J = -0xbL

.field public static final FIXED_TAB:Ljava/lang/String; = "65540|131073|65538|65539"

.field public static final FOLDERS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final FOLDER_COUNT:Ljava/lang/String; = "count"

.field public static final FOLDER_PROJECTION:[Ljava/lang/String;

.field public static final FOLDER_TAB:I = 0x10007

.field public static final FOLDER_TRACK:I = 0x20007

.field public static FOLDER_TRACK_PROJECTION:[Ljava/lang/String; = null

.field public static final GENRES_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final GENRE_ORDER_COLUMN:Ljava/lang/String;

.field public static final GENRE_TAB:I = 0x10006

.field public static final GENRE_TRACK:I = 0x20006

.field public static final LAST_DEFAULT_LIST_ITEM:J = -0x11L

.field public static final LAST_ITEM_DEFAULT_PLAYLIST:J = -0xeL

.field private static final LIST_CLOUD_MASK:I = 0xf00000

.field public static final LIST_CLOUD_S:I = 0x100000

.field public static final LIST_CLOUD_VZW_BUAPLUS:I = 0x200000

.field public static final LIST_CONTENT_TYPE_ALBUM:I = 0x2

.field public static final LIST_CONTENT_TYPE_ALL:I = 0x1

.field public static final LIST_CONTENT_TYPE_ARTIST:I = 0x3

.field public static final LIST_CONTENT_TYPE_BUAP:I = 0x10

.field public static final LIST_CONTENT_TYPE_COMPOSER:I = 0x8

.field public static final LIST_CONTENT_TYPE_FOLDER:I = 0x7

.field public static final LIST_CONTENT_TYPE_GENRE:I = 0x6

.field private static final LIST_CONTENT_TYPE_MASK:I = 0xff

.field public static final LIST_CONTENT_TYPE_MUSIC_SQUARE:I = 0xa

.field public static final LIST_CONTENT_TYPE_PLAYLIST:I = 0x4

.field public static final LIST_CONTENT_TYPE_PLAYLIST_USERMADE:I = 0x5

.field public static final LIST_CONTENT_TYPE_SEARCH:I = 0x24

.field public static final LIST_CONTENT_TYPE_YEAR:I = 0x9

.field public static final LIST_HEADER_CREATE:I = 0x2

.field public static final LIST_HEADER_EDIT:I = 0x3

.field public static final LIST_HEADER_NORMAL:I = 0x0

.field public static final LIST_HEADER_OK_CANCLE:I = 0x4

.field public static final LIST_HEADER_SELECTABLE:I = 0x1

.field public static final LIST_MODE_ADD_TO:I = 0x10

.field public static final LIST_MODE_ADD_TO_FAVORITE:I = 0x14

.field public static final LIST_MODE_ADD_TO_NOWPLAYING:I = 0x15

.field public static final LIST_MODE_ADD_TO_PLAYLIST:I = 0x1

.field public static final LIST_MODE_ADD_TO_PLAYLIST_FROM_TAB_SELECTOR:I = 0x3

.field public static final LIST_MODE_ADD_TO_THIS_PLAYLIST:I = 0x2

.field public static final LIST_MODE_CREATE_PLAYLIST:I = 0x6

.field public static final LIST_MODE_CREATE_PLAYLIST_ONLY:I = 0x7

.field public static final LIST_MODE_DELETE:I = 0x4

.field public static final LIST_MODE_DOWNLOAD:I = 0xc

.field public static final LIST_MODE_EDIT_ITEM:I = 0x9

.field public static final LIST_MODE_EDIT_PLAYLIST:I = 0x8

.field public static final LIST_MODE_MAKE_AVAILABLE_OFFLINE:I = 0xe

.field public static final LIST_MODE_REMOVE:I = 0x5

.field public static final LIST_MODE_REMOVE_OFFLINE:I = 0xf

.field public static final LIST_MODE_REORDER:I = 0xb

.field public static final LIST_MODE_SAVE_AS_PLAYLIST:I = 0xa

.field public static final LIST_MODE_SHARE_VIA:I = 0xd

.field public static final LIST_TYPE_FILTER:I = -0xf0001

.field public static final LIST_TYPE_GRID_VIEW:I = 0x40000

.field private static final LIST_TYPE_MASK:I = 0x30000

.field public static final LIST_TYPE_TAB:I = 0x10000

.field public static final LIST_TYPE_TRACK:I = 0x20000

.field public static final MOST_PLAYED:Ljava/lang/String; = "most_played"

.field public static final MOST_PLAYED_LIST_ID:J = -0xcL

.field public static final MUSIC_SQUARE_TRACK:I = 0x2000a

.field public static final NOMAL_MODE:I = 0x0

.field private static final NORMAL_LIST_TYPE_MASK:I = 0x3ffff

.field public static final PERSONAL_MODE:I = 0x1

.field public static final PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final PLAYLISTS_EXTERNAL_CONTENT_URI_INCLUDING_NESTED_LIST:Landroid/net/Uri;

.field public static final PLAYLISTS_EXTERNAL_CONTENT_URI_WITH_OUT_NOTI:Landroid/net/Uri;

.field public static final PLAYLIST_NAME_ORDER_COLUMN:Ljava/lang/String;

.field public static final PLAYLIST_TAB:I = 0x10004

.field public static final PLAYLIST_TAB_USER_MADE:I = 0x10005

.field public static final PLAYLIST_TRACK:I = 0x20004

.field public static final PLAY_LIST_PROJECTION:[Ljava/lang/String;

.field public static PLAY_LIST_TRACK_PROJECTION:[Ljava/lang/String; = null

.field public static final RECENTLY_ADDED_LIST_ID:J = -0xeL

.field public static final RECENTLY_ADDED_REMOVE_FLAG:Ljava/lang/String; = "recently_added_remove_flag"

.field public static final RECENTLY_PLAYED:Ljava/lang/String; = "recently_played"

.field public static final RECENTLY_PLAYED_LIST_ID:J = -0xdL

.field public static final SAMSUNG_ARTIST_PROJECTION:[Ljava/lang/String;

.field public static SAMSUNG_FOLDER_PROJECTION:[Ljava/lang/String; = null

.field public static final SAMSUNG_GENRE_PROJECTION:[Ljava/lang/String;

.field public static final SAMSUNG_YEAR_PROJECTION:[Ljava/lang/String;

.field public static final SEARCH_TRACK:I = 0x20024

.field public static SEARCH_TRACK_PROJECTION:[Ljava/lang/String; = null

.field public static final SEPERATOR:Ljava/lang/String; = "|"

.field private static final TAG:Ljava/lang/String; = "MusicListUtils"

.field public static final TAG_MUSIC_LIST:Ljava/lang/String; = "music_list"

.field public static final TITLE_ORDER_COLUMN:Ljava/lang/String;

.field public static TRACK_PROJECTION:[Ljava/lang/String; = null

.field public static final UNDEFINDED_LIST_TYPE:I = -0x1

.field public static final UNDEFINED:I = -0x1

.field public static final UNDEFINEDL_MODE:I = -0x1

.field public static final YEARS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final YEAR_NAME:Ljava/lang/String; = "year_name"

.field public static final YEAR_TAB:I = 0x10009

.field public static final YEAR_TRACK:I = 0x20009

.field private static final sEmptyList:[J


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 623
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_337

    const-string v0, "title_pinyin"

    :goto_b
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    .line 626
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_33b

    const-string v0, "artist_pinyin"

    :goto_13
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ARTIST_ORDER_COLUMN:Ljava/lang/String;

    .line 629
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_33f

    const-string v0, "album_pinyin"

    :goto_1b
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ALBUM_ORDER_COLUMN:Ljava/lang/String;

    .line 632
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_343

    const-string v0, "genre_name_pinyin"

    :goto_23
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->GENRE_ORDER_COLUMN:Ljava/lang/String;

    .line 635
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_347

    const-string v0, "composer_pinyin"

    :goto_2b
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->COMPOSER_ORDER_COLUMN:Ljava/lang/String;

    .line 638
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_34b

    const-string v0, "name_pinyin"

    :goto_33
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLIST_NAME_ORDER_COLUMN:Ljava/lang/String;

    .line 641
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_34f

    const-string v0, "_display_name_pinyin"

    :goto_3b
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->DISPLAY_NAME_ORDER_COLUMN:Ljava/lang/String;

    .line 644
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_353

    const-string v0, "bucket_display_name_pinyin"

    :goto_43
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->BUCKET_DISPLAY_NAME_ORDER_COLUMN:Ljava/lang/String;

    .line 1174
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getAlbumContentUri()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ALBUMS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1176
    const-string v0, "content://com.sori.music.library/audio/music_years"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->YEARS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1179
    const-string v0, "content://com.sori.music.library/audio/music_composers"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->COMPOSERS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1182
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getGenresContentUri()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->GENRES_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1184
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getArtistsContentUri()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ARTISTS_ALBUM_ID_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1186
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getFoldersContentUri()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->FOLDERS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1188
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistContentUri()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1190
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "secFilter"

    const-string v2, "include"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_INCLUDING_NESTED_LIST:Landroid/net/Uri;

    .line 1196
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0}, Lcom/samsung/musicplus/provider/MusicContents;->getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_WITH_OUT_NOTI:Landroid/net/Uri;

    .line 1272
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_357

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album"

    aput-object v1, v0, v4

    const-string v1, "artist"

    aput-object v1, v0, v5

    const-string v1, "artist_count"

    aput-object v1, v0, v6

    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->ALBUM_ORDER_COLUMN:Ljava/lang/String;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "numsongs"

    aput-object v2, v0, v1

    :goto_af
    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ALBUM_PROJECTION:[Ljava/lang/String;

    .line 1292
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_370

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "composer"

    aput-object v1, v0, v5

    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->COMPOSER_ORDER_COLUMN:Ljava/lang/String;

    aput-object v1, v0, v6

    const-string v1, "count"

    aput-object v1, v0, v7

    :goto_ce
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->COMPOSER_PROJECTION:[Ljava/lang/String;

    .line 1301
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_384

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "genre_name"

    aput-object v1, v0, v5

    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->GENRE_ORDER_COLUMN:Ljava/lang/String;

    aput-object v1, v0, v6

    const-string v1, "count"

    aput-object v1, v0, v7

    :goto_eb
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->SAMSUNG_GENRE_PROJECTION:[Ljava/lang/String;

    .line 1310
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "_data"

    aput-object v1, v0, v5

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->FOLDER_PROJECTION:[Ljava/lang/String;

    .line 1315
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "name"

    aput-object v1, v0, v4

    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLIST_NAME_ORDER_COLUMN:Ljava/lang/String;

    aput-object v1, v0, v5

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_PROJECTION:[Ljava/lang/String;

    .line 1323
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_398

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "bucket_display_name"

    aput-object v1, v0, v5

    const-string v1, "bucket_id"

    aput-object v1, v0, v6

    const-string v1, "_data"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "count"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->BUCKET_DISPLAY_NAME_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    :goto_132
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->SAMSUNG_FOLDER_PROJECTION:[Ljava/lang/String;

    .line 1334
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_3b6

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "artist"

    aput-object v1, v0, v5

    const-string v1, "number_of_albums"

    aput-object v1, v0, v6

    const-string v1, "number_of_tracks"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->ARTIST_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    :goto_154
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->SAMSUNG_ARTIST_PROJECTION:[Ljava/lang/String;

    .line 1347
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "year_name"

    aput-object v1, v0, v5

    const-string v1, "year"

    aput-object v1, v0, v6

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->SAMSUNG_YEAR_PROJECTION:[Ljava/lang/String;

    .line 1355
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_3cf

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "artist"

    aput-object v1, v0, v6

    const-string v1, "album"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "_display_name"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->ALBUM_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->DISPLAY_NAME_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    :goto_1a1
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->TRACK_PROJECTION:[Ljava/lang/String;

    .line 1368
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_3f2

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "artist"

    aput-object v1, v0, v6

    const-string v1, "album"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "track"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    :goto_1da
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ALL_TRACK_PROJECTION:[Ljava/lang/String;

    .line 1382
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "album"

    aput-object v1, v0, v6

    const-string v1, "track"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "artist"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "year_name"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ALBUM_TRACK_PROJECTION:[Ljava/lang/String;

    .line 1390
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_421

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "album"

    aput-object v1, v0, v6

    const-string v1, "artist"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "year_name"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->ALBUM_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    :goto_248
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->ARTIST_TRACK_PROJECTION:[Ljava/lang/String;

    .line 1404
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_450

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "artist"

    aput-object v1, v0, v6

    const-string v1, "_display_name"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->DISPLAY_NAME_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "album"

    aput-object v2, v0, v1

    :goto_281
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->FOLDER_TRACK_PROJECTION:[Ljava/lang/String;

    .line 1419
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v0, :cond_47f

    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "_data"

    aput-object v1, v0, v5

    const-string v1, "album"

    aput-object v1, v0, v6

    const-string v1, "album_id"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "artist"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "artist_id"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "play_order"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "audio_id"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "is_music"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->TITLE_ORDER_COLUMN:Ljava/lang/String;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    :goto_2d2
    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_TRACK_PROJECTION:[Ljava/lang/String;

    .line 1439
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "mime_type"

    aput-object v1, v0, v4

    const-string v1, "artist"

    aput-object v1, v0, v5

    const-string v1, "album_id"

    aput-object v1, v0, v6

    const-string v1, "album"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "title"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "data1"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "data2"

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->SEARCH_TRACK_PROJECTION:[Ljava/lang/String;

    .line 1680
    new-array v0, v3, [J

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->sEmptyList:[J

    .line 1853
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "title"

    aput-object v1, v0, v3

    const-string v1, "album"

    aput-object v1, v0, v4

    const-string v1, "artist"

    aput-object v1, v0, v5

    const-string v1, "album_id"

    aput-object v1, v0, v6

    const-string v1, "duration"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "_data"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "mime_type"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "genre_name"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    sput-object v0, Lcom/samsung/musicplus/util/ListUtils;->DEFAULT_MEDIA_INFO_COLS:[Ljava/lang/String;

    return-void

    .line 623
    :cond_337
    const-string v0, "title"

    goto/16 :goto_b

    .line 626
    :cond_33b
    const-string v0, "artist"

    goto/16 :goto_13

    .line 629
    :cond_33f
    const-string v0, "album"

    goto/16 :goto_1b

    .line 632
    :cond_343
    const-string v0, "genre_name"

    goto/16 :goto_23

    .line 635
    :cond_347
    const-string v0, "composer"

    goto/16 :goto_2b

    .line 638
    :cond_34b
    const-string v0, "name"

    goto/16 :goto_33

    .line 641
    :cond_34f
    const-string v0, "_display_name"

    goto/16 :goto_3b

    .line 644
    :cond_353
    const-string v0, "bucket_display_name"

    goto/16 :goto_43

    .line 1272
    :cond_357
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album"

    aput-object v1, v0, v4

    const-string v1, "artist"

    aput-object v1, v0, v5

    const-string v1, "artist_count"

    aput-object v1, v0, v6

    const-string v1, "numsongs"

    aput-object v1, v0, v7

    goto/16 :goto_af

    .line 1292
    :cond_370
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "composer"

    aput-object v1, v0, v5

    const-string v1, "count"

    aput-object v1, v0, v6

    goto/16 :goto_ce

    .line 1301
    :cond_384
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "genre_name"

    aput-object v1, v0, v5

    const-string v1, "count"

    aput-object v1, v0, v6

    goto/16 :goto_eb

    .line 1323
    :cond_398
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "bucket_display_name"

    aput-object v1, v0, v5

    const-string v1, "bucket_id"

    aput-object v1, v0, v6

    const-string v1, "_data"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "count"

    aput-object v2, v0, v1

    goto/16 :goto_132

    .line 1334
    :cond_3b6
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "album_id"

    aput-object v1, v0, v4

    const-string v1, "artist"

    aput-object v1, v0, v5

    const-string v1, "number_of_albums"

    aput-object v1, v0, v6

    const-string v1, "number_of_tracks"

    aput-object v1, v0, v7

    goto/16 :goto_154

    .line 1355
    :cond_3cf
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "artist"

    aput-object v1, v0, v6

    const-string v1, "album"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "_display_name"

    aput-object v2, v0, v1

    goto/16 :goto_1a1

    .line 1368
    :cond_3f2
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "artist"

    aput-object v1, v0, v6

    const-string v1, "album"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "track"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    goto/16 :goto_1da

    .line 1390
    :cond_421
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "album"

    aput-object v1, v0, v6

    const-string v1, "artist"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "year_name"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    goto/16 :goto_248

    .line 1404
    :cond_450
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "album_id"

    aput-object v1, v0, v5

    const-string v1, "artist"

    aput-object v1, v0, v6

    const-string v1, "_display_name"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "album"

    aput-object v2, v0, v1

    goto/16 :goto_281

    .line 1419
    :cond_47f
    const/16 v0, 0xd

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v3

    const-string v1, "title"

    aput-object v1, v0, v4

    const-string v1, "_data"

    aput-object v1, v0, v5

    const-string v1, "album"

    aput-object v1, v0, v6

    const-string v1, "album_id"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "artist"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "artist_id"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "duration"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "play_order"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "audio_id"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "is_music"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "sampling_rate"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "bit_depth"

    aput-object v2, v0, v1

    goto/16 :goto_2d2
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1895
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Z
    .registers 2
    .param p0, "x0"    # Ljava/lang/String;

    .prologue
    .line 47
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->isFavoritePlaylistTrack(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$100()Landroid/net/Uri;
    .registers 1

    .prologue
    .line 47
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistContentUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static convertToListType(Landroid/net/Uri;)I
    .registers 4
    .param p0, "uri"    # Landroid/net/Uri;

    .prologue
    const/4 v1, -0x1

    .line 1877
    if-nez p0, :cond_4

    .line 1889
    :cond_3
    :goto_3
    return v1

    .line 1881
    :cond_4
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1882
    .local v0, "uriString":Ljava/lang/String;
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1887
    const v1, 0x20001

    goto :goto_3
.end method

.method public static convertToUri(I)Landroid/net/Uri;
    .registers 5
    .param p0, "listType"    # I

    .prologue
    .line 1871
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    .line 1872
    .local v0, "uri":Landroid/net/Uri;
    const-string v1, "MusicListUtils"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "convertToUri() Uri : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1873
    return-object v0
.end method

.method private static final getAlbumContentUri()Landroid/net/Uri;
    .registers 1

    const-string v0, "content://com.sori.music.library/audio/albums"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method private static final getArtistsContentUri()Landroid/net/Uri;
    .registers 1

    const-string v0, "content://com.sori.music.library/audio/artists"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static getCloudType(I)I
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 141
    const/high16 v0, 0xf00000

    and-int/2addr v0, p0

    return v0
.end method

.method public static getDefaultPlayListPrefValue(J)Ljava/lang/String;
    .registers 4
    .param p0, "plid"    # J

    .prologue
    .line 1605
    long-to-int v1, p0

    .line 1607
    .local v1, "type":I
    packed-switch v1, :pswitch_data_12

    .line 1621
    const/4 v0, 0x0

    .line 1624
    .local v0, "pref":Ljava/lang/String;
    :goto_5
    return-object v0

    .line 1609
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_6
    const-string v0, "favourite_played"

    .line 1610
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_5

    .line 1612
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_9
    const-string v0, "most_played"

    .line 1613
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_5

    .line 1615
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_c
    const-string v0, "recently_played"

    .line 1616
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_5

    .line 1618
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_f
    const-string v0, "recently_added"

    .line 1619
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_5

    .line 1607
    :pswitch_data_12
    .packed-switch -0xe
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public static getDefaultPlaylistName(J)I
    .registers 7
    .param p0, "plid"    # J

    .prologue
    .line 417
    const/4 v0, 0x0

    .line 418
    .local v0, "plName":I
    long-to-int v1, p0

    .line 420
    .local v1, "type":I
    packed-switch v1, :pswitch_data_2e

    .line 434
    const-string v2, "MusicListUtils"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Really? playlist id is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    :goto_1d
    return v0

    .line 422
    :pswitch_1e
    const v0, 0x7f0e002a

    .line 423
    goto :goto_1d

    .line 425
    :pswitch_22
    const v0, 0x7f0e002b

    .line 426
    goto :goto_1d

    .line 428
    :pswitch_26
    const v0, 0x7f0e002c

    .line 429
    goto :goto_1d

    .line 431
    :pswitch_2a
    const v0, 0x7f0e002d

    .line 432
    goto :goto_1d

    .line 420
    :pswitch_data_2e
    .packed-switch -0xe
        :pswitch_2a
        :pswitch_26
        :pswitch_22
        :pswitch_1e
    .end packed-switch
.end method

.method public static getDefaultTab()Ljava/lang/String;
    .registers 2

    .prologue
    .line 1486
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "65540|131073|65538|65539"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1487
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getExtraTabItems()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1488
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getDefaultTabName(I)I
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 376
    const/4 v0, -0x1

    .line 377
    .local v0, "tabNameId":I
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result p0

    .line 378
    sparse-switch p0, :sswitch_data_2c

    .line 404
    const v0, 0x7f0e0022

    .line 407
    :goto_b
    return v0

    .line 380
    :sswitch_c
    const v0, 0x7f0e0022

    .line 381
    goto :goto_b

    .line 383
    :sswitch_10
    const v0, 0x7f0e0024

    .line 384
    goto :goto_b

    .line 386
    :sswitch_14
    const v0, 0x7f0e0025

    .line 387
    goto :goto_b

    .line 389
    :sswitch_18
    const v0, 0x7f0e0023

    .line 390
    goto :goto_b

    .line 392
    :sswitch_1c
    const v0, 0x7f0e0026

    .line 393
    goto :goto_b

    .line 395
    :sswitch_20
    const v0, 0x7f0e0029

    .line 396
    goto :goto_b

    .line 398
    :sswitch_24
    const v0, 0x7f0e0027

    .line 399
    goto :goto_b

    .line 401
    :sswitch_28
    const v0, 0x7f0e0028

    .line 402
    goto :goto_b

    .line 378
    :sswitch_data_2c
    .sparse-switch
        0x10002 -> :sswitch_10
        0x10003 -> :sswitch_14
        0x10004 -> :sswitch_18
        0x10006 -> :sswitch_1c
        0x10007 -> :sswitch_20
        0x10008 -> :sswitch_24
        0x10009 -> :sswitch_28
        0x20001 -> :sswitch_c
    .end sparse-switch
.end method

.method public static getDefaultTabOrder()Ljava/lang/String;
    .registers 2

    .prologue
    .line 1502
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "65540|131073|65538|65539"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1503
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getExtraTabOrder()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1504
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getDefaultTabPrefValue(I)Ljava/lang/String;
    .registers 3
    .param p0, "list"    # I

    .prologue
    .line 1542
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v1

    packed-switch v1, :pswitch_data_1e

    .line 1565
    :pswitch_7
    const/4 v0, 0x0

    .line 1568
    .local v0, "pref":Ljava/lang/String;
    :goto_8
    return-object v0

    .line 1544
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_9
    const-string v0, "album"

    .line 1545
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_8

    .line 1547
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_c
    const-string v0, "artist"

    .line 1548
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_8

    .line 1550
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_f
    const-string v0, "playlist"

    .line 1551
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_8

    .line 1553
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_12
    const-string v0, "genre"

    .line 1554
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_8

    .line 1556
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_15
    const-string v0, "folder"

    .line 1557
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_8

    .line 1559
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_18
    const-string v0, "composer"

    .line 1560
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_8

    .line 1562
    .end local v0    # "pref":Ljava/lang/String;
    :pswitch_1b
    const-string v0, "year"

    .line 1563
    .restart local v0    # "pref":Ljava/lang/String;
    goto :goto_8

    .line 1542
    :pswitch_data_1e
    .packed-switch 0x10002
        :pswitch_9
        :pswitch_c
        :pswitch_f
        :pswitch_7
        :pswitch_12
        :pswitch_15
        :pswitch_18
        :pswitch_1b
    .end packed-switch
.end method

.method public static getDownloadableListForCursor(Landroid/database/Cursor;)[J
    .registers 2
    .param p0, "c"    # Landroid/database/Cursor;

    .prologue
    .line 1689
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;Z)[J

    move-result-object v0

    return-object v0
.end method

.method private static getExtraTabItems()Ljava/lang/String;
    .registers 1

    .prologue
    .line 1492
    const-string v0, "|65543"

    return-object v0
.end method

.method private static getExtraTabOrder()Ljava/lang/String;
    .registers 1

    .prologue
    .line 1508
    const-string v0, "|65542|65543|65544"

    return-object v0
.end method

.method private static getFileNameFromPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 2030
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 2031
    .local v1, "lastSlash":I
    if-ltz v1, :cond_14

    .line 2032
    add-int/lit8 v1, v1, 0x1

    .line 2033
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_14

    .line 2034
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 2038
    :cond_14
    const/16 v2, 0x2e

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 2039
    .local v0, "lastDot":I
    if-lez v0, :cond_21

    .line 2040
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 2042
    :cond_21
    return-object p0
.end method

.method private static final getFoldersContentUri()Landroid/net/Uri;
    .registers 1

    const-string v0, "content://com.sori.music.library/audio/music_folders"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method private static final getGenresContentUri()Landroid/net/Uri;
    .registers 1

    const-string v0, "content://com.sori.music.library/audio/music_genres"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static getKeyWordColforSelection(I)Ljava/lang/String;
    .registers 5
    .param p0, "list"    # I

    .prologue
    .line 1145
    const/4 v0, 0x0

    .line 1146
    .local v0, "returnvalue":Ljava/lang/String;
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getListContentType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_32

    .line 1160
    :pswitch_8
    const-string v1, "MusicListUtils"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getKeyWordColforSelection > invalid track list : 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1165
    :goto_24
    return-object v0

    .line 1148
    :pswitch_25
    const-string v0, "album_id"

    .line 1149
    goto :goto_24

    .line 1151
    :pswitch_28
    const-string v0, "artist_id"

    .line 1152
    goto :goto_24

    .line 1154
    :pswitch_2b
    const-string v0, "composer"

    .line 1155
    goto :goto_24

    .line 1157
    :pswitch_2e
    const-string v0, "genre_name"

    .line 1158
    goto :goto_24

    .line 1146
    nop

    :pswitch_data_32
    .packed-switch 0x2
        :pswitch_25
        :pswitch_28
        :pswitch_8
        :pswitch_8
        :pswitch_2e
        :pswitch_8
        :pswitch_2b
    .end packed-switch
.end method

.method public static getListByPref(Ljava/lang/String;)I
    .registers 3
    .param p0, "pref"    # Ljava/lang/String;

    .prologue
    .line 1578
    const/4 v0, -0x1

    .line 1579
    .local v0, "list":I
    const-string v1, "album"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1580
    const v0, 0x10002

    .line 1594
    :cond_c
    :goto_c
    return v0

    .line 1581
    :cond_d
    const-string v1, "artist"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1582
    const v0, 0x10003

    goto :goto_c

    .line 1583
    :cond_19
    const-string v1, "playlist"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 1584
    const v0, 0x10004

    goto :goto_c

    .line 1585
    :cond_25
    const-string v1, "genre"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 1586
    const v0, 0x10006

    goto :goto_c

    .line 1587
    :cond_31
    const-string v1, "folder"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 1588
    const v0, 0x10007

    goto :goto_c

    .line 1589
    :cond_3d
    const-string v1, "composer"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 1590
    const v0, 0x10008

    goto :goto_c

    .line 1591
    :cond_49
    const-string v1, "year"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1592
    const v0, 0x10009

    goto :goto_c
.end method

.method public static getListContentType(I)I
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 219
    and-int/lit16 v0, p0, 0xff

    return v0
.end method

.method public static getListIdForCursor(Landroid/database/Cursor;J)Lcom/samsung/musicplus/util/ListUtils$SongList;
    .registers 4
    .param p0, "c"    # Landroid/database/Cursor;
    .param p1, "selectedId"    # J

    .prologue
    .line 1850
    const/4 v0, -0x1

    invoke-static {p0, p1, p2, v0}, Lcom/samsung/musicplus/util/ListUtils;->getListIdForCursor(Landroid/database/Cursor;JI)Lcom/samsung/musicplus/util/ListUtils$SongList;

    move-result-object v0

    return-object v0
.end method

.method public static getListIdForCursor(Landroid/database/Cursor;JI)Lcom/samsung/musicplus/util/ListUtils$SongList;
    .registers 18
    .param p0, "c"    # Landroid/database/Cursor;
    .param p1, "selectedId"    # J
    .param p3, "position"    # I

    .prologue
    .line 1779
    const-string v11, "MusicListUtils"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getSongListForCursor "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1780
    new-instance v10, Lcom/samsung/musicplus/util/ListUtils$SongList;

    invoke-direct {v10}, Lcom/samsung/musicplus/util/ListUtils$SongList;-><init>()V

    .line 1781
    .local v10, "song":Lcom/samsung/musicplus/util/ListUtils$SongList;
    if-nez p0, :cond_24

    .line 1782
    sget-object v11, Lcom/samsung/musicplus/util/ListUtils;->sEmptyList:[J

    iput-object v11, v10, Lcom/samsung/musicplus/util/ListUtils$SongList;->list:[J

    .line 1836
    :goto_23
    return-object v10

    .line 1786
    :cond_24
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v8

    .line 1787
    .local v8, "len":I
    if-nez v8, :cond_2f

    .line 1788
    sget-object v11, Lcom/samsung/musicplus/util/ListUtils;->sEmptyList:[J

    iput-object v11, v10, Lcom/samsung/musicplus/util/ListUtils$SongList;->list:[J

    goto :goto_23

    .line 1793
    :cond_2f
    instance-of v11, p0, Lcom/samsung/musicplus/widget/database/MusicCursor;

    if-eqz v11, :cond_a0

    move-object v11, p0

    .line 1794
    check-cast v11, Lcom/samsung/musicplus/widget/database/MusicCursor;

    invoke-virtual {v11}, Lcom/samsung/musicplus/widget/database/MusicCursor;->getRealCursorCount()I

    move-result v1

    .local v1, "dataSize":I
    move-object v11, p0

    .line 1797
    check-cast v11, Lcom/samsung/musicplus/widget/database/MusicCursor;

    move/from16 v0, p3

    invoke-virtual {v11, v0}, Lcom/samsung/musicplus/widget/database/MusicCursor;->getSongStartPosition(I)I

    move-result p3

    .line 1801
    :goto_43
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1803
    new-array v9, v1, [J

    .line 1804
    .local v9, "list":[J
    const/4 v7, 0x0

    .line 1807
    .local v7, "index":I
    :try_start_49
    const-string v11, "audio_id"

    invoke-interface {p0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    :try_end_4e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_49 .. :try_end_4e} :catch_a2

    move-result v7

    .line 1816
    :goto_4f
    const/4 v3, 0x0

    .line 1819
    .local v3, "i":I
    :cond_50
    invoke-interface {p0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    .line 1820
    .local v5, "id":J
    const-wide/16 v11, 0x0

    cmp-long v11, v5, v11

    if-lez v11, :cond_87

    .line 1821
    cmp-long v11, p1, v5

    if-nez v11, :cond_82

    .line 1822
    iput v3, v10, Lcom/samsung/musicplus/util/ListUtils$SongList;->position:I

    .line 1823
    const-string v11, "MusicListUtils"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Found song that matched with music provider. id : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " position : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1826
    :cond_82
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .local v4, "i":I
    aput-wide v5, v9, v3

    move v3, v4

    .line 1828
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :cond_87
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v11

    if-nez v11, :cond_50

    .line 1830
    const/4 v11, -0x1

    move/from16 v0, p3

    if-eq v0, v11, :cond_96

    .line 1832
    move/from16 v0, p3

    iput v0, v10, Lcom/samsung/musicplus/util/ListUtils$SongList;->position:I

    .line 1834
    :cond_96
    iput-object v9, v10, Lcom/samsung/musicplus/util/ListUtils$SongList;->list:[J

    .line 1835
    const-string v11, "MusicListUtils"

    const-string v12, "getSongListForCursor end"

    invoke-static {v11, v12}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_23

    .line 1799
    .end local v1    # "dataSize":I
    .end local v3    # "i":I
    .end local v5    # "id":J
    .end local v7    # "index":I
    .end local v9    # "list":[J
    :cond_a0
    move v1, v8

    .restart local v1    # "dataSize":I
    goto :goto_43

    .line 1808
    .restart local v7    # "index":I
    .restart local v9    # "list":[J
    :catch_a2
    move-exception v2

    .line 1809
    .local v2, "ex":Ljava/lang/IllegalArgumentException;
    :try_start_a3
    const-string v11, "_id"

    invoke-interface {p0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    :try_end_a8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a3 .. :try_end_a8} :catch_aa

    move-result v7

    goto :goto_4f

    .line 1811
    :catch_aa
    move-exception v2

    .line 1812
    sget-object v11, Lcom/samsung/musicplus/util/ListUtils;->sEmptyList:[J

    iput-object v11, v10, Lcom/samsung/musicplus/util/ListUtils$SongList;->list:[J

    goto/16 :goto_23
.end method

.method public static getListType(I)I
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 161
    const/high16 v0, 0x30000

    and-int/2addr v0, p0

    return v0
.end method

.method public static getLocalFilePath(Landroid/content/Context;J)Ljava/lang/String;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "id"    # J

    .prologue
    .line 1960
    const/4 v7, 0x0

    .line 1961
    .local v7, "path":Ljava/lang/String;
    const/4 v6, 0x0

    .line 1963
    .local v6, "c":Landroid/database/Cursor;
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_data"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 1967
    if-eqz v6, :cond_42

    .line 1968
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 1969
    const-string v0, "_data"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_2c
    .catchall {:try_start_2 .. :try_end_2c} :catchall_3b

    move-result-object v7

    .line 1977
    :goto_2d
    if-eqz v6, :cond_32

    .line 1978
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 1981
    :cond_32
    return-object v7

    .line 1971
    :cond_33
    :try_start_33
    const-string v0, "MusicListUtils"

    const-string v1, "getLocalFilePath: cursor.moveToFirst() FAIL"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_3b

    goto :goto_2d

    .line 1977
    :catchall_3b
    move-exception v0

    if-eqz v6, :cond_41

    .line 1978
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_41
    throw v0

    .line 1974
    :cond_42
    :try_start_42
    const-string v0, "MusicListUtils"

    const-string v1, "getLocalFilePath: cursor==null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catchall {:try_start_42 .. :try_end_49} :catchall_3b

    goto :goto_2d
.end method

.method public static getMediaInfo(Landroid/content/Context;ILandroid/net/Uri;)Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "listType"    # I
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    .line 1948
    invoke-static {p0, p2}, Lcom/samsung/musicplus/util/ListUtils;->getMediaInfo(Landroid/content/Context;Landroid/net/Uri;)Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    move-result-object v0

    return-object v0
.end method

.method private static getMediaInfo(Landroid/content/Context;Landroid/net/Uri;)Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 1985
    const-string v0, "MusicListUtils"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMediaInfo uri : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1986
    const/4 v7, 0x0

    .line 1987
    .local v7, "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    const/4 v6, 0x0

    .line 1989
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1a
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->DEFAULT_MEDIA_INFO_COLS:[Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 1990
    if-eqz v6, :cond_108

    .line 1991
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 1992
    new-instance v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    invoke-direct {v8}, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;-><init>()V
    :try_end_35
    .catchall {:try_start_1a .. :try_end_35} :catchall_101

    .line 1993
    .end local v7    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .local v8, "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    :try_start_35
    const-string v0, "title"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->title:Ljava/lang/String;

    .line 1994
    const-string v0, "album"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->album:Ljava/lang/String;

    .line 1995
    const-string v0, "artist"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->artist:Ljava/lang/String;

    .line 1996
    const-string v0, "album_id"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->albumId:J

    .line 1997
    const-string v0, "duration"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->duration:J

    .line 1998
    const-string v0, "mime_type"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->mimeType:Ljava/lang/String;

    .line 1999
    const-string v0, "_data"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->filePath:Ljava/lang/String;

    .line 2000
    iget-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->title:Ljava/lang/String;

    if-nez v0, :cond_96

    .line 2001
    iget-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->filePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->getFileNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->title:Ljava/lang/String;

    .line 2003
    :cond_96
    const-string v0, "genre_name"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->genre:Ljava/lang/String;

    .line 2004
    const-string v0, "bit_depth"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->bitDepth:I

    .line 2005
    const-string v0, "sampling_rate"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v8, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->samplingRate:I
    :try_end_ba
    .catchall {:try_start_35 .. :try_end_ba} :catchall_11f

    move-object v7, v8

    .line 2013
    .end local v8    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .restart local v7    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    :goto_bb
    if-eqz v6, :cond_c0

    .line 2014
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 2017
    :cond_c0
    const-string v1, "MusicListUtils"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMediaInfo uri : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p1, :cond_110

    const-string v0, "null"

    :goto_d1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " title : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v7, :cond_115

    const-string v0, "null"

    :goto_df
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " album id : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v7, :cond_118

    const-string v0, "null"

    :goto_ed
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2020
    return-object v7

    .line 2007
    :cond_f9
    :try_start_f9
    const-string v0, "MusicListUtils"

    const-string v1, "getAlbumInfo: cursor.moveToFirst() FAIL"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_100
    .catchall {:try_start_f9 .. :try_end_100} :catchall_101

    goto :goto_bb

    .line 2013
    :catchall_101
    move-exception v0

    :goto_102
    if-eqz v6, :cond_107

    .line 2014
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_107
    throw v0

    .line 2010
    :cond_108
    :try_start_108
    const-string v0, "MusicListUtils"

    const-string v1, "getAlbumInfo: cursor==null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10f
    .catchall {:try_start_108 .. :try_end_10f} :catchall_101

    goto :goto_bb

    .line 2017
    :cond_110
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d1

    :cond_115
    iget-object v0, v7, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->title:Ljava/lang/String;

    goto :goto_df

    :cond_118
    iget-wide v3, v7, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->albumId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_ed

    .line 2013
    .end local v7    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .restart local v8    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    :catchall_11f
    move-exception v0

    move-object v7, v8

    .end local v8    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .restart local v7    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    goto :goto_102
.end method

.method public static getMusicListInfo(ILjava/lang/String;)Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    .registers 6
    .param p0, "list"    # I
    .param p1, "keyWord"    # Ljava/lang/String;

    .prologue
    .line 585
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getListType(I)I

    move-result v1

    sparse-switch v1, :sswitch_data_5e

    .line 593
    const-string v1, "MusicListUtils"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMusicListInfo > invalid list type : 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Did you miss something?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    const/4 v0, 0x0

    .line 598
    .local v0, "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    :goto_2a
    const-string v1, "MusicListUtils"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMusicListInfo > list type : 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " keyWord : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    return-object v0

    .line 587
    .end local v0    # "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    :sswitch_51
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$TabListInfo;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/util/ListUtils$TabListInfo;-><init>(I)V

    .line 588
    .restart local v0    # "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    goto :goto_2a

    .line 590
    .end local v0    # "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    :sswitch_57
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$TrackListInfo;

    invoke-direct {v0, p0, p1}, Lcom/samsung/musicplus/util/ListUtils$TrackListInfo;-><init>(ILjava/lang/String;)V

    .line 591
    .restart local v0    # "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    goto :goto_2a

    .line 585
    nop

    :sswitch_data_5e
    .sparse-switch
        0x10000 -> :sswitch_51
        0x20000 -> :sswitch_57
    .end sparse-switch
.end method

.method public static getMusicListInfoFromAudioId(IJ)Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    .registers 7
    .param p0, "list"    # I
    .param p1, "audioId"    # J

    .prologue
    .line 606
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getListType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_58

    .line 611
    const-string v1, "MusicListUtils"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMusicListInfoFromAudioId > invalid list type : 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Did you miss something?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    const/4 v0, 0x0

    .line 617
    .local v0, "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    :goto_2a
    const-string v1, "MusicListUtils"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMusicListInfoFromAudioId > list type : 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " keyWord : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    return-object v0

    .line 608
    .end local v0    # "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    :pswitch_51
    new-instance v0, Lcom/samsung/musicplus/util/ListUtils$TrackListInfo;

    invoke-direct {v0, p0, p1, p2}, Lcom/samsung/musicplus/util/ListUtils$TrackListInfo;-><init>(IJ)V

    .line 609
    .restart local v0    # "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    goto :goto_2a

    .line 606
    nop

    :pswitch_data_58
    .packed-switch 0x20000
        :pswitch_51
    .end packed-switch
.end method

.method private static final getPlaylistContentUri()Landroid/net/Uri;
    .registers 1

    sget-object v0, Lcom/sori/plus/PlaylistProvider;->PLAYLISTS:Landroid/net/Uri;

    return-object v0
.end method

.method public static final getPlaylistMembersContentUri(J)Landroid/net/Uri;
    .registers 4

    const-string v1, "external"

    invoke-static {p0, p1}, Lcom/sori/plus/PlaylistProvider;->members(J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static getPreDefinedList(I)I
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 235
    const v0, 0x3ffff

    and-int/2addr v0, p0

    return v0
.end method

.method public static getSongCountInList(Landroid/content/Context;Lcom/samsung/musicplus/util/ListUtils$QueryArgs;)I
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "args"    # Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .prologue
    const/4 v1, 0x0

    .line 1653
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    const-string v0, "count(*)"

    aput-object v0, v2, v1

    .line 1656
    .local v2, "cols":[Ljava/lang/String;
    const/4 v7, 0x0

    .line 1657
    .local v7, "songCount":I
    const/4 v6, 0x0

    .line 1659
    .local v6, "c":Landroid/database/Cursor;
    if-eqz p1, :cond_28

    .line 1660
    :try_start_c
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p1, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    iget-object v3, p1, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v4, p1, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 1662
    if-eqz v6, :cond_28

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 1663
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    move-result v7

    .line 1667
    :cond_28
    if-eqz v6, :cond_2d

    .line 1668
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 1671
    :cond_2d
    return v7

    .line 1667
    :catchall_2e
    move-exception v0

    if-eqz v6, :cond_34

    .line 1668
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_34
    throw v0
.end method

.method public static getSongListForCursor(Landroid/database/Cursor;)[J
    .registers 2
    .param p0, "c"    # Landroid/database/Cursor;

    .prologue
    .line 1699
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;Z)[J

    move-result-object v0

    return-object v0
.end method

.method private static getSongListForCursor(Landroid/database/Cursor;Z)[J
    .registers 15
    .param p0, "c"    # Landroid/database/Cursor;
    .param p1, "needLocalOnly"    # Z

    .prologue
    const/4 v12, 0x0

    .line 1709
    const-string v9, "MusicListUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getSongListForCursor "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1710
    if-nez p0, :cond_1e

    .line 1711
    sget-object v7, Lcom/samsung/musicplus/util/ListUtils;->sEmptyList:[J

    .line 1752
    :goto_1d
    return-object v7

    .line 1714
    :cond_1e
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v4

    .line 1715
    .local v4, "len":I
    if-nez v4, :cond_27

    .line 1716
    sget-object v7, Lcom/samsung/musicplus/util/ListUtils;->sEmptyList:[J

    goto :goto_1d

    .line 1718
    :cond_27
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1720
    const/4 v3, 0x0

    .line 1722
    .local v3, "index":I
    :try_start_2b
    const-string v9, "audio_id"

    invoke-interface {p0, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    :try_end_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2b .. :try_end_30} :catch_41

    move-result v3

    .line 1727
    :goto_31
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v9

    new-array v7, v9, [J

    .line 1728
    .local v7, "list":[J
    const/4 v5, 0x0

    .local v5, "length":I
    move v6, v5

    .line 1732
    .end local v5    # "length":I
    .local v6, "length":I
    :goto_39
    if-lt v6, v4, :cond_49

    move v5, v6

    .line 1741
    .end local v6    # "length":I
    .restart local v5    # "length":I
    :cond_3c
    if-nez v5, :cond_5f

    .line 1742
    sget-object v7, Lcom/samsung/musicplus/util/ListUtils;->sEmptyList:[J

    goto :goto_1d

    .line 1723
    .end local v5    # "length":I
    .end local v7    # "list":[J
    :catch_41
    move-exception v0

    .line 1724
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    const-string v9, "_id"

    invoke-interface {p0, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    goto :goto_31

    .line 1735
    .end local v0    # "ex":Ljava/lang/IllegalArgumentException;
    .restart local v6    # "length":I
    .restart local v7    # "list":[J
    :cond_49
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    .line 1736
    .local v1, "id":J
    const-wide/16 v9, 0x0

    cmp-long v9, v1, v9

    if-lez v9, :cond_73

    .line 1737
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "length":I
    .restart local v5    # "length":I
    aput-wide v1, v7, v6

    .line 1739
    :goto_57
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_3c

    move v6, v5

    .end local v5    # "length":I
    .restart local v6    # "length":I
    goto :goto_39

    .line 1745
    .end local v1    # "id":J
    .end local v6    # "length":I
    .restart local v5    # "length":I
    :cond_5f
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v9

    if-eq v5, v9, :cond_6b

    .line 1746
    new-array v8, v5, [J

    .line 1747
    .local v8, "temp":[J
    invoke-static {v7, v12, v8, v12, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1748
    move-object v7, v8

    .line 1751
    .end local v8    # "temp":[J
    :cond_6b
    const-string v9, "MusicListUtils"

    const-string v10, "getSongListForCursor end"

    invoke-static {v9, v10}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    .end local v5    # "length":I
    .restart local v1    # "id":J
    .restart local v6    # "length":I
    :cond_73
    move v5, v6

    .end local v6    # "length":I
    .restart local v5    # "length":I
    goto :goto_57
.end method

.method public static getSubTrackList(I)I
    .registers 3
    .param p0, "list"    # I

    .prologue
    .line 149
    const v0, -0xf0001

    and-int/2addr v0, p0

    const/high16 v1, 0x20000

    or-int/2addr v0, v1

    return v0
.end method

.method public static hasNoSongs(Landroid/content/Context;)Z
    .registers 11
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    .line 1628
    const/4 v8, 0x0

    .line 1629
    .local v8, "noSongs":Z
    new-instance v6, Lcom/samsung/musicplus/util/ListUtils$AllTrackQueryArgs;

    invoke-direct {v6}, Lcom/samsung/musicplus/util/ListUtils$AllTrackQueryArgs;-><init>()V

    .line 1630
    .local v6, "args":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    const-string v0, "count(*)"

    aput-object v0, v2, v1

    .line 1633
    .local v2, "cols":[Ljava/lang/String;
    const/4 v9, 0x0

    .line 1634
    .local v9, "songCount":I
    const/4 v7, 0x0

    .line 1636
    .local v7, "c":Landroid/database/Cursor;
    :try_start_10
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    iget-object v3, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v4, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 1638
    if-eqz v7, :cond_2c

    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1639
    const/4 v0, 0x0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_2b
    .catchall {:try_start_10 .. :try_end_2b} :catchall_35

    move-result v9

    .line 1642
    :cond_2c
    if-eqz v7, :cond_31

    .line 1643
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 1646
    :cond_31
    if-gtz v9, :cond_34

    .line 1647
    const/4 v8, 0x1

    .line 1649
    :cond_34
    return v8

    .line 1642
    :catchall_35
    move-exception v0

    if-eqz v7, :cond_3b

    .line 1643
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    :cond_3b
    throw v0
.end method

.method public static isCheckNoListItem(I)Z
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 260
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result p0

    .line 261
    const v0, 0x20002

    if-eq p0, v0, :cond_22

    const v0, 0x20003

    if-eq p0, v0, :cond_22

    const v0, 0x20006

    if-eq p0, v0, :cond_22

    const v0, 0x20008

    if-eq p0, v0, :cond_22

    const v0, 0x20009

    if-eq p0, v0, :cond_22

    const v0, 0x20007

    if-ne p0, v0, :cond_24

    .line 263
    :cond_22
    const/4 v0, 0x1

    .line 265
    :goto_23
    return v0

    :cond_24
    const/4 v0, 0x0

    goto :goto_23
.end method

.method public static isCurrentPlaylist(J)Z
    .registers 9
    .param p0, "plid"    # J

    .prologue
    .line 308
    const/4 v4, 0x0

    .line 310
    .local v4, "isCurrentPlaylist":Z
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v1

    .line 311
    .local v1, "currentPlayingTab":I
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getKey()Ljava/lang/String;

    move-result-object v0

    .line 313
    .local v0, "currentPlayingKeyWord":Ljava/lang/String;
    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v5

    const v6, 0x20004

    if-ne v5, v6, :cond_27

    if-eqz v0, :cond_27

    .line 314
    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 315
    .local v2, "currentPlaylistId":J
    cmp-long v5, p0, v2

    if-eqz v5, :cond_26

    const-wide/16 v5, -0xb

    cmp-long v5, v2, v5

    if-nez v5, :cond_27

    .line 316
    :cond_26
    const/4 v4, 0x1

    .line 319
    .end local v2    # "currentPlaylistId":J
    :cond_27
    return v4
.end method

.method public static isDefaultMusicContent(I)Z
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 246
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result p0

    .line 247
    const/4 v0, -0x1

    if-ne p0, v0, :cond_9

    .line 248
    const/4 v0, 0x0

    .line 250
    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x1

    goto :goto_8
.end method

.method public static isDisabledItem(I)Z
    .registers 5
    .param p0, "list"    # I

    .prologue
    .line 1527
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->isFixedList(I)Z

    move-result v0

    if-nez v0, :cond_d

    int-to-long v0, p0

    const-wide/16 v2, -0xb

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 1528
    :cond_d
    const/4 v0, 0x1

    .line 1530
    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method public static isEasyMode(I)Z
    .registers 2
    .param p0, "list"    # I

    .prologue
    .line 177
    const/4 v0, 0x0

    return v0
.end method

.method private static isFavoritePlaylistTrack(Ljava/lang/String;)Z
    .registers 6
    .param p0, "keyWord"    # Ljava/lang/String;

    .prologue
    .line 297
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_7} :catch_10

    move-result-wide v1

    .line 302
    .local v1, "id":J
    :goto_8
    const-wide/16 v3, -0xb

    cmp-long v3, v1, v3

    if-nez v3, :cond_17

    const/4 v3, 0x1

    :goto_f
    return v3

    .line 298
    .end local v1    # "id":J
    :catch_10
    move-exception v0

    .line 299
    .local v0, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 300
    const-wide/16 v1, -0x1

    .restart local v1    # "id":J
    goto :goto_8

    .line 302
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_17
    const/4 v3, 0x0

    goto :goto_f
.end method

.method public static isFixedList(I)Z
    .registers 3
    .param p0, "list"    # I

    .prologue
    .line 1512
    const/4 v0, 0x0

    .line 1513
    .local v0, "isFixed":Z
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getListContentType(I)I

    move-result v1

    packed-switch v1, :pswitch_data_e

    .line 1523
    :goto_8
    :pswitch_8
    return v0

    .line 1515
    :pswitch_9
    const/4 v0, 0x1

    .line 1516
    goto :goto_8

    .line 1518
    :pswitch_b
    const/4 v0, 0x1

    .line 1519
    goto :goto_8

    .line 1513
    nop

    :pswitch_data_e
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_b
    .end packed-switch
.end method

.method public static isGridType(I)Z
    .registers 3
    .param p0, "list"    # I

    .prologue
    const/high16 v1, 0x40000

    .line 165
    and-int v0, p0, v1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public static isPlaylistTabContent(I)Z
    .registers 3
    .param p0, "list"    # I

    .prologue
    .line 323
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getListContentType(I)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method public static isSupportDownloadList(I)Z
    .registers 2
    .param p0, "listContent"    # I

    .prologue
    .line 181
    packed-switch p0, :pswitch_data_8

    .line 188
    :pswitch_3
    const/4 v0, 0x0

    :goto_4
    return v0

    .line 186
    :pswitch_5
    const/4 v0, 0x1

    goto :goto_4

    .line 181
    nop

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method public static isTab(I)Z
    .registers 3
    .param p0, "list"    # I

    .prologue
    .line 169
    const/high16 v0, 0x30000

    and-int/2addr v0, p0

    const/high16 v1, 0x10000

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x0

    goto :goto_8
.end method

.method public static isTrack(I)Z
    .registers 3
    .param p0, "list"    # I

    .prologue
    .line 173
    const/high16 v0, 0x30000

    and-int/2addr v0, p0

    const/high16 v1, 0x20000

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x0

    goto :goto_8
.end method

.method public static isUserMadePlayList(J)Z
    .registers 4
    .param p0, "plid"    # J

    .prologue
    .line 275
    const-wide/16 v0, -0xb

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1a

    const-wide/16 v0, -0xc

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1a

    const-wide/16 v0, -0xd

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1a

    const-wide/16 v0, -0xe

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1a

    .line 277
    const/4 v0, 0x1

    .line 279
    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method public static isUserPlaylistTrack(ILjava/lang/String;)Z
    .registers 6
    .param p0, "list"    # I
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 284
    :try_start_1
    invoke-static {p0}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v2

    const v3, 0x20004

    if-ne v2, v3, :cond_1b

    if-eqz p1, :cond_1b

    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/samsung/musicplus/util/ListUtils;->isUserMadePlayList(J)Z
    :try_end_17
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_17} :catch_1c

    move-result v2

    if-eqz v2, :cond_1b

    .line 286
    const/4 v1, 0x1

    .line 291
    :cond_1b
    :goto_1b
    return v1

    .line 288
    :catch_1c
    move-exception v0

    .line 289
    .local v0, "e":Ljava/lang/NumberFormatException;
    goto :goto_1b
.end method
