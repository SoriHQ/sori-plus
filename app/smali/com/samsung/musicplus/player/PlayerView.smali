.class public Lcom/samsung/musicplus/player/PlayerView;
.super Ljava/lang/Object;
.source "PlayerView.java"

# interfaces
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;,
        Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;
    }
.end annotation


# static fields
.field private static final DECODE_COMPELETE:I = 0xc8

.field protected static final FLAG_GL_GALLERY:Z = true

.field protected static final MAJOR_MOVE:I = 0x64

.field private static final MAX_PROGRESS:I = 0x3e8

.field private static final REFRESH:I = 0x1

.field private static final TAG:Ljava/lang/String; = "MusicUi"


# instance fields
.field private mAlbum:Landroid/widget/TextView;

.field private mAlbumArt:Landroid/widget/ImageView;

.field private mAlbumView:Landroid/view/View;

.field protected mAlbumViewShowing:Z

.field private mArtist:Landroid/widget/TextView;

.field protected mContext:Landroid/content/Context;

.field private mCurrentListType:I

.field private mCurrentTime:Landroid/widget/TextView;

.field private mDuration:J

.field private mFfRewTouchListener:Lcom/samsung/musicplus/widget/control/ForwardRewindListener;

.field private mIsAlbumLoaded:Z

.field private mIsPrepared:Z

.field protected mKeepLyricShowingState:Z

.field private mKeyWord:Ljava/lang/String;

.field private mList:I

.field private mListButton:Landroid/widget/ImageView;

.field private mListContainer:Landroid/view/View;

.field private mNext:Landroid/view/View;

.field private mNowPlayingListDownOut:Landroid/view/animation/Animation;

.field private mNowPlayingListUpIn:Landroid/view/animation/Animation;

.field private mParentView:Landroid/view/View;

.field protected mPause:Z

.field private mPlay:Landroid/widget/ImageView;

.field private mPlayImageResource:I

.field private mPosOverride:J

.field private mPrev:Landroid/view/View;

.field private mRepeatButton:Landroid/widget/ImageView;

.field private mScrubbingBar:Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;

.field private mSeekBar:Landroid/widget/SeekBar;

.field private mSeekListener:Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;

.field private mShuffleButton:Landroid/widget/ImageView;

.field protected mStop:Z

.field private final mTextUpdateHandler:Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;

.field private mTheme:I

.field private mThumbSize:I

.field private mThumbnailButton:Landroid/view/View;

.field private mThumbnailImageView:Landroid/widget/ImageView;

.field private mThumbnailSelectorLayout:Landroid/view/View;

.field private mTitle:Landroid/widget/TextView;

.field private mTotalTime:Landroid/widget/TextView;

.field private mViewUpdateHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "root"    # Landroid/view/View;

    .prologue
    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    new-instance v0, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;-><init>(Lcom/samsung/musicplus/player/PlayerView;Lcom/samsung/musicplus/player/PlayerView$1;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTextUpdateHandler:Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;

    .line 87
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mPause:Z

    .line 89
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mStop:Z

    .line 91
    iput v4, p0, Lcom/samsung/musicplus/player/PlayerView;->mList:I

    .line 135
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mKeepLyricShowingState:Z

    .line 138
    const/16 v0, 0x190

    iput v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbSize:I

    .line 141
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsAlbumLoaded:Z

    .line 144
    iput-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsPrepared:Z

    .line 156
    new-instance v0, Lcom/samsung/musicplus/player/PlayerView$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerView$1;-><init>(Lcom/samsung/musicplus/player/PlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    .line 283
    const v0, 0x7f02004a

    iput v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlayImageResource:I

    .line 295
    iput v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mTheme:I

    .line 544
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    .line 659
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPosOverride:J

    .line 661
    new-instance v0, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;-><init>(Lcom/samsung/musicplus/player/PlayerView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekListener:Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;

    .line 1075
    iput v4, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentListType:I

    .line 204
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    .line 205
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mList:I

    .line 206
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mKeyWord:Ljava/lang/String;

    .line 207
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/player/PlayerView;->onCreateView(Landroid/view/View;)V

    .line 208
    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/player/PlayerView;JZ)V
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;
    .param p1, "x1"    # J
    .param p3, "x2"    # Z

    .prologue
    .line 73
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/player/PlayerView;->queueNextRefresh(JZ)V

    return-void
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/player/PlayerView;)J
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-wide v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    return-wide v0
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/player/PlayerView;)Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mScrubbingBar:Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/player/PlayerView;Landroid/graphics/Bitmap;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;
    .param p1, "x1"    # Landroid/graphics/Bitmap;

    .prologue
    .line 73
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->onAlbumLoadFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/player/PlayerView;)Landroid/widget/TextView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/player/PlayerView;)Landroid/widget/TextView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/player/PlayerView;)Landroid/widget/TextView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbum:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/player/PlayerView;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;
    .param p1, "x1"    # Landroid/view/View;
    .param p2, "x2"    # Landroid/view/MotionEvent;

    .prologue
    .line 73
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerView;->scrubbingByProgress(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/player/PlayerView;)Landroid/view/View;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/player/PlayerView;)Landroid/view/animation/Animation;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mNowPlayingListDownOut:Landroid/view/animation/Animation;

    return-object v0
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/player/PlayerView;)J
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;

    .prologue
    .line 73
    iget-wide v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPosOverride:J

    return-wide v0
.end method

.method static synthetic access$902(Lcom/samsung/musicplus/player/PlayerView;J)J
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerView;
    .param p1, "x1"    # J

    .prologue
    .line 73
    iput-wide p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPosOverride:J

    return-wide p1
.end method

.method private ensureList()V
    .registers 4

    .prologue
    .line 496
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    if-nez v1, :cond_1b

    .line 497
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00c0

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 498
    .local v0, "stub":Landroid/view/ViewStub;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    .line 499
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 501
    .end local v0    # "stub":Landroid/view/ViewStub;
    :cond_1b
    return-void
.end method

.method private onAlbumLoadFinished(Landroid/graphics/Bitmap;)V
    .registers 5
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    .line 1056
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->getAlbumArtView()Landroid/widget/ImageView;

    move-result-object v0

    .line 1057
    .local v0, "v":Landroid/widget/ImageView;
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1058
    iget-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsPrepared:Z

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/player/PlayerView;->updatePrepareLoading(ZZ)V

    .line 1061
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailImageView:Landroid/widget/ImageView;

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2b

    .line 1063
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V

    .line 1065
    :cond_2b
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/player/PlayerView;->setBackground(Landroid/graphics/Bitmap;)V

    .line 1066
    return-void
.end method

.method private prepareAlbumView()V
    .registers 6

    .prologue
    .line 507
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->prepareCommonView()V

    .line 508
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    .line 510
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    .line 511
    .local v2, "manager":Landroid/app/FragmentManager;
    const-string v3, "now_playing_list"

    invoke-virtual {v2, v3}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 512
    .local v0, "fg":Landroid/app/Fragment;
    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Landroid/app/Fragment;->isDetached()Z

    move-result v3

    if-nez v3, :cond_2d

    .line 513
    const-string v3, "MusicUi"

    const-string v4, "NowPlayingListFragment detached!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    invoke-virtual {v2}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    .line 515
    .local v1, "ft":Landroid/app/FragmentTransaction;
    invoke-virtual {v1, v0}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 516
    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 518
    .end local v1    # "ft":Landroid/app/FragmentTransaction;
    :cond_2d
    return-void
.end method

.method private prepareCommonView()V
    .registers 4

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 547
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_1b

    .line 548
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    if-eqz v0, :cond_1c

    .line 549
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 550
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 551
    const/4 v0, 0x0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V

    .line 558
    :cond_1b
    :goto_1b
    return-void

    .line 554
    :cond_1c
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 555
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1b
.end method

.method private prepareListView()V
    .registers 6

    .prologue
    .line 525
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->prepareCommonView()V

    .line 526
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    .line 528
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    .line 529
    .local v0, "manager":Landroid/app/FragmentManager;
    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    const v2, 0x7f0a0053

    iget v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mList:I

    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerView;->mKeyWord:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getInstance(ILjava/lang/String;)Landroid/app/Fragment;

    move-result-object v3

    const-string v4, "now_playing_list"

    invoke-virtual {v1, v2, v3, v4}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 533
    return-void
.end method

.method private queueNextRefresh(JZ)V
    .registers 7
    .param p1, "delay"    # J
    .param p3, "stop"    # Z

    .prologue
    const/4 v2, 0x1

    .line 757
    if-nez p3, :cond_13

    .line 758
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 759
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 760
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 762
    .end local v0    # "msg":Landroid/os/Message;
    :cond_13
    return-void
.end method

.method private scrubbingByProgress(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 739
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 740
    .local v0, "action":I
    packed-switch v0, :pswitch_data_16

    .line 753
    :goto_7
    :pswitch_7
    const/4 v1, 0x0

    return v1

    .line 743
    :pswitch_9
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mScrubbingBar:Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;

    invoke-virtual {v1, p1, p2}, Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;->setScrubbingSpeed(Landroid/view/View;Landroid/view/MotionEvent;)I

    goto :goto_7

    .line 748
    :pswitch_f
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mScrubbingBar:Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;->cancelScrubbingSpeedInfoPopup()V

    goto :goto_7

    .line 740
    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_9
        :pswitch_f
        :pswitch_9
        :pswitch_f
        :pswitch_7
        :pswitch_7
        :pswitch_f
    .end packed-switch
.end method

.method private setCurrentTimeTalkback()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 842
    const/4 v1, 0x0

    .line 843
    .local v1, "talkback":Ljava/lang/String;
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentTime:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 844
    .local v0, "currentTime":Ljava/lang/String;
    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 845
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v3, 0x7f0e0099

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 849
    :goto_2a
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentTime:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 850
    return-void

    .line 847
    :cond_30
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/samsung/musicplus/util/UiUtils;->getDurationTalkback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2a
.end method

.method private setOnClickListener(Landroid/view/View;)V
    .registers 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 329
    new-instance v0, Lcom/samsung/musicplus/player/PlayerView$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerView$3;-><init>(Lcom/samsung/musicplus/player/PlayerView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    return-void
.end method

.method private startAnimation(Landroid/view/animation/Animation;Z)V
    .registers 4
    .param p1, "ani"    # Landroid/view/animation/Animation;
    .param p2, "visible"    # Z

    .prologue
    .line 427
    new-instance v0, Lcom/samsung/musicplus/player/PlayerView$4;

    invoke-direct {v0, p0, p2}, Lcom/samsung/musicplus/player/PlayerView$4;-><init>(Lcom/samsung/musicplus/player/PlayerView;Z)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 447
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 448
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 449
    return-void
.end method


# virtual methods
.method public final cancelFfRew()V
    .registers 2

    .prologue
    .line 323
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mFfRewTouchListener:Lcom/samsung/musicplus/widget/control/ForwardRewindListener;

    if-eqz v0, :cond_9

    .line 324
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mFfRewTouchListener:Lcom/samsung/musicplus/widget/control/ForwardRewindListener;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/control/ForwardRewindListener;->cancel()V

    .line 326
    :cond_9
    return-void
.end method

.method public getAlbumArtView()Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 1164
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumArt:Landroid/widget/ImageView;

    return-object v0
.end method

.method protected getAlbumTextView()Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 1155
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbum:Landroid/widget/TextView;

    return-object v0
.end method

.method protected getAlbumView()Landroid/view/View;
    .registers 2

    .prologue
    .line 1281
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumView:Landroid/view/View;

    return-object v0
.end method

.method protected getAlbumViewVisibility()Z
    .registers 2

    .prologue
    .line 1290
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    return v0
.end method

.method protected getArtistTextView()Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 1146
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    return-object v0
.end method

.method protected getCurrentTimeView()Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 1200
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentTime:Landroid/widget/TextView;

    return-object v0
.end method

.method protected getListButtonView()Landroid/view/View;
    .registers 2

    .prologue
    .line 1218
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method protected getListContainer()Landroid/view/View;
    .registers 2

    .prologue
    .line 1209
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    return-object v0
.end method

.method protected getNextButtonView()Landroid/view/View;
    .registers 2

    .prologue
    .line 1182
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mNext:Landroid/view/View;

    return-object v0
.end method

.method protected getParentView()Landroid/view/View;
    .registers 2

    .prologue
    .line 1128
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    return-object v0
.end method

.method protected getPlayButtonView()Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 1173
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    return-object v0
.end method

.method protected getRepeatButtonView()Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 1254
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method protected getSeekBarListener()Landroid/widget/SeekBar$OnSeekBarChangeListener;
    .registers 2

    .prologue
    .line 1272
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekListener:Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;

    return-object v0
.end method

.method protected getSeekBarView()Landroid/view/View;
    .registers 2

    .prologue
    .line 1227
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    return-object v0
.end method

.method protected getShuffleButtonView()Landroid/widget/ImageView;
    .registers 2

    .prologue
    .line 1245
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method protected getThumbnailButtonView()Landroid/view/View;
    .registers 2

    .prologue
    .line 1263
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    return-object v0
.end method

.method public getTitleTextView()Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 1137
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method protected getTotalTimeView()Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 1191
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTotalTime:Landroid/widget/TextView;

    return-object v0
.end method

.method public getUiHandler()Landroid/os/Handler;
    .registers 2

    .prologue
    .line 1308
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    return-object v0
.end method

.method protected initializeTitleView(Z)V
    .registers 6
    .param p1, "enableAirView"    # Z

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 957
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    .line 981
    :cond_a
    :goto_a
    return-void

    .line 961
    :cond_b
    const-string v0, "MusicUi"

    const-string v1, "initializeTitleView()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 962
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v1, 0x7f0a0095

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    .line 968
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_28

    .line 969
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 972
    :cond_28
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v1, 0x7f0a0096

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    .line 973
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    if-eqz v0, :cond_3e

    .line 974
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 977
    :cond_3e
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v1, 0x7f0a0097

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbum:Landroid/widget/TextView;

    .line 978
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbum:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    .line 979
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbum:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setLayerType(ILandroid/graphics/Paint;)V

    goto :goto_a
.end method

.method isLyricViewShowing()Z
    .registers 2

    .prologue
    .line 464
    const/4 v0, 0x0

    return v0
.end method

.method public isNowPlayingListShown()Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 536
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    if-nez v1, :cond_6

    .line 539
    :cond_5
    :goto_5
    return v0

    :cond_6
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_5

    const/4 v0, 0x1

    goto :goto_5
.end method

.method protected onCreateView(Landroid/view/View;)V
    .registers 5
    .param p1, "root"    # Landroid/view/View;

    .prologue
    .line 222
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    .line 224
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a0049

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumArt:Landroid/widget/ImageView;

    .line 226
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00c2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumView:Landroid/view/View;

    .line 228
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00b7

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    .line 229
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    iget v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlayImageResource:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 230
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/PlayerView;->setOnClickListener(Landroid/view/View;)V

    .line 232
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00b6

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPrev:Landroid/view/View;

    .line 233
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00b8

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mNext:Landroid/view/View;

    .line 234
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPrev:Landroid/view/View;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mNext:Landroid/view/View;

    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/player/PlayerView;->setNextPrevListener(Landroid/view/View;Landroid/view/View;)V

    .line 236
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00c6

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 238
    .local v0, "controlView":Landroid/view/View;
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00b2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    .line 239
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_82

    .line 240
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekListener:Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 241
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekListener:Lcom/samsung/musicplus/player/PlayerView$CustomSeekBarListener;

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 242
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    new-instance v2, Lcom/samsung/musicplus/player/PlayerView$2;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/player/PlayerView$2;-><init>(Lcom/samsung/musicplus/player/PlayerView;)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 251
    :cond_82
    new-instance v1, Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mScrubbingBar:Lcom/samsung/musicplus/widget/progress/MusicProgressBarScrubbing;

    .line 253
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00b3

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentTime:Landroid/widget/TextView;

    .line 254
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a0090

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mTotalTime:Landroid/widget/TextView;

    .line 256
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00cc

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    .line 257
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    if-eqz v1, :cond_bb

    .line 258
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/PlayerView;->setOnClickListener(Landroid/view/View;)V

    .line 261
    :cond_bb
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00ce

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailImageView:Landroid/widget/ImageView;

    .line 262
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00cd

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    .line 263
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00cf

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailButton:Landroid/view/View;

    .line 264
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailButton:Landroid/view/View;

    if-eqz v1, :cond_e7

    .line 265
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailButton:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/PlayerView;->setOnClickListener(Landroid/view/View;)V

    .line 268
    :cond_e7
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00b4

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    .line 269
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    if-eqz v1, :cond_fd

    .line 270
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/PlayerView;->setOnClickListener(Landroid/view/View;)V

    .line 273
    :cond_fd
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a00b5

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    .line 274
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    if-eqz v1, :cond_113

    .line 275
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/PlayerView;->setOnClickListener(Landroid/view/View;)V

    .line 278
    :cond_113
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f050008

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mNowPlayingListDownOut:Landroid/view/animation/Animation;

    .line 280
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f050009

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mNowPlayingListUpIn:Landroid/view/animation/Animation;

    .line 281
    return-void
.end method

.method public onDestroy()V
    .registers 1

    .prologue
    .line 401
    return-void
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 375
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPause:Z

    .line 376
    return-void
.end method

.method public onResume()V
    .registers 2

    .prologue
    .line 383
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPause:Z

    .line 384
    return-void
.end method

.method public onStart()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 362
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mStop:Z

    .line 363
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->refreshNow()J

    move-result-wide v0

    .line 364
    .local v0, "next":J
    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/musicplus/player/PlayerView;->queueNextRefresh(JZ)V

    .line 366
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateShuffleIcon()V

    .line 367
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateRepeatIcon()V

    .line 368
    return-void
.end method

.method public onStop()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 391
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mStop:Z

    .line 392
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->setTitleScroll(Z)V

    .line 393
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 394
    return-void
.end method

.method public refreshNow()J
    .registers 16

    .prologue
    .line 770
    sget-object v9, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v9, :cond_7

    .line 771
    const-wide/16 v4, 0x1f4

    .line 838
    :cond_6
    :goto_6
    return-wide v4

    .line 774
    :cond_7
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getBuffering()I

    move-result v0

    .line 775
    .local v0, "buffering":I
    if-ltz v0, :cond_16

    .line 779
    iget-object v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    mul-int/lit16 v10, v0, 0x3e8

    div-int/lit8 v10, v10, 0x64

    invoke-virtual {v9, v10}, Landroid/widget/SeekBar;->setSecondaryProgress(I)V

    .line 782
    :cond_16
    iget-wide v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mPosOverride:J

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-gez v9, :cond_6e

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getPosition()J

    move-result-wide v1

    .line 783
    .local v1, "pos":J
    :goto_22
    iget-wide v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-gtz v9, :cond_2d

    .line 784
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateTotalTime()Z

    .line 793
    :cond_2d
    iget-object v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v10, 0x7f0a00bf

    invoke-virtual {v9, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/player/PlayerView;->requestForceLayout(Landroid/view/View;)V

    .line 794
    const-wide/16 v9, 0x0

    cmp-long v9, v1, v9

    if-ltz v9, :cond_71

    iget-wide v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-lez v9, :cond_71

    .line 795
    iget-object v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentTime:Landroid/widget/TextView;

    iget-object v10, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const-wide/16 v11, 0x3e8

    div-long v11, v1, v11

    invoke-static {v10, v11, v12}, Lcom/samsung/musicplus/util/UiUtils;->makeTimeString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 796
    const-wide/16 v9, 0x3e8

    mul-long/2addr v9, v1

    iget-wide v11, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    div-long/2addr v9, v11

    long-to-int v3, v9

    .line 797
    .local v3, "progress":I
    iget-object v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v9, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 798
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->setCurrentTimeTalkback()V

    .line 800
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v9

    if-nez v9, :cond_9b

    .line 801
    const-wide/16 v4, 0x1f4

    goto :goto_6

    .line 782
    .end local v1    # "pos":J
    .end local v3    # "progress":I
    :cond_6e
    iget-wide v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPosOverride:J

    goto :goto_22

    .line 805
    .restart local v1    # "pos":J
    :cond_71
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateTotalTime()Z

    move-result v9

    if-nez v9, :cond_9b

    .line 810
    iget-object v10, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentTime:Landroid/widget/TextView;

    const-wide/16 v11, 0x0

    cmp-long v9, v1, v11

    if-lez v9, :cond_c3

    iget-object v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const-wide/16 v11, 0x3e8

    div-long v11, v1, v11

    invoke-static {v9, v11, v12}, Lcom/samsung/musicplus/util/UiUtils;->makeTimeString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v9

    :goto_89
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 814
    iget-object v10, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    iget-wide v11, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    const-wide/16 v13, 0x0

    cmp-long v9, v11, v13

    if-lez v9, :cond_c6

    const/16 v9, 0x3e8

    :goto_98
    invoke-virtual {v10, v9}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 818
    :cond_9b
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->setCurrentTimeTalkback()V

    .line 822
    const-wide/16 v9, 0x3e8

    const-wide/16 v11, 0x3e8

    rem-long v11, v1, v11

    sub-long v4, v9, v11

    .line 826
    .local v4, "remaining":J
    iget-object v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v9}, Landroid/widget/SeekBar;->getWidth()I

    move-result v8

    .line 827
    .local v8, "width":I
    if-nez v8, :cond_b0

    .line 828
    const/16 v8, 0x140

    .line 831
    :cond_b0
    iget-wide v9, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    int-to-long v11, v8

    div-long v6, v9, v11

    .line 832
    .local v6, "smoothrefreshtime":J
    cmp-long v9, v6, v4

    if-gtz v9, :cond_6

    .line 835
    const-wide/16 v9, 0x14

    cmp-long v9, v6, v9

    if-gez v9, :cond_c8

    .line 836
    const-wide/16 v4, 0x14

    goto/16 :goto_6

    .line 810
    .end local v4    # "remaining":J
    .end local v6    # "smoothrefreshtime":J
    .end local v8    # "width":I
    :cond_c3
    const-string v9, "--:--"

    goto :goto_89

    .line 814
    :cond_c6
    const/4 v9, 0x0

    goto :goto_98

    .restart local v4    # "remaining":J
    .restart local v6    # "smoothrefreshtime":J
    .restart local v8    # "width":I
    :cond_c8
    move-wide v4, v6

    .line 838
    goto/16 :goto_6
.end method

.method protected requestForceLayout(Landroid/view/View;)V
    .registers 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 175
    if-eqz p1, :cond_5

    .line 176
    invoke-virtual {p1}, Landroid/view/View;->forceLayout()V

    .line 178
    :cond_5
    return-void
.end method

.method protected requestShowLyricView()V
    .registers 1

    .prologue
    .line 460
    return-void
.end method

.method public setAlbumtViewVisibility(Z)V
    .registers 2
    .param p1, "showing"    # Z

    .prologue
    .line 1299
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    .line 1300
    return-void
.end method

.method protected setBackground(Landroid/graphics/Bitmap;)V
    .registers 2
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    .line 217
    return-void
.end method

.method protected setNextPrevListener(Landroid/view/View;Landroid/view/View;)V
    .registers 6
    .param p1, "prev"    # Landroid/view/View;
    .param p2, "next"    # Landroid/view/View;

    .prologue
    .line 314
    new-instance v0, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;

    invoke-direct {v0}, Lcom/samsung/musicplus/widget/ConvertTouchEventListener;-><init>()V

    .line 315
    .local v0, "key":Lcom/samsung/musicplus/widget/ConvertTouchEventListener;
    new-instance v1, Lcom/samsung/musicplus/widget/control/ForwardRewindListener;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/samsung/musicplus/widget/control/ForwardRewindListener;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mFfRewTouchListener:Lcom/samsung/musicplus/widget/control/ForwardRewindListener;

    .line 316
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 317
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mFfRewTouchListener:Lcom/samsung/musicplus/widget/control/ForwardRewindListener;

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 318
    invoke-virtual {p2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 319
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mFfRewTouchListener:Lcom/samsung/musicplus/widget/control/ForwardRewindListener;

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 320
    return-void
.end method

.method protected setPlayButtonImage(I)V
    .registers 3
    .param p1, "resId"    # I

    .prologue
    .line 289
    iput p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlayImageResource:I

    .line 290
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    .line 291
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 293
    :cond_b
    return-void
.end method

.method protected setSeekBar(Landroid/widget/SeekBar;)V
    .registers 2
    .param p1, "v"    # Landroid/widget/SeekBar;

    .prologue
    .line 1236
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    .line 1237
    return-void
.end method

.method protected final setTheme(I)V
    .registers 2
    .param p1, "theme"    # I

    .prologue
    .line 301
    iput p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mTheme:I

    .line 302
    return-void
.end method

.method protected setThumbNailSize(I)V
    .registers 2
    .param p1, "size"    # I

    .prologue
    .line 1072
    iput p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbSize:I

    .line 1073
    return-void
.end method

.method protected setTitleScroll(Z)V
    .registers 3
    .param p1, "enable"    # Z

    .prologue
    .line 989
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    .line 990
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 992
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    if-eqz v0, :cond_12

    .line 993
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mArtist:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 995
    :cond_12
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbum:Landroid/widget/TextView;

    if-eqz v0, :cond_1b

    .line 996
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbum:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 998
    :cond_1b
    return-void
.end method

.method protected setVisibleIfLyricOn()V
    .registers 1

    .prologue
    .line 472
    return-void
.end method

.method public showPrepareLoading(Z)V
    .registers 5
    .param p1, "isLocalSong"    # Z

    .prologue
    const/4 v2, 0x0

    .line 905
    const-string v0, "MusicUi"

    const-string v1, "showPrepareLoading"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsAlbumLoaded:Z

    .line 907
    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsPrepared:Z

    .line 908
    if-nez p1, :cond_1a

    .line 910
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v1, 0x7f0a004b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 912
    :cond_1a
    return-void
.end method

.method protected toggleLyricView()Z
    .registers 2

    .prologue
    .line 456
    const/4 v0, 0x1

    return v0
.end method

.method protected togglePlayerView()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 405
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->ensureList()V

    .line 407
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 424
    :cond_10
    :goto_10
    return-void

    .line 412
    :cond_11
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    if-eqz v0, :cond_29

    .line 413
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->isLyricViewShowing()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 414
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mKeepLyricShowingState:Z

    .line 415
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->toggleLyricView()Z

    .line 417
    :cond_20
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->prepareListView()V

    .line 418
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mNowPlayingListUpIn:Landroid/view/animation/Animation;

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/player/PlayerView;->startAnimation(Landroid/view/animation/Animation;Z)V

    goto :goto_10

    .line 420
    :cond_29
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->requestShowLyricView()V

    .line 421
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->prepareAlbumView()V

    .line 422
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mNowPlayingListDownOut:Landroid/view/animation/Animation;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/player/PlayerView;->startAnimation(Landroid/view/animation/Animation;Z)V

    goto :goto_10
.end method

.method protected togglePlayerViewWithoutAnimation()V
    .registers 4

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 475
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->ensureList()V

    .line 477
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1e

    .line 478
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->prepareCommonView()V

    .line 479
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 480
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    .line 481
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 488
    :goto_1d
    return-void

    .line 483
    :cond_1e
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->prepareCommonView()V

    .line 484
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 485
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    .line 486
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1d
.end method

.method public toggleRepeat()V
    .registers 1

    .prologue
    .line 618
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->toggleRepeat()V

    .line 619
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateRepeatIcon()V

    .line 620
    return-void
.end method

.method public toggleShuffle()V
    .registers 1

    .prologue
    .line 613
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->toggleShuffle()V

    .line 614
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateShuffleIcon()V

    .line 615
    return-void
.end method

.method protected updateAlbumArt(I)V
    .registers 3
    .param p1, "listType"    # I

    .prologue
    .line 1004
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumArt:Landroid/widget/ImageView;

    invoke-virtual {p0, v0, p1}, Lcom/samsung/musicplus/player/PlayerView;->updateAlbumArt(Landroid/widget/ImageView;I)V

    .line 1005
    return-void
.end method

.method protected updateAlbumArt(Landroid/widget/ImageView;I)V
    .registers 14
    .param p1, "iv"    # Landroid/widget/ImageView;
    .param p2, "listType"    # I

    .prologue
    const/4 v2, 0x0

    .line 1014
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getAlbumId()J

    move-result-wide v6

    .line 1016
    .local v6, "artId":J
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbSize:I

    invoke-static {p2, v0, v1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtCacheKey(ILjava/lang/Object;I)Ljava/lang/String;

    move-result-object v10

    .line 1017
    .local v10, "key":Ljava/lang/String;
    invoke-static {v10}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getSingleArtCache(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 1019
    .local v9, "d":Landroid/graphics/drawable/Drawable;
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1020
    if-eqz v9, :cond_46

    .line 1021
    invoke-virtual {p1, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1022
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsPrepared:Z

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/player/PlayerView;->updatePrepareLoading(ZZ)V

    .line 1024
    instance-of v0, v9, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_45

    .line 1025
    check-cast v9, Landroid/graphics/drawable/BitmapDrawable;

    .end local v9    # "d":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v9}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    .line 1026
    .local v8, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/player/PlayerView;->setBackground(Landroid/graphics/Bitmap;)V

    .line 1029
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_45

    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    if-eqz v0, :cond_45

    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailSelectorLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_45

    .line 1031
    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/player/PlayerView;->updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V

    .line 1047
    .end local v8    # "bitmap":Landroid/graphics/Bitmap;
    :cond_45
    :goto_45
    return-void

    .line 1040
    .restart local v9    # "d":Landroid/graphics/drawable/Drawable;
    :cond_46
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/player/PlayerView;->setBackground(Landroid/graphics/Bitmap;)V

    .line 1041
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1042
    const v0, 0x7f020028

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1043
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1045
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbSize:I

    iget-object v5, p0, Lcom/samsung/musicplus/player/PlayerView;->mViewUpdateHandler:Landroid/os/Handler;

    move v2, p2

    invoke-interface/range {v0 .. v5}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadArtwork(Landroid/content/Context;ILjava/lang/Object;ILandroid/os/Handler;)V

    goto :goto_45
.end method

.method public updateAlbumLoading(Z)V
    .registers 3
    .param p1, "albumParsed"    # Z

    .prologue
    .line 871
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsPrepared:Z

    invoke-virtual {p0, v0, p1}, Lcom/samsung/musicplus/player/PlayerView;->updatePrepareLoading(ZZ)V

    .line 872
    return-void
.end method

.method protected updateButtonThumbnailImage(Landroid/graphics/Bitmap;)V
    .registers 6
    .param p1, "source"    # Landroid/graphics/Bitmap;

    .prologue
    .line 566
    const-string v2, "MusicUi"

    const-string v3, "UpdateButtonThumbnailImage start!"

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0c0068

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 570
    .local v1, "thumbnailSize":I
    if-nez p1, :cond_23

    .line 571
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f02002a

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 575
    :cond_23
    const/4 v2, 0x1

    invoke-static {p1, v1, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 578
    .local v0, "bm":Landroid/graphics/Bitmap;
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mThumbnailImageView:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 579
    return-void
.end method

.method public updateControllerView(I)V
    .registers 4
    .param p1, "listType"    # I

    .prologue
    const/4 v1, 0x0

    .line 1084
    iget v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentListType:I

    if-eq v0, p1, :cond_7

    .line 1087
    iput p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mCurrentListType:I

    .line 1090
    :cond_7
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPrev:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1091
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mNext:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1093
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    if-eqz v0, :cond_1e

    .line 1094
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1097
    :cond_1e
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_33

    .line 1098
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 1099
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1101
    :cond_33
    return-void
.end method

.method public updateNowPlayingList(Landroid/content/Intent;)V
    .registers 6
    .param p1, "i"    # Landroid/content/Intent;

    .prologue
    .line 603
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    .line 605
    .local v1, "manager":Landroid/app/FragmentManager;
    const-string v2, "now_playing_list"

    invoke-virtual {v1, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 606
    .local v0, "fg":Landroid/app/Fragment;
    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroid/app/Fragment;->isResumed()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 607
    const-string v2, "MusicUi"

    const-string v3, "now playing view update!"

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    check-cast v0, Lcom/samsung/musicplus/player/NowPlayingListFragment;

    .end local v0    # "fg":Landroid/app/Fragment;
    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->updateNowPlayingTitle(Landroid/content/Intent;)V

    .line 610
    :cond_22
    return-void
.end method

.method public updateNowPlayingListView()V
    .registers 4

    .prologue
    const/4 v2, 0x4

    const/4 v1, 0x0

    .line 587
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumViewShowing:Z

    if-eqz v0, :cond_15

    .line 588
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 589
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    if-eqz v0, :cond_14

    .line 590
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 597
    :cond_14
    :goto_14
    return-void

    .line 593
    :cond_15
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerView;->ensureList()V

    .line 594
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mAlbumView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 595
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mListContainer:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_14
.end method

.method public updatePlayState(Z)V
    .registers 5
    .param p1, "isPlaying"    # Z

    .prologue
    .line 1108
    if-eqz p1, :cond_29

    .line 1109
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    const v1, 0x7f020046

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1110
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0086

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1116
    :goto_18
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 1117
    if-eqz p1, :cond_28

    .line 1118
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mSeekBar:Landroid/widget/SeekBar;

    const/16 v1, 0x80

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/SeekBar;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    .line 1120
    :cond_28
    return-void

    .line 1112
    :cond_29
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    const v1, 0x7f02004a

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1113
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mPlay:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0085

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_18
.end method

.method public updatePrepareLoading(Z)V
    .registers 3
    .param p1, "prepared"    # Z

    .prologue
    .line 860
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsAlbumLoaded:Z

    invoke-virtual {p0, p1, v0}, Lcom/samsung/musicplus/player/PlayerView;->updatePrepareLoading(ZZ)V

    .line 861
    return-void
.end method

.method public updatePrepareLoading(ZZ)V
    .registers 7
    .param p1, "prepared"    # Z
    .param p2, "albumParsed"    # Z

    .prologue
    .line 883
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsPrepared:Z

    .line 884
    iput-boolean p2, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsAlbumLoaded:Z

    .line 886
    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updatePrepareLoading mIsAlbumLoaded : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsAlbumLoaded:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mIsPrepared : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mIsPrepared:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    if-eqz p2, :cond_3d

    if-eqz p1, :cond_3d

    .line 890
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mParentView:Landroid/view/View;

    const v2, 0x7f0a004b

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 891
    .local v0, "v":Landroid/view/View;
    if-eqz v0, :cond_3d

    .line 892
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 895
    .end local v0    # "v":Landroid/view/View;
    :cond_3d
    return-void
.end method

.method public updateRepeatIcon()V
    .registers 4

    .prologue
    .line 637
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    .line 657
    :goto_4
    return-void

    .line 641
    :cond_5
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getRepeat()I

    move-result v0

    packed-switch v0, :pswitch_data_52

    goto :goto_4

    .line 643
    :pswitch_d
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    const v1, 0x7f020078

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 644
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008c

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 647
    :pswitch_24
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    const v1, 0x7f020076

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 648
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 651
    :pswitch_3b
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    const v1, 0x7f020077

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 652
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mRepeatButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 641
    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_d
        :pswitch_24
        :pswitch_3b
    .end packed-switch
.end method

.method public updateShuffleIcon()V
    .registers 4

    .prologue
    .line 623
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    .line 634
    :goto_4
    return-void

    .line 627
    :cond_5
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getShuffle()I

    move-result v0

    if-nez v0, :cond_22

    .line 631
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    const v1, 0x7f020079

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 632
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0089

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 628
    :cond_22
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    const v1, 0x7f02007a

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 629
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mShuffleButton:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0088

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_4
.end method

.method public updateSongInfo()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 946
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/PlayerView;->initializeTitleView(Z)V

    .line 947
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerView;->mTextUpdateHandler:Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/PlayerView$TextUpdateHandler;->updateText()V

    .line 948
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/PlayerView;->setTitleScroll(Z)V

    .line 949
    return-void
.end method

.method public updateTotalTime()Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 931
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mTotalTime:Landroid/widget/TextView;

    if-nez v1, :cond_6

    .line 939
    :cond_5
    :goto_5
    return v0

    .line 935
    :cond_6
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getDuration()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    .line 936
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mTotalTime:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    iget-wide v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-static {v2, v3, v4}, Lcom/samsung/musicplus/util/UiUtils;->makeTimeString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 937
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mTotalTime:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerView;->mTotalTime:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/musicplus/util/UiUtils;->getDurationTalkback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 939
    iget-wide v1, p0, Lcom/samsung/musicplus/player/PlayerView;->mDuration:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_5

    const/4 v0, 0x1

    goto :goto_5
.end method

.method protected updateTrackAllInfo()V
    .registers 2

    .prologue
    .line 918
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v0

    .line 919
    .local v0, "listType":I
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->updateControllerView(I)V

    .line 920
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerView;->updateAlbumArt(I)V

    .line 921
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateSongInfo()V

    .line 922
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerView;->updateTotalTime()Z

    .line 923
    return-void
.end method
