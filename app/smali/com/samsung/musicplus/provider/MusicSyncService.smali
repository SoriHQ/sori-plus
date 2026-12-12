.class public Lcom/samsung/musicplus/provider/MusicSyncService;
.super Landroid/app/Service;
.source "MusicSyncService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/provider/MusicSyncService$1;,
        Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;
    }
.end annotation


# static fields
.field public static final ARGS_SCAN_TYPE:Ljava/lang/String; = "scan_type"

.field public static final EVENT_NONE:I = 0x0

.field public static final EVENT_SYNC_AUDIO_ALL_PLAYLISTS:I = 0x2

.field public static final EVENT_SYNC_AUDIO_PLAYLISTS_FILES:I = 0x1

.field public static final EVENT_SYNC_MEDIASCANNER_FINISHED:I = 0x5

.field public static final EVENT_SYNC_MOUNDTED_SDCARD:I = 0x4

.field public static final EVENT_SYNC_SHUTDOWN:I = 0x6

.field public static final EVENT_SYNC_UNMOUNDTED_SDCARD:I = 0x3

.field private static final EXTERNAL_STORAGE_PATH:Ljava/lang/String; = "/storage/extSdCard"

.field public static final QUICK_LIST_NAME:Ljava/lang/String; = "Quick list"

.field private static final SYNC_CANCELED:I = -0x1

.field private static final SYNC_COMPLETED:I = 0x0

.field private static final TAG:Ljava/lang/String; = "MusicSyncService"

.field private static sIsShutdown:Z


# instance fields
.field private final PER_UPDATE_MAX_COUNT:I

.field private SUPPORT_PLAYLIST_FORMAT:Ljava/lang/String;

.field private mAfterMountedEvent:Z

.field private mPendingSyncAllPlayList:Z

.field private volatile mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

.field private volatile mServiceLooper:Landroid/os/Looper;

.field private mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 69
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/musicplus/provider/MusicSyncService;->sIsShutdown:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 25
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 35
    const/16 v0, 0x1f4

    iput v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->PER_UPDATE_MAX_COUNT:I

    .line 37
    iput-boolean v1, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mPendingSyncAllPlayList:Z

    .line 65
    iput-boolean v1, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mAfterMountedEvent:Z

    .line 788
    const-string v0, "_data like \'%m3u\' or _data like \'%pla\' or _data like \'%wpl\'"

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->SUPPORT_PLAYLIST_FORMAT:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/provider/MusicSyncService;I)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/provider/MusicSyncService;
    .param p1, "x1"    # I

    .prologue
    .line 25
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/provider/MusicSyncService;->sync(I)V

    return-void
.end method

.method private deleteOrUpdate(Lcom/samsung/musicplus/provider/MediaDeleter;Lcom/samsung/musicplus/provider/MediaInserter;IIJJII)V
    .registers 19
    .param p1, "deleter"    # Lcom/samsung/musicplus/provider/MediaDeleter;
    .param p2, "updater"    # Lcom/samsung/musicplus/provider/MediaInserter;
    .param p3, "num"    # I
    .param p4, "index"    # I
    .param p5, "srcId"    # J
    .param p7, "mediaId"    # J
    .param p9, "media_type"    # I
    .param p10, "event"    # I

    .prologue
    .line 453
    const/4 v7, 0x0

    .line 455
    .local v7, "c":Landroid/database/Cursor;
    :try_start_1
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 456
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v2, 0x0

    .line 457
    .local v2, "columns":[Ljava/lang/String;
    sget-boolean v1, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v1, :cond_3b

    .line 458
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->MEDIA_COLUMNS_FOR_SYNC_PINYIN:[Ljava/lang/String;

    .line 462
    :goto_c
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v7

    .line 468
    if-eqz v7, :cond_30

    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-nez v1, :cond_35

    .line 470
    :cond_30
    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, v1, p5, p6}, Lcom/samsung/musicplus/provider/MediaDeleter;->delete(Landroid/net/Uri;J)V
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_3e

    .line 496
    :cond_35
    if-eqz v7, :cond_3a

    .line 497
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 500
    :cond_3a
    return-void

    .line 460
    :cond_3b
    :try_start_3b
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->MEDIA_COLUMNS_FOR_SYNC:[Ljava/lang/String;
    :try_end_3d
    .catchall {:try_start_3b .. :try_end_3d} :catchall_3e

    goto :goto_c

    .line 496
    .end local v0    # "cr":Landroid/content/ContentResolver;
    .end local v2    # "columns":[Ljava/lang/String;
    :catchall_3e
    move-exception v1

    if-eqz v7, :cond_44

    .line 497
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    :cond_44
    throw v1
.end method

.method private processPlayLists(I)V
    .registers 5
    .param p1, "event"    # I

    .prologue
    const/4 v2, 0x0

    .line 148
    packed-switch p1, :pswitch_data_2e

    .line 171
    :goto_4
    :pswitch_4
    return-void

    .line 150
    :pswitch_5
    const-string v0, "MusicSyncService"

    const-string v1, "sync all playlists and songs from Media Provider"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncAllPlaylists()V

    goto :goto_4

    .line 161
    :pswitch_10
    iget-boolean v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mAfterMountedEvent:Z

    if-eqz v0, :cond_22

    .line 162
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mAfterMountedEvent:Z

    .line 163
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {}, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists$Members;->getContentCacheUri()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1, v2, v2}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 166
    :cond_22
    const-string v0, "MusicSyncService"

    const-string v1, "sync only playlist files from Media Provider"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncPlaylistsFiles()V

    goto :goto_4

    .line 148
    nop

    :pswitch_data_2e
    .packed-switch 0x2
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_10
    .end packed-switch
.end method

.method private sync(I)V
    .registers 11
    .param p1, "event"    # I

    .prologue
    return-void

    .line 72
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 73
    const/4 v8, 0x0

    .line 75
    .local v8, "result":I
    const/4 v0, 0x3

    if-ne p1, v0, :cond_49

    .line 76
    :try_start_9
    sget-boolean v0, Lcom/samsung/musicplus/provider/MusicSyncService;->sIsShutdown:Z

    if-eqz v0, :cond_24

    .line 77
    const-string v0, "MusicSyncService"

    const-string v1, "during shutdown, so in this case, ignore this event"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_38

    .line 137
    :cond_14
    :goto_14
    invoke-static {}, Lcom/samsung/musicplus/provider/MusicProvider;->cleanHashTable()V

    .line 142
    const-string v0, "MusicSyncService"

    const-string v1, "sync() ended"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 145
    return-void

    .line 79
    :cond_24
    :try_start_24
    const-string v0, "MusicSyncService"

    const-string v1, "unmount sd card, so delete all of songs at SD card."

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "_data LIKE \'/storage/extSdCard/%\'"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_24 .. :try_end_37} :catchall_38

    goto :goto_14

    .line 137
    :catchall_38
    move-exception v0

    invoke-static {}, Lcom/samsung/musicplus/provider/MusicProvider;->cleanHashTable()V

    .line 142
    const-string v1, "MusicSyncService"

    const-string v2, "sync() ended"

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v1, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    throw v0

    .line 91
    :cond_49
    const/4 v6, 0x0

    .line 92
    .local v6, "c":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 94
    .local v7, "count":I
    :try_start_4b
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "count(*)"

    aput-object v4, v2, v3

    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents;->DEFAULT_SONGS_SELECTION:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 98
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    .line 99
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_6c
    .catchall {:try_start_4b .. :try_end_6c} :catchall_98

    move-result v7

    .line 101
    if-eqz v6, :cond_73

    .line 102
    :try_start_6f
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 103
    const/4 v6, 0x0

    .line 108
    :cond_73
    if-eqz v7, :cond_a0

    .line 109
    const-string v0, "MusicSyncService"

    const-string v1, "sync insert, delte, update from Media Provider"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncInsert()V

    .line 111
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncDeleteOrUpdate(I)I

    move-result v8

    .line 117
    :goto_83
    if-nez v8, :cond_14

    .line 119
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncAlbumArtTable()V

    .line 122
    iget-boolean v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mPendingSyncAllPlayList:Z

    if-eqz v0, :cond_14

    .line 127
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->removeMessages(I)V

    .line 128
    const/4 p1, 0x2

    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mPendingSyncAllPlayList:Z

    goto/16 :goto_14

    .line 101
    :catchall_98
    move-exception v0

    if-eqz v6, :cond_9f

    .line 102
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 103
    const/4 v6, 0x0

    :cond_9f
    throw v0

    .line 113
    :cond_a0
    const-string v0, "MusicSyncService"

    const-string v1, "init sync from Media Provider"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-direct {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncAudio()V
    :try_end_aa
    .catchall {:try_start_6f .. :try_end_aa} :catchall_38

    goto :goto_83
.end method

.method private syncAddedFiles(J)V
    .registers 6
    .param p1, "maxId"    # J

    .prologue
    .line 823
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->SUPPORT_PLAYLIST_FORMAT:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " AND "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_id > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 824
    .local v0, "where":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncPlaylists(Ljava/lang/String;)V

    .line 825
    return-void
.end method

.method private syncAlbumArtTable()V
    .registers 15

    .prologue
    const/4 v13, 0x1

    const/4 v12, 0x0

    const/4 v5, 0x0

    .line 272
    const-string v3, "MusicSyncService"

    const-string v4, "syncAlbumArtTable()"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    sget-object v1, Landroid/provider/MediaStore$Audio$Albums;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 275
    .local v1, "srcUri":Landroid/net/Uri;
    const/4 v3, 0x2

    new-array v2, v3, [Ljava/lang/String;

    const-string v3, "_id"

    aput-object v3, v2, v12

    const-string v3, "album_art"

    aput-object v3, v2, v13

    .line 278
    .local v2, "columns":[Ljava/lang/String;
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 280
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$AlbumArt;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, v3, v5, v5}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 282
    const/4 v6, 0x0

    .line 283
    .local v6, "c":Landroid/database/Cursor;
    const/4 v9, 0x0

    .line 285
    .local v9, "srcCount":I
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_29
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 286
    if-nez v6, :cond_3d

    .line 287
    const-string v3, "MusicSyncService"

    const-string v4, "c == null so cancel sync Album Art Table"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_36
    .catchall {:try_start_29 .. :try_end_36} :catchall_7f

    .line 311
    if-eqz v6, :cond_3c

    .line 312
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 313
    const/4 v6, 0x0

    .line 317
    :cond_3c
    :goto_3c
    return-void

    .line 290
    :cond_3d
    :try_start_3d
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v9

    .line 292
    if-eqz v9, :cond_78

    .line 295
    new-instance v8, Lcom/samsung/musicplus/provider/MediaInserter;

    const/16 v3, 0x1f4

    invoke-direct {v8, v0, v3}, Lcom/samsung/musicplus/provider/MediaInserter;-><init>(Landroid/content/ContentResolver;I)V

    .line 297
    .local v8, "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_4b
    if-ge v7, v9, :cond_75

    .line 298
    invoke-interface {v6, v7}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 299
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    .line 300
    .local v11, "value":Landroid/content/ContentValues;
    const-string v3, "album_id"

    const/4 v4, 0x0

    invoke-interface {v6, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v11, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 301
    const-string v3, "album_art"

    const/4 v4, 0x1

    invoke-interface {v6, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    sget-object v10, Lcom/samsung/musicplus/provider/MusicContents$Audio$AlbumArt;->CONTENT_URI:Landroid/net/Uri;

    .line 304
    .local v10, "uri":Landroid/net/Uri;
    invoke-virtual {v8, v10, v11}, Lcom/samsung/musicplus/provider/MediaInserter;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)V

    .line 297
    add-int/lit8 v7, v7, 0x1

    goto :goto_4b

    .line 307
    .end local v10    # "uri":Landroid/net/Uri;
    .end local v11    # "value":Landroid/content/ContentValues;
    :cond_75
    invoke-virtual {v8}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V
    :try_end_78
    .catchall {:try_start_3d .. :try_end_78} :catchall_7f

    .line 311
    .end local v7    # "i":I
    .end local v8    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    :cond_78
    if-eqz v6, :cond_3c

    .line 312
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 313
    const/4 v6, 0x0

    goto :goto_3c

    .line 311
    :catchall_7f
    move-exception v3

    if-eqz v6, :cond_86

    .line 312
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 313
    const/4 v6, 0x0

    :cond_86
    throw v3
.end method

.method private syncAllPlaylists()V
    .registers 2

    .prologue
    .line 594
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncPlaylists(Ljava/lang/String;)V

    .line 595
    return-void
.end method

.method private syncAudio()V
    .registers 13

    .prologue
    .line 320
    const-string v4, "MusicSyncService"

    const-string v5, "syncAudio()"

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 324
    .local v1, "srcUri":Landroid/net/Uri;
    const/4 v2, 0x0

    .line 325
    .local v2, "columns":[Ljava/lang/String;
    sget-boolean v4, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v4, :cond_5a

    .line 326
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->MEDIA_COLUMNS_FOR_SYNC_PINYIN:[Ljava/lang/String;

    .line 330
    :goto_10
    const-string v3, "is_music = 1"

    .line 331
    .local v3, "selection":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 332
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v6, 0x0

    .line 334
    .local v6, "c":Landroid/database/Cursor;
    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_1d
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 335
    if-eqz v6, :cond_60

    .line 336
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v9

    .line 338
    .local v9, "srcCount":I
    const-string v4, "MusicSyncService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "syncAudio(). count - "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    if-eqz v9, :cond_60

    .line 343
    new-instance v8, Lcom/samsung/musicplus/provider/MediaInserter;

    const/16 v4, 0x1f4

    invoke-direct {v8, v0, v4}, Lcom/samsung/musicplus/provider/MediaInserter;-><init>(Landroid/content/ContentResolver;I)V

    .line 345
    .local v8, "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_49
    if-ge v7, v9, :cond_5d

    .line 346
    invoke-interface {v6, v7}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 347
    invoke-static {v6}, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->makeContentValue(Landroid/database/Cursor;)Landroid/content/ContentValues;

    move-result-object v10

    .line 348
    .local v10, "values":Landroid/content/ContentValues;
    sget-object v4, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v8, v4, v10}, Lcom/samsung/musicplus/provider/MediaInserter;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)V
    :try_end_57
    .catchall {:try_start_1d .. :try_end_57} :catchall_67

    .line 345
    add-int/lit8 v7, v7, 0x1

    goto :goto_49

    .line 328
    .end local v0    # "cr":Landroid/content/ContentResolver;
    .end local v3    # "selection":Ljava/lang/String;
    .end local v6    # "c":Landroid/database/Cursor;
    .end local v7    # "i":I
    .end local v8    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    .end local v9    # "srcCount":I
    .end local v10    # "values":Landroid/content/ContentValues;
    :cond_5a
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->MEDIA_COLUMNS_FOR_SYNC:[Ljava/lang/String;

    goto :goto_10

    .line 351
    .restart local v0    # "cr":Landroid/content/ContentResolver;
    .restart local v3    # "selection":Ljava/lang/String;
    .restart local v6    # "c":Landroid/database/Cursor;
    .restart local v7    # "i":I
    .restart local v8    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    .restart local v9    # "srcCount":I
    :cond_5d
    :try_start_5d
    invoke-virtual {v8}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_67

    .line 356
    .end local v7    # "i":I
    .end local v8    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    .end local v9    # "srcCount":I
    :cond_60
    if-eqz v6, :cond_66

    .line 357
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 358
    const/4 v6, 0x0

    .line 362
    :cond_66
    return-void

    .line 356
    :catchall_67
    move-exception v4

    if-eqz v6, :cond_6e

    .line 357
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 358
    const/4 v6, 0x0

    :cond_6e
    throw v4
.end method

.method private syncDeleteOrUpdate(I)I
    .registers 23
    .param p1, "event"    # I

    .prologue
    .line 371
    const-string v2, "MusicSyncService"

    const-string v5, "syncDeleteOrUpdate()"

    invoke-static {v2, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    const/4 v6, 0x0

    .line 374
    .local v6, "selectionArgs":[Ljava/lang/String;
    const-wide/16 v12, 0x0

    .line 375
    .local v12, "lastId":J
    const-wide/16 v14, 0x0

    .line 376
    .local v14, "_id":J
    const/16 v16, 0x0

    .line 377
    .local v16, "mediaType":I
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    const-string v5, "limit"

    const-string v7, "1000"

    invoke-virtual {v2, v5, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    .line 380
    .local v3, "limitUri":Landroid/net/Uri;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v19

    .line 381
    .local v19, "cr":Landroid/content/ContentResolver;
    new-instance v20, Lcom/samsung/musicplus/provider/MediaDeleter;

    const/16 v2, 0x1f4

    move-object/from16 v0, v20

    move-object/from16 v1, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/provider/MediaDeleter;-><init>(Landroid/content/ContentResolver;I)V

    .line 382
    .local v20, "deleter":Lcom/samsung/musicplus/provider/MediaDeleter;
    new-instance v9, Lcom/samsung/musicplus/provider/MediaInserter;

    const/16 v2, 0x1f4

    move-object/from16 v0, v19

    invoke-direct {v9, v0, v2}, Lcom/samsung/musicplus/provider/MediaInserter;-><init>(Landroid/content/ContentResolver;I)V

    .line 384
    .local v9, "updater":Lcom/samsung/musicplus/provider/MediaInserter;
    const/4 v2, 0x3

    new-array v4, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v5, "source_id"

    aput-object v5, v4, v2

    const/4 v2, 0x1

    const-string v5, "_id"

    aput-object v5, v4, v2

    const/4 v2, 0x2

    const-string v5, "media_type"

    aput-object v5, v4, v2

    .line 389
    .local v4, "columns":[Ljava/lang/String;
    :cond_4e
    :goto_4e
    const/16 v18, 0x0

    .line 392
    .local v18, "c":Landroid/database/Cursor;
    :try_start_50
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/samsung/musicplus/provider/MusicContents;->DEFAULT_SONGS_SELECTION:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " AND "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "source_id"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " > "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "source_id"

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    :try_end_7f
    .catchall {:try_start_50 .. :try_end_7f} :catchall_117

    move-result-object v18

    .line 399
    if-nez v18, :cond_93

    .line 428
    if-eqz v18, :cond_87

    .line 429
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    .line 434
    :cond_87
    :goto_87
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/provider/MediaDeleter;->flush(Landroid/net/Uri;)V

    .line 435
    invoke-virtual {v9}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V

    .line 437
    const/4 v2, 0x0

    :cond_92
    :goto_92
    return v2

    .line 403
    :cond_93
    :try_start_93
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->getCount()I
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_117

    move-result v10

    .line 404
    .local v10, "num":I
    if-nez v10, :cond_9f

    .line 428
    if-eqz v18, :cond_87

    .line 429
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    goto :goto_87

    .line 407
    :cond_9f
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_a0
    if-ge v11, v10, :cond_110

    .line 408
    :try_start_a2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->hasMessages(I)Z

    move-result v2

    if-nez v2, :cond_b8

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    const/4 v5, 0x3

    invoke-virtual {v2, v5}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_d5

    .line 412
    :cond_b8
    const-string v2, "MusicSyncService"

    const-string v5, "pending queue have same sync event. so cancel current syncing task"

    invoke-static {v2, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/provider/MediaDeleter;->flush(Landroid/net/Uri;)V

    .line 415
    invoke-virtual {v9}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V

    .line 416
    if-eqz v18, :cond_ce

    .line 417
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V
    :try_end_ce
    .catchall {:try_start_a2 .. :try_end_ce} :catchall_117

    .line 419
    :cond_ce
    const/4 v2, -0x1

    .line 428
    if-eqz v18, :cond_92

    .line 429
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    goto :goto_92

    .line 421
    :cond_d5
    :try_start_d5
    move-object/from16 v0, v18

    invoke-interface {v0, v11}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 422
    const-string v2, "source_id"

    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 423
    const-string v2, "_id"

    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 424
    const-string v2, "media_type"

    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    move-object/from16 v7, p0

    move-object/from16 v8, v20

    move/from16 v17, p1

    .line 425
    invoke-direct/range {v7 .. v17}, Lcom/samsung/musicplus/provider/MusicSyncService;->deleteOrUpdate(Lcom/samsung/musicplus/provider/MediaDeleter;Lcom/samsung/musicplus/provider/MediaInserter;IIJJII)V
    :try_end_10d
    .catchall {:try_start_d5 .. :try_end_10d} :catchall_117

    .line 407
    add-int/lit8 v11, v11, 0x1

    goto :goto_a0

    .line 428
    :cond_110
    if-eqz v18, :cond_4e

    .line 429
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    goto/16 :goto_4e

    .line 428
    .end local v10    # "num":I
    .end local v11    # "i":I
    :catchall_117
    move-exception v2

    if-eqz v18, :cond_11d

    .line 429
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    :cond_11d
    throw v2
.end method

.method private syncFavoriteList(J)V
    .registers 22
    .param p1, "_id"    # J

    .prologue
    .line 734
    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v5, "audio_id"

    aput-object v5, v4, v3

    const/4 v3, 0x1

    const-string v5, "is_music"

    aput-object v5, v4, v3

    .line 744
    .local v4, "Col":[Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 745
    .local v2, "cr":Landroid/content/ContentResolver;
    const/4 v11, 0x0

    .line 747
    .local v11, "c":Landroid/database/Cursor;
    :try_start_16
    const-string v3, "external"

    move-wide/from16 v0, p1

    invoke-static {v3, v0, v1}, Landroid/provider/MediaStore$Audio$Playlists$Members;->getContentUri(Ljava/lang/String;J)Landroid/net/Uri;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    :try_end_25
    .catchall {:try_start_16 .. :try_end_25} :catchall_85

    move-result-object v11

    .line 749
    if-nez v11, :cond_2f

    .line 781
    if-eqz v11, :cond_2e

    .line 782
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 783
    const/4 v11, 0x0

    .line 786
    :cond_2e
    :goto_2e
    return-void

    .line 753
    :cond_2f
    :try_start_2f
    invoke-interface {v11}, Landroid/database/Cursor;->getCount()I
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_85

    move-result v12

    .line 754
    .local v12, "count":I
    if-nez v12, :cond_3c

    .line 781
    if-eqz v11, :cond_2e

    .line 782
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 783
    const/4 v11, 0x0

    goto :goto_2e

    .line 758
    :cond_3c
    const-wide/16 v15, 0x0

    .line 760
    .local v15, "src_audioId":J
    :try_start_3e
    const-string v3, "audio_id"

    invoke-interface {v11, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 762
    .local v14, "src_Idx":I
    new-instance v18, Ljava/lang/StringBuilder;

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuilder;-><init>()V

    .line 763
    .local v18, "where":Ljava/lang/StringBuilder;
    const-string v3, "_id IN ("

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 764
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_51
    if-ge v13, v12, :cond_8d

    .line 765
    invoke-interface {v11, v13}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 766
    invoke-interface {v11, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 768
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->sAudioMapSyncTable:Ljava/util/HashMap;

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 769
    .local v9, "audioId":J
    move-object/from16 v0, v18

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 770
    add-int/lit8 v3, v12, -0x1

    if-eq v13, v3, :cond_7d

    .line 771
    const-string v3, ","

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 764
    :goto_7a
    add-int/lit8 v13, v13, 0x1

    goto :goto_51

    .line 773
    :cond_7d
    const-string v3, ")"

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_84
    .catchall {:try_start_3e .. :try_end_84} :catchall_85

    goto :goto_7a

    .line 781
    .end local v9    # "audioId":J
    .end local v12    # "count":I
    .end local v13    # "i":I
    .end local v14    # "src_Idx":I
    .end local v15    # "src_audioId":J
    .end local v18    # "where":Ljava/lang/StringBuilder;
    :catchall_85
    move-exception v3

    if-eqz v11, :cond_8c

    .line 782
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 783
    const/4 v11, 0x0

    :cond_8c
    throw v3

    .line 777
    .restart local v12    # "count":I
    .restart local v13    # "i":I
    .restart local v14    # "src_Idx":I
    .restart local v15    # "src_audioId":J
    .restart local v18    # "where":Ljava/lang/StringBuilder;
    :cond_8d
    :try_start_8d
    new-instance v17, Landroid/content/ContentValues;

    invoke-direct/range {v17 .. v17}, Landroid/content/ContentValues;-><init>()V

    .line 778
    .local v17, "values":Landroid/content/ContentValues;
    const-string v3, "is_favorite"

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v0, v17

    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 779
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    move-object/from16 v0, v17

    invoke-static {v2, v3, v0, v5, v6}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_aa
    .catchall {:try_start_8d .. :try_end_aa} :catchall_85

    .line 781
    if-eqz v11, :cond_2e

    .line 782
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 783
    const/4 v11, 0x0

    goto/16 :goto_2e
.end method

.method private syncInsert()V
    .registers 16

    .prologue
    .line 509
    const-string v3, "MusicSyncService"

    const-string v4, "syncInsert()"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    const/4 v7, 0x0

    .line 512
    .local v7, "c":Landroid/database/Cursor;
    const-wide/16 v10, 0x0

    .line 515
    .local v10, "maxId":J
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    const-string v4, "limit"

    const-string v5, "1"

    invoke-virtual {v3, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 518
    .local v1, "limitUri":Landroid/net/Uri;
    :try_start_1c
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v3, 0x1

    new-array v2, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "source_id"

    aput-object v4, v2, v3

    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents;->DEFAULT_SONGS_SELECTION:Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "source_id DESC"

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v7

    .line 521
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-eqz v3, :cond_40

    .line 522
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    .line 523
    const/4 v3, 0x0

    invoke-interface {v7, v3}, Landroid/database/Cursor;->getLong(I)J
    :try_end_3f
    .catchall {:try_start_1c .. :try_end_3f} :catchall_ae

    move-result-wide v10

    .line 527
    :cond_40
    if-eqz v7, :cond_46

    .line 528
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 529
    const/4 v7, 0x0

    .line 533
    :cond_46
    sget-object v3, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    const-string v4, "limit"

    const-string v5, "1000"

    invoke-virtual {v3, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 536
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 537
    .local v0, "cr":Landroid/content/ContentResolver;
    new-instance v12, Lcom/samsung/musicplus/provider/MediaInserter;

    const/16 v3, 0x1f4

    invoke-direct {v12, v0, v3}, Lcom/samsung/musicplus/provider/MediaInserter;-><init>(Landroid/content/ContentResolver;I)V

    .line 539
    .local v12, "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    const-string v3, "MusicSyncService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "syncInsert(). max source_id = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    :cond_7f
    :goto_7f
    const/4 v2, 0x0

    .line 544
    .local v2, "columns":[Ljava/lang/String;
    sget-boolean v3, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    if-eqz v3, :cond_b6

    .line 545
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->MEDIA_COLUMNS_FOR_SYNC_PINYIN:[Ljava/lang/String;

    .line 550
    :goto_86
    :try_start_86
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "is_music = 1  AND _id>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "_id"

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    :try_end_a0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_86 .. :try_end_a0} :catch_108
    .catchall {:try_start_86 .. :try_end_a0} :catchall_12d

    move-result-object v7

    .line 552
    if-nez v7, :cond_b9

    .line 579
    if-eqz v7, :cond_a9

    .line 580
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 581
    const/4 v7, 0x0

    .line 588
    :cond_a9
    :goto_a9
    invoke-virtual {v12}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V

    .line 589
    const/4 v12, 0x0

    .line 591
    return-void

    .line 527
    .end local v0    # "cr":Landroid/content/ContentResolver;
    .end local v2    # "columns":[Ljava/lang/String;
    .end local v12    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    :catchall_ae
    move-exception v3

    if-eqz v7, :cond_b5

    .line 528
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 529
    const/4 v7, 0x0

    :cond_b5
    throw v3

    .line 547
    .restart local v0    # "cr":Landroid/content/ContentResolver;
    .restart local v2    # "columns":[Ljava/lang/String;
    .restart local v12    # "mediaInserter":Lcom/samsung/musicplus/provider/MediaInserter;
    :cond_b6
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->MEDIA_COLUMNS_FOR_SYNC:[Ljava/lang/String;

    goto :goto_86

    .line 556
    :cond_b9
    :try_start_b9
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v13

    .line 558
    .local v13, "num":I
    const-string v3, "MusicSyncService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "syncInsert(). num cnt of media provider  = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    if-nez v13, :cond_e4

    .line 561
    if-eqz v7, :cond_dd

    .line 562
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_dc
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_b9 .. :try_end_dc} :catch_108
    .catchall {:try_start_b9 .. :try_end_dc} :catchall_12d

    .line 563
    const/4 v7, 0x0

    .line 579
    :cond_dd
    if-eqz v7, :cond_a9

    .line 580
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 581
    const/4 v7, 0x0

    goto :goto_a9

    .line 568
    :cond_e4
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_e5
    if-ge v9, v13, :cond_100

    .line 569
    :try_start_e7
    invoke-interface {v7, v9}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 570
    const-string v3, "_id"

    invoke-interface {v7, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v7, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 571
    invoke-static {v7}, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->makeContentValue(Landroid/database/Cursor;)Landroid/content/ContentValues;

    move-result-object v14

    .line 572
    .local v14, "values":Landroid/content/ContentValues;
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$Media;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v12, v3, v14}, Lcom/samsung/musicplus/provider/MediaInserter;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)V
    :try_end_fd
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_e7 .. :try_end_fd} :catch_108
    .catchall {:try_start_e7 .. :try_end_fd} :catchall_12d

    .line 568
    add-int/lit8 v9, v9, 0x1

    goto :goto_e5

    .line 579
    .end local v14    # "values":Landroid/content/ContentValues;
    :cond_100
    if-eqz v7, :cond_7f

    .line 580
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 581
    const/4 v7, 0x0

    goto/16 :goto_7f

    .line 574
    .end local v9    # "i":I
    .end local v13    # "num":I
    :catch_108
    move-exception v8

    .line 575
    .local v8, "e":Landroid/database/sqlite/SQLiteException;
    :try_start_109
    const-string v3, "MusicSyncService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " sqlite works as abnormal during sync insert"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v8}, Landroid/database/sqlite/SQLiteException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_125
    .catchall {:try_start_109 .. :try_end_125} :catchall_12d

    .line 579
    if-eqz v7, :cond_a9

    .line 580
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 581
    const/4 v7, 0x0

    goto/16 :goto_a9

    .line 579
    .end local v8    # "e":Landroid/database/sqlite/SQLiteException;
    :catchall_12d
    move-exception v3

    if-eqz v7, :cond_134

    .line 580
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 581
    const/4 v7, 0x0

    :cond_134
    throw v3
.end method

.method private syncModifiedFiles(J)V
    .registers 24
    .param p1, "maxId"    # J

    .prologue
    .line 828
    const/4 v13, 0x0

    .line 830
    .local v13, "c":Landroid/database/Cursor;
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists;->CONTENT_URI:Landroid/net/Uri;

    const/4 v6, 0x3

    new-array v5, v6, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "_id"

    aput-object v7, v5, v6

    const/4 v6, 0x1

    const-string v7, "source_id"

    aput-object v7, v5, v6

    const/4 v6, 0x2

    const-string v7, "date_modified"

    aput-object v7, v5, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/samsung/musicplus/provider/MusicSyncService;->SUPPORT_PLAYLIST_FORMAT:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " AND "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_id <= "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, p1

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const-string v8, "source_id DESC"

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v13

    .line 839
    if-eqz v13, :cond_b6

    invoke-interface {v13}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_b6

    .line 840
    const/16 v17, 0x0

    .line 841
    .local v17, "src_C":Landroid/database/Cursor;
    const-wide/16 v18, 0x0

    .line 842
    .local v18, "src_id":J
    const-wide/16 v10, 0x0

    .line 843
    .local v10, "_id":J
    const/4 v14, 0x0

    .line 844
    .local v14, "date_modified":I
    const-string v3, "source_id"

    invoke-interface {v13, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v16

    .line 845
    .local v16, "srcId_idx":I
    const-string v3, "_id"

    invoke-interface {v13, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 846
    .local v12, "_id_idx":I
    const-string v3, "date_modified"

    invoke-interface {v13, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 848
    .local v15, "date_modified_idx":I
    const/4 v3, 0x1

    new-array v5, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "date_modified"

    aput-object v4, v5, v3
    :try_end_79
    .catchall {:try_start_1 .. :try_end_79} :catchall_f6

    .line 854
    .local v5, "columns":[Ljava/lang/String;
    :cond_79
    :try_start_79
    move/from16 v0, v16

    invoke-interface {v13, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v18

    .line 855
    invoke-interface {v13, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 856
    invoke-interface {v13, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 857
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "_id = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-wide/from16 v0, v18

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    :try_end_a8
    .catchall {:try_start_79 .. :try_end_a8} :catchall_127

    move-result-object v17

    .line 861
    if-nez v17, :cond_bc

    .line 887
    if-eqz v17, :cond_b0

    .line 888
    :try_start_ad
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->close()V

    .line 891
    :cond_b0
    :goto_b0
    invoke-interface {v13}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_b3
    .catchall {:try_start_ad .. :try_end_b3} :catchall_f6

    move-result v3

    if-nez v3, :cond_79

    .line 894
    .end local v5    # "columns":[Ljava/lang/String;
    .end local v10    # "_id":J
    .end local v12    # "_id_idx":I
    .end local v14    # "date_modified":I
    .end local v15    # "date_modified_idx":I
    .end local v16    # "srcId_idx":I
    .end local v17    # "src_C":Landroid/database/Cursor;
    .end local v18    # "src_id":J
    :cond_b6
    if-eqz v13, :cond_bb

    .line 895
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 898
    :cond_bb
    return-void

    .line 865
    .restart local v5    # "columns":[Ljava/lang/String;
    .restart local v10    # "_id":J
    .restart local v12    # "_id_idx":I
    .restart local v14    # "date_modified":I
    .restart local v15    # "date_modified_idx":I
    .restart local v16    # "srcId_idx":I
    .restart local v17    # "src_C":Landroid/database/Cursor;
    .restart local v18    # "src_id":J
    :cond_bc
    :try_start_bc
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-nez v3, :cond_fd

    .line 870
    invoke-static {v10, v11}, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists$Members;->getContentUri(J)Landroid/net/Uri;

    move-result-object v20

    .line 871
    .local v20, "uri":Landroid/net/Uri;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, v20

    invoke-static {v3, v0, v4, v6}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 872
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {}, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists;->getContentUri()Landroid/net/Uri;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "_id= "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v3, v4, v6, v7}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_f0
    .catchall {:try_start_bc .. :try_end_f0} :catchall_127

    .line 887
    .end local v20    # "uri":Landroid/net/Uri;
    :cond_f0
    :goto_f0
    if-eqz v17, :cond_b0

    .line 888
    :try_start_f2
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->close()V
    :try_end_f5
    .catchall {:try_start_f2 .. :try_end_f5} :catchall_f6

    goto :goto_b0

    .line 894
    .end local v5    # "columns":[Ljava/lang/String;
    .end local v10    # "_id":J
    .end local v12    # "_id_idx":I
    .end local v14    # "date_modified":I
    .end local v15    # "date_modified_idx":I
    .end local v16    # "srcId_idx":I
    .end local v17    # "src_C":Landroid/database/Cursor;
    .end local v18    # "src_id":J
    :catchall_f6
    move-exception v3

    if-eqz v13, :cond_fc

    .line 895
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    :cond_fc
    throw v3

    .line 876
    .restart local v5    # "columns":[Ljava/lang/String;
    .restart local v10    # "_id":J
    .restart local v12    # "_id_idx":I
    .restart local v14    # "date_modified":I
    .restart local v15    # "date_modified_idx":I
    .restart local v16    # "srcId_idx":I
    .restart local v17    # "src_C":Landroid/database/Cursor;
    .restart local v18    # "src_id":J
    :cond_fd
    :try_start_fd
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->moveToFirst()Z

    .line 877
    const/4 v3, 0x0

    move-object/from16 v0, v17

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    if-eq v3, v14, :cond_f0

    .line 878
    invoke-static {v10, v11}, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists$Members;->getContentUri(J)Landroid/net/Uri;

    move-result-object v20

    .line 879
    .restart local v20    # "uri":Landroid/net/Uri;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, v20

    invoke-static {v3, v0, v4, v6}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 880
    const/16 v3, 0x456

    move-wide/from16 v0, v18

    invoke-static {v3, v0, v1, v10, v11}, Lcom/samsung/musicplus/provider/MusicProvider;->makeHashTable(IJJ)V

    .line 882
    move-object/from16 v0, p0

    move-wide/from16 v1, v18

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncPlaylistMembers(J)V
    :try_end_126
    .catchall {:try_start_fd .. :try_end_126} :catchall_127

    goto :goto_f0

    .line 887
    .end local v20    # "uri":Landroid/net/Uri;
    :catchall_127
    move-exception v3

    if-eqz v17, :cond_12d

    .line 888
    :try_start_12a
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->close()V

    :cond_12d
    throw v3
    :try_end_12e
    .catchall {:try_start_12a .. :try_end_12e} :catchall_f6
.end method

.method private syncPlaylistMembers(J)V
    .registers 26
    .param p1, "src_playlistId"    # J

    .prologue
    .line 671
    new-instance v22, Landroid/content/ContentValues;

    invoke-direct/range {v22 .. v22}, Landroid/content/ContentValues;-><init>()V

    .line 672
    .local v22, "values":Landroid/content/ContentValues;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 673
    .local v2, "cr":Landroid/content/ContentResolver;
    new-instance v14, Lcom/samsung/musicplus/provider/MediaInserter;

    const/16 v3, 0x1f4

    invoke-direct {v14, v2, v3}, Lcom/samsung/musicplus/provider/MediaInserter;-><init>(Landroid/content/ContentResolver;I)V

    .line 674
    .local v14, "inserter":Lcom/samsung/musicplus/provider/MediaInserter;
    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v5, "audio_id"

    aput-object v5, v4, v3

    const/4 v3, 0x1

    const-string v5, "play_order"

    aput-object v5, v4, v3

    const/4 v3, 0x2

    const-string v5, "is_music"

    aput-object v5, v4, v3

    .line 685
    .local v4, "columns":[Ljava/lang/String;
    const/4 v11, 0x0

    .line 687
    .local v11, "c":Landroid/database/Cursor;
    :try_start_27
    const-string v3, "external"

    move-wide/from16 v0, p1

    invoke-static {v3, v0, v1}, Landroid/provider/MediaStore$Audio$Playlists$Members;->getContentUri(Ljava/lang/String;J)Landroid/net/Uri;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v11

    .line 690
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->sPlaylistsMapSyncTable:Ljava/util/HashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    .line 691
    .local v15, "pId":J
    invoke-interface {v11}, Landroid/database/Cursor;->getCount()I

    move-result v12

    .line 692
    .local v12, "count":I
    const-wide/16 v20, 0x0

    .line 693
    .local v20, "src_audioId":J
    const/16 v17, 0x0

    .line 694
    .local v17, "playOrder":I
    const-string v3, "audio_id"

    invoke-interface {v11, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v18

    .line 695
    .local v18, "src_Idx":I
    const-string v3, "play_order"

    invoke-interface {v11, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    :try_end_5a
    .catchall {:try_start_27 .. :try_end_5a} :catchall_c6

    move-result v19

    .line 697
    .local v19, "src_PlayOrder":I
    const-wide/16 v5, 0x0

    cmp-long v3, v15, v5

    if-gez v3, :cond_68

    .line 721
    if-eqz v11, :cond_67

    .line 722
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 723
    const/4 v11, 0x0

    .line 728
    :cond_67
    :goto_67
    return-void

    .line 705
    :cond_68
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_69
    if-ge v13, v12, :cond_bc

    .line 706
    :try_start_6b
    invoke-interface {v11, v13}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 707
    move/from16 v0, v18

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v20

    .line 708
    move/from16 v0, v19

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    .line 710
    if-eqz v22, :cond_7f

    .line 711
    invoke-virtual/range {v22 .. v22}, Landroid/content/ContentValues;->clear()V

    .line 714
    :cond_7f
    const-string v3, "playlist_id"

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object/from16 v0, v22

    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 715
    sget-object v3, Lcom/samsung/musicplus/provider/MusicProvider;->sAudioMapSyncTable:Ljava/util/HashMap;

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 716
    .local v9, "audioId":J
    const-string v3, "audio_id"

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object/from16 v0, v22

    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 717
    const-string v3, "play_order"

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v0, v22

    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 718
    invoke-static/range {v15 .. v16}, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists$Members;->getContentUri(J)Landroid/net/Uri;

    move-result-object v3

    move-object/from16 v0, v22

    invoke-virtual {v14, v3, v0}, Lcom/samsung/musicplus/provider/MediaInserter;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)V
    :try_end_b9
    .catchall {:try_start_6b .. :try_end_b9} :catchall_c6

    .line 705
    add-int/lit8 v13, v13, 0x1

    goto :goto_69

    .line 721
    .end local v9    # "audioId":J
    :cond_bc
    if-eqz v11, :cond_c2

    .line 722
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 723
    const/4 v11, 0x0

    .line 727
    :cond_c2
    invoke-virtual {v14}, Lcom/samsung/musicplus/provider/MediaInserter;->flushAll()V

    goto :goto_67

    .line 721
    .end local v12    # "count":I
    .end local v13    # "i":I
    .end local v15    # "pId":J
    .end local v17    # "playOrder":I
    .end local v18    # "src_Idx":I
    .end local v19    # "src_PlayOrder":I
    .end local v20    # "src_audioId":J
    :catchall_c6
    move-exception v3

    if-eqz v11, :cond_cd

    .line 722
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 723
    const/4 v11, 0x0

    :cond_cd
    throw v3
.end method

.method private syncPlaylists(Ljava/lang/String;)V
    .registers 25
    .param p1, "where"    # Ljava/lang/String;

    .prologue
    .line 603
    const-string v3, "MusicSyncService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "syncPlaylists() : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v0, p1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 607
    .local v2, "cr":Landroid/content/ContentResolver;
    const/4 v14, 0x0

    .line 609
    .local v14, "c":Landroid/database/Cursor;
    :try_start_23
    sget-object v3, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "_id"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "name"

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const-string v6, "_data"

    aput-object v6, v4, v5

    const/4 v5, 0x3

    const-string v6, "date_modified"

    aput-object v6, v4, v5

    const/4 v6, 0x0

    const-string v7, "_id"

    const/4 v8, 0x0

    move-object/from16 v5, p1

    invoke-virtual/range {v2 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v14

    .line 614
    invoke-interface {v14}, Landroid/database/Cursor;->getCount()I

    move-result v20

    .line 615
    .local v20, "num":I
    move/from16 v0, v20

    new-array v0, v0, [J

    move-object/from16 v21, v0

    .line 616
    .local v21, "src_playlists":[J
    const-wide/16 v11, 0x0

    .line 617
    .local v11, "_id":J
    const/16 v18, 0x0

    .line 618
    .local v18, "name":Ljava/lang/String;
    const/4 v9, 0x0

    .line 619
    .local v9, "_data":Ljava/lang/String;
    const/4 v15, 0x0

    .line 620
    .local v15, "date_modified":I
    const-string v3, "_id"

    invoke-interface {v14, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    .line 621
    .local v13, "_id_Idx":I
    const-string v3, "name"

    invoke-interface {v14, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v19

    .line 622
    .local v19, "name_Idx":I
    const-string v3, "_data"

    invoke-interface {v14, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 623
    .local v10, "_data_Idx":I
    const-string v3, "date_modified"

    invoke-interface {v14, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v16

    .line 625
    .local v16, "date_modified_Idx":I
    new-instance v22, Landroid/content/ContentValues;

    invoke-direct/range {v22 .. v22}, Landroid/content/ContentValues;-><init>()V

    .line 628
    .local v22, "values":Landroid/content/ContentValues;
    const/16 v17, 0x0

    .local v17, "i":I
    :goto_75
    move/from16 v0, v17

    move/from16 v1, v20

    if-ge v0, v1, :cond_ee

    .line 629
    move/from16 v0, v17

    invoke-interface {v14, v0}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 630
    invoke-interface {v14, v13}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 631
    move/from16 v0, v19

    invoke-interface {v14, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 632
    invoke-interface {v14, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 633
    move/from16 v0, v16

    invoke-interface {v14, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    .line 634
    aput-wide v11, v21, v17

    .line 636
    const-string v3, "Quick list"

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e0

    .line 637
    aput-wide v11, v21, v17

    .line 638
    if-eqz v22, :cond_a7

    .line 639
    invoke-virtual/range {v22 .. v22}, Landroid/content/ContentValues;->clear()V

    .line 641
    :cond_a7
    const-string v3, "source_id"

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v0, v22

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 642
    const-string v3, "name"

    move-object/from16 v0, v22

    move-object/from16 v1, v18

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    const-string v3, "_data"

    move-object/from16 v0, v22

    invoke-virtual {v0, v3, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    const-string v3, "date_modified"

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v0, v22

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 645
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v3}, Lcom/samsung/musicplus/provider/MusicContents;->getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v3

    move-object/from16 v0, v22

    invoke-static {v2, v3, v0}, Lcom/sori/shim/S;->ContentResolver_insert(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 649
    move-object/from16 v0, p0

    invoke-direct {v0, v11, v12}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncPlaylistMembers(J)V

    .line 628
    :goto_dd
    add-int/lit8 v17, v17, 0x1

    goto :goto_75

    .line 652
    :cond_e0
    move-object/from16 v0, p0

    invoke-direct {v0, v11, v12}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncFavoriteList(J)V
    :try_end_e5
    .catchall {:try_start_23 .. :try_end_e5} :catchall_e6

    goto :goto_dd

    .line 657
    .end local v9    # "_data":Ljava/lang/String;
    .end local v10    # "_data_Idx":I
    .end local v11    # "_id":J
    .end local v13    # "_id_Idx":I
    .end local v15    # "date_modified":I
    .end local v16    # "date_modified_Idx":I
    .end local v17    # "i":I
    .end local v18    # "name":Ljava/lang/String;
    .end local v19    # "name_Idx":I
    .end local v20    # "num":I
    .end local v21    # "src_playlists":[J
    .end local v22    # "values":Landroid/content/ContentValues;
    :catchall_e6
    move-exception v3

    if-eqz v14, :cond_ed

    .line 658
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 659
    const/4 v14, 0x0

    :cond_ed
    throw v3

    .line 657
    .restart local v9    # "_data":Ljava/lang/String;
    .restart local v10    # "_data_Idx":I
    .restart local v11    # "_id":J
    .restart local v13    # "_id_Idx":I
    .restart local v15    # "date_modified":I
    .restart local v16    # "date_modified_Idx":I
    .restart local v17    # "i":I
    .restart local v18    # "name":Ljava/lang/String;
    .restart local v19    # "name_Idx":I
    .restart local v20    # "num":I
    .restart local v21    # "src_playlists":[J
    .restart local v22    # "values":Landroid/content/ContentValues;
    :cond_ee
    if-eqz v14, :cond_f4

    .line 658
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    .line 659
    const/4 v14, 0x0

    .line 663
    :cond_f4
    return-void
.end method

.method private syncPlaylistsFiles()V
    .registers 11

    .prologue
    .line 791
    const-string v0, "MusicSyncService"

    const-string v2, "syncPlaylistsFiles()"

    invoke-static {v0, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 792
    const/4 v7, 0x0

    .line 794
    .local v7, "c":Landroid/database/Cursor;
    const-wide/16 v8, 0x0

    .line 796
    .local v8, "maxId":J
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents$Audio$Playlists;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v2, "limit"

    const-string v3, "1"

    invoke-virtual {v0, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 799
    .local v1, "limitUri":Landroid/net/Uri;
    :try_start_1c
    invoke-virtual {p0}, Lcom/samsung/musicplus/provider/MusicSyncService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "source_id"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "source_id DESC"

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v7

    .line 803
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-eqz v0, :cond_3f

    .line 804
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    .line 805
    const/4 v0, 0x0

    invoke-interface {v7, v0}, Landroid/database/Cursor;->getLong(I)J
    :try_end_3e
    .catchall {:try_start_1c .. :try_end_3e} :catchall_4c

    move-result-wide v8

    .line 809
    :cond_3f
    if-eqz v7, :cond_45

    .line 810
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 811
    const/4 v7, 0x0

    .line 816
    :cond_45
    invoke-direct {p0, v8, v9}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncAddedFiles(J)V

    .line 819
    invoke-direct {p0, v8, v9}, Lcom/samsung/musicplus/provider/MusicSyncService;->syncModifiedFiles(J)V

    .line 820
    return-void

    .line 809
    :catchall_4c
    move-exception v0

    if-eqz v7, :cond_53

    .line 810
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 811
    const/4 v7, 0x0

    :cond_53
    throw v0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 268
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 5

    .prologue
    .line 175
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 176
    const-string v2, "power"

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/provider/MusicSyncService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 177
    .local v0, "pm":Landroid/os/PowerManager;
    const/4 v2, 0x1

    const-string v3, "MusicSyncService"

    invoke-virtual {v0, v2, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 182
    new-instance v1, Ljava/lang/Thread;

    const/4 v2, 0x0

    const-string v3, "MusicSyncService"

    invoke-direct {v1, v2, p0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 183
    .local v1, "thr":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 184
    return-void
.end method

.method public onDestroy()V
    .registers 3

    .prologue
    .line 234
    :goto_0
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceLooper:Landroid/os/Looper;

    if-nez v0, :cond_f

    .line 235
    monitor-enter p0

    .line 237
    const-wide/16 v0, 0x64

    :try_start_7
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_a} :catch_15
    .catchall {:try_start_7 .. :try_end_a} :catchall_c

    .line 240
    :goto_a
    :try_start_a
    monitor-exit p0

    goto :goto_0

    :catchall_c
    move-exception v0

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_c

    throw v0

    .line 242
    :cond_f
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceLooper:Landroid/os/Looper;

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 243
    return-void

    .line 238
    :catch_15
    move-exception v0

    goto :goto_a
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .prologue
    const/4 v2, 0x3

    const/4 v1, 0x2

    const/4 v6, 0x1

    .line 188
    :goto_3
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    if-nez v3, :cond_12

    .line 189
    monitor-enter p0

    .line 191
    const-wide/16 v3, 0x64

    :try_start_a
    invoke-virtual {p0, v3, v4}, Ljava/lang/Object;->wait(J)V
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_d} :catch_79
    .catchall {:try_start_a .. :try_end_d} :catchall_f

    .line 194
    :goto_d
    :try_start_d
    monitor-exit p0

    goto :goto_3

    :catchall_f
    move-exception v1

    monitor-exit p0
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_f

    throw v1

    .line 197
    :cond_12
    if-nez p1, :cond_21

    .line 198
    const-string v2, "MusicSyncService"

    const-string v3, "Intent is null in onStartCommand: "

    new-instance v4, Ljava/lang/NullPointerException;

    invoke-direct {v4}, Ljava/lang/NullPointerException;-><init>()V

    invoke-static {v2, v3, v4}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 227
    :goto_20
    return v1

    .line 203
    :cond_21
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "scan_type"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 205
    .local v0, "msg":I
    const-string v3, "MusicSyncService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onStartCommand() : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    invoke-virtual {v3, v0}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->hasMessages(I)Z

    move-result v3

    if-eqz v3, :cond_55

    .line 207
    const-string v1, "MusicSyncService"

    const-string v3, "We receive a same request for syncing media. It will be ignored."

    invoke-static {v1, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v1, v2

    .line 208
    goto :goto_20

    .line 210
    :cond_55
    packed-switch v0, :pswitch_data_7c

    .line 226
    :pswitch_58
    iget-object v1, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    invoke-virtual {v1, v0}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->sendEmptyMessage(I)Z

    move v1, v2

    .line 227
    goto :goto_20

    .line 212
    :pswitch_5f
    iput-boolean v6, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mAfterMountedEvent:Z

    goto :goto_20

    .line 215
    :pswitch_62
    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    invoke-virtual {v2, v6}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->removeMessages(I)V

    .line 216
    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    invoke-virtual {v2, v0}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->sendEmptyMessage(I)Z

    goto :goto_20

    .line 219
    :pswitch_6d
    sput-boolean v6, Lcom/samsung/musicplus/provider/MusicSyncService;->sIsShutdown:Z

    goto :goto_20

    .line 222
    :pswitch_70
    iput-boolean v6, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mPendingSyncAllPlayList:Z

    .line 223
    iget-object v1, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    invoke-virtual {v1, v0}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;->sendEmptyMessage(I)Z

    move v1, v2

    .line 224
    goto :goto_20

    .line 192
    .end local v0    # "msg":I
    :catch_79
    move-exception v3

    goto :goto_d

    .line 210
    nop

    :pswitch_data_7c
    .packed-switch 0x2
        :pswitch_70
        :pswitch_62
        :pswitch_5f
        :pswitch_58
        :pswitch_6d
    .end packed-switch
.end method

.method public run()V
    .registers 3

    .prologue
    .line 248
    const/16 v0, 0xb

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 250
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 252
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceLooper:Landroid/os/Looper;

    .line 253
    new-instance v0, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;-><init>(Lcom/samsung/musicplus/provider/MusicSyncService;Lcom/samsung/musicplus/provider/MusicSyncService$1;)V

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicSyncService;->mServiceHandler:Lcom/samsung/musicplus/provider/MusicSyncService$ServiceHandler;

    .line 255
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 256
    return-void
.end method
