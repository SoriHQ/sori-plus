.class final Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;
.super Ljava/lang/Thread;
.source "NowPlayingDbUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->saveNowPlayingQueue(Landroid/content/Context;[J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$list:[J


# direct methods
.method constructor <init>(Landroid/content/Context;[J)V
    .registers 3

    .prologue
    .line 174
    iput-object p1, p0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;->val$list:[J

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    .line 177
    iget-object v4, p0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;->val$context:Landroid/content/Context;

    # invokes: Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->getNowPlayingListId(Landroid/content/Context;)J
    invoke-static {v4}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->access$000(Landroid/content/Context;)J

    move-result-wide v1

    .line 178
    .local v1, "id":J
    const-string v4, "MusicNowPlayingDbUpdater"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "saveNowPlayingQueue now playing id : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const-wide/16 v4, -0x1

    cmp-long v4, v1, v4

    if-eqz v4, :cond_56

    .line 183
    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/musicplus/provider/MusicContents;->getNotifyDisabledUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v3

    .line 186
    .local v3, "uri":Landroid/net/Uri;
    :try_start_2c
    iget-object v4, p0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;->val$context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v4, v3, v5, v6}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 188
    iget-object v4, p0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;->val$context:Landroid/content/Context;

    iget-object v5, p0, Lcom/samsung/musicplus/service/NowPlayingDbUpdater$1;->val$list:[J

    invoke-static {v4, v5, v1, v2}, Lcom/samsung/musicplus/util/FileOperationTask;->addToPlaylistInternal(Landroid/content/Context;[JJ)I

    .line 189
    const-string v4, "MusicNowPlayingDbUpdater"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "addToPlaylistInternal now playing id : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_56
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2c .. :try_end_56} :catch_57

    .line 194
    .end local v3    # "uri":Landroid/net/Uri;
    :cond_56
    :goto_56
    return-void

    .line 190
    .restart local v3    # "uri":Landroid/net/Uri;
    :catch_57
    move-exception v0

    .line 191
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v4, "MusicNowPlayingDbUpdater"

    const-string v5, "saveNowPlayingQueue() - IllegalArgumentException!!"

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_56
.end method
