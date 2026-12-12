.class Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;
.super Ljava/lang/Thread;
.source "PlayerListManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/PlayerListManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PlayerInfoSaverThread"
.end annotation


# instance fields
.field private mAudioId:J

.field private mContext:Landroid/content/Context;

.field private mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;J)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "id"    # J

    .prologue
    .line 947
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 948
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mContext:Landroid/content/Context;

    .line 949
    iput-object p2, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mUri:Landroid/net/Uri;

    .line 950
    iput-wide p3, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mAudioId:J

    .line 951
    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    .line 955
    const/4 v6, 0x0

    .line 957
    .local v6, "c":Landroid/database/Cursor;
    :try_start_1
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 958
    .local v0, "cr":Landroid/content/ContentResolver;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mUri:Landroid/net/Uri;

    iget-wide v2, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mAudioId:J

    invoke-static {v1, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "most_played"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 962
    if-eqz v6, :cond_85

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_85

    .line 963
    new-instance v8, Landroid/content/ContentValues;

    const/4 v1, 0x2

    invoke-direct {v8, v1}, Landroid/content/ContentValues;-><init>(I)V

    .line 964
    .local v8, "values":Landroid/content/ContentValues;
    const-string v1, "most_played"

    const/4 v2, 0x0

    invoke-interface {v6, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 965
    const-string v1, "recently_played"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 972
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mUri:Landroid/net/Uri;

    invoke-static {v1}, Lcom/samsung/musicplus/provider/MusicContents;->getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v7

    .line 973
    .local v7, "uri":Landroid/net/Uri;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mAudioId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v7, v8, v1, v2}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 974
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updated Media entry for audio ID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->mAudioId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_85
    .catchall {:try_start_1 .. :try_end_85} :catchall_8b

    .line 977
    .end local v7    # "uri":Landroid/net/Uri;
    .end local v8    # "values":Landroid/content/ContentValues;
    :cond_85
    if-eqz v6, :cond_8a

    .line 978
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 982
    :cond_8a
    return-void

    .line 977
    .end local v0    # "cr":Landroid/content/ContentResolver;
    :catchall_8b
    move-exception v1

    if-eqz v6, :cond_91

    .line 978
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_91
    throw v1
.end method
