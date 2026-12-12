.class public Lcom/samsung/musicplus/contents/TrackListProgressAdapter;
.super Lcom/samsung/musicplus/widget/list/TrackListAdapter;
.source "TrackListProgressAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .param p3, "c"    # Landroid/database/Cursor;
    .param p4, "flags"    # I

    .prologue
    .line 20
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 21
    return-void
.end method


# virtual methods
.method protected bindNowPlayingView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 38
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->bindNowPlayingView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 39
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;

    .line 40
    .local v0, "vh":Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;
    iget-object v1, v0, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;->progress:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_18

    .line 41
    iget-object v1, v0, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;->progress:Landroid/widget/ProgressBar;

    iget v2, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAudioIndex:I

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lcom/samsung/musicplus/contents/TrackListProgressAdapter;->updateProgressView(Landroid/widget/ProgressBar;J)V

    .line 43
    :cond_18
    return-void
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 2

    .prologue
    .line 33
    new-instance v0, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;-><init>(Lcom/samsung/musicplus/contents/TrackListProgressAdapter;)V

    return-object v0
.end method

.method protected newOtherView(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->newOtherView(Landroid/view/View;)V

    .line 26
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;

    .line 27
    .local v0, "vh":Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;
    const v1, 0x7f0a0087

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, v0, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;->progress:Landroid/widget/ProgressBar;

    .line 28
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 29
    return-void
.end method

.method protected updateProgressView(Landroid/widget/ProgressBar;J)V
    .registers 7
    .param p1, "progress"    # Landroid/widget/ProgressBar;
    .param p2, "currentId"    # J

    .prologue
    const/16 v2, 0x8

    .line 53
    iget-wide v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingId:J

    cmp-long v0, v0, p2

    if-nez v0, :cond_21

    .line 54
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 55
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPreparing()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 56
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 66
    :goto_18
    return-void

    .line 58
    :cond_19
    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_18

    .line 61
    :cond_1d
    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_18

    .line 64
    :cond_21
    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_18
.end method
