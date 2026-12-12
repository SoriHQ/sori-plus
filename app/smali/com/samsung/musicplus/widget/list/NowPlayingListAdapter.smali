.class public Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;
.super Lcom/samsung/musicplus/contents/TrackListProgressAdapter;
.source "NowPlayingListAdapter.java"


# static fields
.field private static final LINE1_TEXT_COLOR:I = 0x7f0b0029

.field private static final PLAYING_TEXT_COLOR:I = 0x7f0b002e


# instance fields
.field private mEnableAirView:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;IILandroid/database/Cursor;IZ)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .param p3, "animation"    # I
    .param p4, "c"    # Landroid/database/Cursor;
    .param p5, "flags"    # I
    .param p6, "enableAirView"    # Z

    .prologue
    .line 44
    invoke-direct {p0, p1, p2, p4, p5}, Lcom/samsung/musicplus/contents/TrackListProgressAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 35
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;->mEnableAirView:Z

    .line 45
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;->setTextColor(Landroid/content/Context;)V

    .line 46
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setPlayingViewAnimation(I)V

    .line 47
    iput-boolean p6, p0, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;->mEnableAirView:Z

    .line 48
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .param p3, "c"    # Landroid/database/Cursor;
    .param p4, "flags"    # I

    .prologue
    .line 38
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/contents/TrackListProgressAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 35
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;->mEnableAirView:Z

    .line 39
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;->setTextColor(Landroid/content/Context;)V

    .line 40
    return-void
.end method

.method private setTextColor(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b002e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setPlayingTextColor(I)V

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0029

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setDefaultColor(I)V

    .line 53
    return-void
.end method

.method private updateNowPlayingPosition()V
    .registers 3

    .prologue
    .line 72
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListPosition()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingId:J

    .line 73
    return-void
.end method


# virtual methods
.method protected bindNowPlayingView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 10
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 77
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;

    .line 81
    .local v1, "vh":Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;
    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v0

    .line 82
    .local v0, "position":I
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->animation:Landroid/widget/ImageView;

    iget-object v3, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    int-to-long v4, v0

    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->updateNowPlayingView(Landroid/widget/ImageView;Landroid/widget/TextView;J)V

    .line 84
    iget-object v2, v1, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;->progress:Landroid/widget/ProgressBar;

    if-eqz v2, :cond_1c

    .line 85
    iget-object v2, v1, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;->progress:Landroid/widget/ProgressBar;

    int-to-long v3, v0

    invoke-virtual {p0, v2, v3, v4}, Lcom/samsung/musicplus/contents/TrackListProgressAdapter;->updateProgressView(Landroid/widget/ProgressBar;J)V

    .line 87
    :cond_1c
    return-void
.end method

.method public changeCursor(Landroid/database/Cursor;)V
    .registers 2
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;->updateNowPlayingPosition()V

    .line 59
    invoke-super {p0, p1}, Landroid/widget/CursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 60
    return-void
.end method

.method public setPlayingId(J)V
    .registers 3
    .param p1, "id"    # J

    .prologue
    .line 64
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;->updateNowPlayingPosition()V

    .line 65
    return-void
.end method
