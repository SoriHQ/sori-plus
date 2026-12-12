.class public Lcom/samsung/musicplus/player/MiniPlayer;
.super Lcom/samsung/musicplus/player/PlayerView;
.source "MiniPlayer.java"


# instance fields
.field private mAlbumArtButton:Landroid/view/View;

.field private mBuffering:Landroid/widget/ProgressBar;

.field private mIsKeyPadShowing:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "root"    # Landroid/view/View;

    .prologue
    .line 48
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerView;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 45
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mIsKeyPadShowing:Z

    .line 49
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->updateControllerView(I)V

    .line 50
    return-void
.end method

.method private hasSong()Z
    .registers 5

    .prologue
    .line 181
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListItemCount()I

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_18

    :cond_16
    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method private isHideCondition()Z
    .registers 2

    .prologue
    .line 177
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mIsKeyPadShowing:Z

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->hasSong()Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private setVisibility()V
    .registers 3

    .prologue
    .line 146
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->getParentView()Landroid/view/View;

    move-result-object v0

    .line 147
    .local v0, "root":Landroid/view/View;
    invoke-direct {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->isHideCondition()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 148
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 150
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->onStop()V

    .line 157
    :goto_12
    return-void

    .line 152
    :cond_13
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 154
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->onStart()V

    .line 155
    invoke-direct {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateBuffering()V

    goto :goto_12
.end method

.method private updateBuffering()V
    .registers 5

    .prologue
    .line 79
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPreparing()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_17

    .line 80
    iget-object v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mBuffering:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 84
    :goto_16
    return-void

    .line 82
    :cond_17
    iget-object v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mBuffering:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_16
.end method

.method private updateMiniPlayerNowPlayingInfo(Landroid/content/Context;Lcom/samsung/musicplus/player/MiniPlayer;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "views"    # Lcom/samsung/musicplus/player/MiniPlayer;

    .prologue
    .line 109
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getTitle()Ljava/lang/String;

    move-result-object v1

    .line 110
    .local v1, "title":Ljava/lang/String;
    invoke-virtual {p2}, Lcom/samsung/musicplus/player/PlayerView;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v2

    .line 111
    .local v2, "titleView":Landroid/widget/TextView;
    if-eqz v2, :cond_53

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<b>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "</b>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    .line 118
    .local v0, "prefix":Landroid/text/Spanned;
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b0036

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getArtist()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    .end local v0    # "prefix":Landroid/text/Spanned;
    :cond_53
    return-void
.end method


# virtual methods
.method public isVisible()Z
    .registers 4

    .prologue
    .line 160
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->getParentView()Landroid/view/View;

    move-result-object v1

    .line 161
    .local v1, "root":Landroid/view/View;
    const/4 v0, 0x0

    .line 162
    .local v0, "result":Z
    if-eqz v1, :cond_11

    .line 163
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_f

    .line 164
    const/4 v0, 0x1

    .line 171
    :goto_e
    return v0

    .line 166
    :cond_f
    const/4 v0, 0x0

    goto :goto_e

    .line 169
    :cond_11
    const/4 v0, 0x0

    goto :goto_e
.end method

.method protected onCreateView(Landroid/view/View;)V
    .registers 4
    .param p1, "root"    # Landroid/view/View;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0c00e7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->setThumbNailSize(I)V

    .line 60
    const v0, 0x7f0a00b1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mBuffering:Landroid/widget/ProgressBar;

    .line 61
    const v0, 0x7f0a00b0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mAlbumArtButton:Landroid/view/View;

    .line 62
    invoke-super {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->onCreateView(Landroid/view/View;)V

    .line 63
    return-void
.end method

.method public onStart()V
    .registers 1

    .prologue
    .line 67
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->onStart()V

    .line 68
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateRepeatIcon()V

    .line 69
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateShuffleIcon()V

    .line 70
    return-void
.end method

.method public setAlbumArtClickListener(Landroid/view/View$OnClickListener;)V
    .registers 3
    .param p1, "l"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mAlbumArtButton:Landroid/view/View;

    if-eqz v0, :cond_9

    .line 74
    iget-object v0, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mAlbumArtButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    :cond_9
    return-void
.end method

.method protected setBackground(Landroid/graphics/Bitmap;)V
    .registers 2
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 138
    return-void
.end method

.method public setSoftKeyVisibility(Z)V
    .registers 2
    .param p1, "isShowing"    # Z

    .prologue
    .line 141
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/MiniPlayer;->mIsKeyPadShowing:Z

    .line 142
    invoke-direct {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->setVisibility()V

    .line 143
    return-void
.end method

.method public setTitleScroll(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .prologue
    .line 133
    return-void
.end method

.method public updatePlayState()V
    .registers 2

    .prologue
    .line 94
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->updatePlayState(Z)V

    .line 95
    return-void
.end method

.method public updateSongInfo()V
    .registers 2

    .prologue
    .line 101
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->initializeTitleView(Z)V

    .line 102
    invoke-direct {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->setVisibility()V

    .line 103
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, p0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateMiniPlayerNowPlayingInfo(Landroid/content/Context;Lcom/samsung/musicplus/player/MiniPlayer;)V

    .line 104
    return-void
.end method

.method public updateTotalTime()Z
    .registers 2

    .prologue
    .line 126
    invoke-direct {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateBuffering()V

    .line 127
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateTotalTime()Z

    move-result v0

    return v0
.end method

.method public updateTrackAllInfo()V
    .registers 1

    .prologue
    .line 88
    invoke-direct {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateBuffering()V

    .line 89
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/MiniPlayer;->updatePlayState()V

    .line 90
    invoke-super {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateTrackAllInfo()V

    .line 91
    return-void
.end method
