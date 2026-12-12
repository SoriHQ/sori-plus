.class public Lcom/samsung/musicplus/util/FileOperationTask$AddToThisPlaylistTask;
.super Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;
.source "FileOperationTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/FileOperationTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddToThisPlaylistTask"
.end annotation


# direct methods
.method public constructor <init>(Landroid/app/Activity;[JJ)V
    .registers 11
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "list"    # [J
    .param p3, "playlistId"    # J

    .prologue
    const/4 v5, 0x0

    .line 437
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;-><init>(Landroid/app/Activity;[JJZ)V

    .line 438
    iput-boolean v5, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mIsSupportProgress:Z

    .line 439
    return-void
.end method


# virtual methods
.method protected onPostExecute(Ljava/lang/Integer;)V
    .registers 3
    .param p1, "result"    # Ljava/lang/Integer;

    .prologue
    .line 443
    invoke-super {p0, p1}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->onPostExecute(Ljava/lang/Integer;)V

    .line 444
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_1e

    .line 445
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    instance-of v0, v0, Lcom/samsung/musicplus/player/PlayerActivity;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 446
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    check-cast v0, Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/PlayerActivity;->hideAddToPlaylist()V

    .line 449
    :cond_1e
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 429
    check-cast p1, Ljava/lang/Integer;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/util/FileOperationTask$AddToThisPlaylistTask;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method
