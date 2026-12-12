.class public Lcom/samsung/musicplus/service/NowPlayingDbUpdater;
.super Ljava/lang/Object;
.source "NowPlayingDbUpdater.java"


# static fields
.field private static final NOWPLAYING_LIST_NAME:Ljava/lang/String; = "now playing list 0123456789"

.field private static final TAG:Ljava/lang/String; = "MusicNowPlayingDbUpdater"

.field private static final UNDEFINED:I = -0x1

.field private static sNowPlayingListId:J

.field private static sNowPlayingListToken:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 31
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->sNowPlayingListId:J

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->sNowPlayingListToken:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)J
    .registers 3
    .param p0, "x0"    # Landroid/content/Context;

    .prologue
    .line 25
    invoke-static {p0}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->getNowPlayingListId(Landroid/content/Context;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static getNowPlayingIdByData(Landroid/content/Context;)J
    .registers 8
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 133
    const/4 v6, 0x0

    .line 137
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 138
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_INCLUDING_NESTED_LIST:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "_data LIKE '%now playing list 0123456789'"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 143
    if-eqz v6, :cond_2a

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 144
    const/4 v1, 0x0

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getLong(I)J
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_32

    move-result-wide v1

    .line 147
    if-eqz v6, :cond_29

    .line 148
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 151
    :cond_29
    :goto_29
    return-wide v1

    .line 147
    :cond_2a
    if-eqz v6, :cond_2f

    .line 148
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 151
    :cond_2f
    const-wide/16 v1, -0x1

    goto :goto_29

    .line 147
    .end local v0    # "cr":Landroid/content/ContentResolver;
    :catchall_32
    move-exception v1

    if-eqz v6, :cond_38

    .line 148
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_38
    throw v1
.end method

.method private static getNowPlayingIdByName(Landroid/content/Context;)J
    .registers 9
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 94
    const/4 v6, 0x0

    .line 96
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 97
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_INCLUDING_NESTED_LIST:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "name= ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v7, "now playing list 0123456789"

    aput-object v7, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 103
    if-eqz v6, :cond_31

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 104
    const/4 v1, 0x0

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getLong(I)J
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_39

    move-result-wide v1

    .line 107
    if-eqz v6, :cond_30

    .line 108
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 111
    :cond_30
    :goto_30
    return-wide v1

    .line 107
    :cond_31
    if-eqz v6, :cond_36

    .line 108
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 111
    :cond_36
    const-wide/16 v1, -0x1

    goto :goto_30

    .line 107
    .end local v0    # "cr":Landroid/content/ContentResolver;
    :catchall_39
    move-exception v1

    if-eqz v6, :cond_3f

    .line 108
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_3f
    throw v1
.end method

.method private static getNowPlayingListId(Landroid/content/Context;)J
    .registers 7
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const-wide/16 v4, 0x0

    .line 57
    sget-wide v0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->sNowPlayingListId:J

    cmp-long v0, v0, v4

    if-gez v0, :cond_1b

    .line 58
    sget-object v1, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->sNowPlayingListToken:Ljava/lang/Object;

    monitor-enter v1

    .line 59
    :try_start_b
    sget-wide v2, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->sNowPlayingListId:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_1a

    .line 60
    if-nez p0, :cond_1e

    .line 61
    const-string v0, "MusicNowPlayingDbUpdater"

    const-string v2, "try to getNowPlayingListId but id is minus value and context is null. Please check your logic"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    :cond_1a
    :goto_1a
    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_25

    .line 69
    :cond_1b
    sget-wide v0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->sNowPlayingListId:J

    return-wide v0

    .line 64
    :cond_1e
    :try_start_1e
    invoke-static {p0}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->getNowPlayingListIdInternal(Landroid/content/Context;)J

    move-result-wide v2

    sput-wide v2, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->sNowPlayingListId:J

    goto :goto_1a

    .line 67
    :catchall_25
    move-exception v0

    monitor-exit v1
    :try_end_27
    .catchall {:try_start_1e .. :try_end_27} :catchall_25

    throw v0
.end method

.method private static getNowPlayingListIdInternal(Landroid/content/Context;)J
    .registers 8
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const-wide/16 v5, -0x1

    .line 73
    invoke-static {p0}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->getNowPlayingIdByName(Landroid/content/Context;)J

    move-result-wide v0

    .line 75
    .local v0, "id":J
    cmp-long v2, v0, v5

    if-nez v2, :cond_2d

    .line 76
    invoke-static {p0}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->getNowPlayingIdByData(Landroid/content/Context;)J

    move-result-wide v0

    .line 77
    const-string v2, "MusicNowPlayingDbUpdater"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Fail to search by name so research it by data : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    cmp-long v2, v0, v5

    if-eqz v2, :cond_2d

    .line 81
    invoke-static {p0, v0, v1}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->updateNowPlayingName(Landroid/content/Context;J)V

    .line 84
    :cond_2d
    cmp-long v2, v0, v5

    if-nez v2, :cond_3c

    .line 85
    const-string v2, "MusicNowPlayingDbUpdater"

    const-string v3, "Playlist but there are no now playing list. So make it."

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    invoke-static {p0}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->makeNowPlayingList(Landroid/content/Context;)J

    move-result-wide v0

    .line 89
    :cond_3c
    const-string v2, "MusicNowPlayingDbUpdater"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNowplayingListId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    return-wide v0
.end method

.method private static makeNowPlayingList(Landroid/content/Context;)J
    .registers 8
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 156
    new-instance v3, Landroid/content/ContentValues;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/content/ContentValues;-><init>(I)V

    .line 157
    .local v3, "value":Landroid/content/ContentValues;
    const-string v4, "name"

    const-string v5, "now playing list 0123456789"

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 159
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v2, 0x0

    .line 161
    .local v2, "uri":Landroid/net/Uri;
    :try_start_12
    sget-object v4, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_WITH_OUT_NOTI:Landroid/net/Uri;

    invoke-static {v0, v4, v3}, Lcom/sori/shim/S;->ContentResolver_insert(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_17} :catch_34

    move-result-object v2

    .line 165
    :goto_18
    if-eqz v2, :cond_3d

    invoke-virtual {v2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_3d

    .line 166
    invoke-virtual {v2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x3

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 170
    :goto_33
    return-wide v4

    .line 162
    :catch_34
    move-exception v1

    .line 163
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string v4, "MusicNowPlayingDbUpdater"

    const-string v5, "makeNowPlayingList() - IllegalArgumentException occur"

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    .line 169
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :cond_3d
    const-string v4, "MusicNowPlayingDbUpdater"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "makeNowplayingList but fail to get a play list id, returned uri is : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-wide/16 v4, -0x1

    goto :goto_33
.end method

.method public static saveNowPlayingQueue(Landroid/content/Context;[J)V
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "list"    # [J

    .prologue
    .line 174
    new-instance v0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;

    invoke-direct {v0, p0, p1}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;-><init>(Landroid/content/Context;[J)V

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;->start()V

    .line 196
    return-void
.end method

.method private static updateNowPlayingName(Landroid/content/Context;J)V
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "id"    # J

    .prologue
    .line 115
    sget-object v2, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI_WITH_OUT_NOTI:Landroid/net/Uri;

    invoke-static {v2}, Lcom/samsung/musicplus/provider/MusicContents;->getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    .line 117
    .local v0, "uri":Landroid/net/Uri;
    new-instance v1, Landroid/content/ContentValues;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/content/ContentValues;-><init>(I)V

    .line 118
    .local v1, "value":Landroid/content/ContentValues;
    const-string v2, "name"

    const-string v3, "now playing list 0123456789"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v0, v1, v3, v4}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 121
    return-void
.end method
