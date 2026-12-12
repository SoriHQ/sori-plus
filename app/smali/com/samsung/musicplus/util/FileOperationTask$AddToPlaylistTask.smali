.class public Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;
.super Lcom/samsung/musicplus/util/FileOperationTask;
.source "FileOperationTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/FileOperationTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddToPlaylistTask"
.end annotation


# instance fields
.field private mIsPlaylistFull:Z

.field private mLaunchTrack:Z

.field private mList:[J

.field private mPlaylistId:J

.field private mTrackName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;[JJZ)V
    .registers 7
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "list"    # [J
    .param p3, "playlistId"    # J
    .param p5, "finish"    # Z

    .prologue
    const/4 v0, 0x0

    .line 335
    invoke-direct {p0, p1, p5}, Lcom/samsung/musicplus/util/FileOperationTask;-><init>(Landroid/app/Activity;Z)V

    .line 322
    iput-boolean v0, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mLaunchTrack:Z

    .line 326
    iput-boolean v0, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mIsPlaylistFull:Z

    .line 336
    iput-object p2, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mList:[J

    .line 337
    iput-wide p3, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mPlaylistId:J

    .line 338
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;[JJZZLjava/lang/String;)V
    .registers 9
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "list"    # [J
    .param p3, "playlistId"    # J
    .param p5, "finish"    # Z
    .param p6, "launchTrack"    # Z
    .param p7, "name"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 342
    invoke-direct {p0, p1, p5}, Lcom/samsung/musicplus/util/FileOperationTask;-><init>(Landroid/app/Activity;Z)V

    .line 322
    iput-boolean v0, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mLaunchTrack:Z

    .line 326
    iput-boolean v0, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mIsPlaylistFull:Z

    .line 343
    iput-object p2, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mList:[J

    .line 344
    iput-wide p3, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mPlaylistId:J

    .line 345
    iput-boolean p6, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mLaunchTrack:Z

    .line 346
    iput-object p7, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mTrackName:Ljava/lang/String;

    .line 347
    return-void
.end method

.method public static makePlaylist(Landroid/content/Context;ILandroid/app/FragmentManager;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "list"    # I
    .param p2, "fm"    # Landroid/app/FragmentManager;

    .prologue
    .line 382
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->makePlaylist(Landroid/content/Context;ILandroid/app/FragmentManager;[J)V

    .line 383
    return-void
.end method

.method public static makePlaylist(Landroid/content/Context;ILandroid/app/FragmentManager;[J)V
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "list"    # I
    .param p2, "fm"    # Landroid/app/FragmentManager;
    .param p3, "selectedId"    # [J

    .prologue
    const/4 v3, 0x6

    .line 387
    invoke-static {p0}, Lcom/samsung/musicplus/util/FileOperationTask;->access$000(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0x64

    if-ge v1, v2, :cond_29

    .line 388
    const-string v1, "edit_title"

    invoke-virtual {p2, v1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 389
    .local v0, "fg":Landroid/app/Fragment;
    if-nez v0, :cond_1d

    .line 390
    if-nez p3, :cond_1e

    .line 391
    new-instance v1, Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {v1, p1, v3}, Lcom/samsung/musicplus/dialog/EditTitleDialog;-><init>(II)V

    const-string v2, "edit_title"

    invoke-virtual {v1, p2, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 404
    .end local v0    # "fg":Landroid/app/Fragment;
    :cond_1d
    :goto_1d
    return-void

    .line 394
    .restart local v0    # "fg":Landroid/app/Fragment;
    :cond_1e
    new-instance v1, Lcom/samsung/musicplus/dialog/EditTitleDialog;

    invoke-direct {v1, p1, v3, p3}, Lcom/samsung/musicplus/dialog/EditTitleDialog;-><init>(II[J)V

    const-string v2, "edit_title"

    invoke-virtual {v1, p2, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_1d

    .line 399
    .end local v0    # "fg":Landroid/app/Fragment;
    :cond_29
    const v1, 0x7f0e00e4

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_1d
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;
    .registers 6
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 357
    iget-boolean v0, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mIsPlaylistFull:Z

    if-eqz v0, :cond_a

    .line 358
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 360
    :goto_9
    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mList:[J

    iget-wide v2, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mPlaylistId:J

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->addToPlaylistInternal(Landroid/content/Context;[JJ)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_9
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 316
    check-cast p1, [Ljava/lang/Void;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected makeSongListToAdd(Landroid/content/Context;[JJ)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ids"    # [J
    .param p3, "playlistid"    # J

    .prologue
    const/16 v7, 0x3e8

    .line 407
    array-length v4, p2

    .line 408
    .local v4, "size":I
    invoke-static {p1, p3, p4}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->getPlaylistSongCount(Landroid/content/Context;J)I

    move-result v0

    .line 409
    .local v0, "base":I
    add-int v5, v0, v4

    if-le v5, v7, :cond_1b

    .line 410
    const v5, 0x7f0e00e3

    const/4 v6, 0x0

    invoke-static {p1, v5, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 413
    if-lt v0, v7, :cond_1c

    .line 414
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mIsPlaylistFull:Z

    .line 426
    :cond_1b
    :goto_1b
    return-void

    .line 419
    :cond_1c
    rsub-int v2, v0, 0x3e8

    .line 420
    .local v2, "maxSize":I
    new-array v3, v2, [J

    .line 421
    .local v3, "newIds":[J
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_21
    if-ge v1, v2, :cond_2a

    .line 422
    aget-wide v5, p2, v1

    aput-wide v5, v3, v1

    .line 421
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 424
    :cond_2a
    iput-object v3, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mList:[J

    goto :goto_1b
.end method

.method protected onPostExecute(Ljava/lang/Integer;)V
    .registers 8
    .param p1, "result"    # Ljava/lang/Integer;

    .prologue
    .line 365
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_1f

    .line 366
    iget-object v1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0f0010

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mMessage:Ljava/lang/String;

    .line 369
    :cond_1f
    invoke-super {p0, p1}, Lcom/samsung/musicplus/util/FileOperationTask;->onPostExecute(Ljava/lang/Integer;)V

    .line 370
    iget-boolean v1, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mLaunchTrack:Z

    if-eqz v1, :cond_59

    .line 371
    iget-object v1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 372
    .local v0, "i":Landroid/content/Intent;
    new-instance v0, Landroid/content/Intent;

    .end local v0    # "i":Landroid/content/Intent;
    iget-object v1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    const-class v2, Lcom/samsung/musicplus/contents/TrackActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 373
    .restart local v0    # "i":Landroid/content/Intent;
    const-string v1, "list_type"

    const v2, 0x20004

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 374
    const-string v1, "keyword"

    iget-wide v2, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mPlaylistId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 375
    const-string v1, "track_title"

    iget-object v2, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mTrackName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 376
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 377
    iget-object v1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 379
    .end local v0    # "i":Landroid/content/Intent;
    :cond_59
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 316
    check-cast p1, Ljava/lang/Integer;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 5

    .prologue
    .line 351
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mList:[J

    iget-wide v2, p0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->mPlaylistId:J

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->makeSongListToAdd(Landroid/content/Context;[JJ)V

    .line 352
    invoke-super {p0}, Lcom/samsung/musicplus/util/FileOperationTask;->onPreExecute()V

    .line 353
    return-void
.end method
