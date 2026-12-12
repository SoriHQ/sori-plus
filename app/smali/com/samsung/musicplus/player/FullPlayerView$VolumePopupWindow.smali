.class Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;
.super Ljava/lang/Object;
.source "FullPlayerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/FullPlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VolumePopupWindow"
.end annotation


# static fields
.field private static final EAR_SHOCK_VOLUME_VALUE:I = 0xa


# instance fields
.field private mPopupWindowDmr:Landroid/widget/PopupWindow;

.field private mPopupWindowNormal:Landroid/widget/PopupWindow;

.field private mRootView:Landroid/view/View;

.field private mSoundAliveButton:Landroid/view/View;

.field private mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

.field private mVolumeText:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;

.field private x:I

.field private y:I


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/content/Context;Landroid/view/View;I)V
    .registers 13
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "root"    # Landroid/view/View;
    .param p4, "maxVolume"    # I

    .prologue
    const v7, 0x7f0c0069

    .line 2404
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2405
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 2406
    .local v2, "r":Landroid/content/res/Resources;
    iput-object p3, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mRootView:Landroid/view/View;

    .line 2409
    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    .line 2410
    .local v4, "width":I
    const v5, 0x7f0c006a

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 2413
    .local v1, "height":I
    iget-object v5, p1, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    const-string v6, "window"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager;

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 2415
    .local v0, "display":Landroid/view/Display;
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 2416
    .local v3, "size":Landroid/graphics/Point;
    invoke-virtual {v0, v3}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 2418
    iget v5, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    sub-int/2addr v5, v6

    const v6, 0x7f0c006c

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    sub-int/2addr v5, v6

    iput v5, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->x:I

    .line 2420
    const v5, 0x7f0c006b

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->y:I

    .line 2422
    invoke-direct {p0, v4, v1, p4}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->initNormal(III)V

    .line 2423
    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/content/Context;Landroid/view/View;ILcom/samsung/musicplus/player/FullPlayerView$1;)V
    .registers 6
    .param p1, "x0"    # Lcom/samsung/musicplus/player/FullPlayerView;
    .param p2, "x1"    # Landroid/content/Context;
    .param p3, "x2"    # Landroid/view/View;
    .param p4, "x3"    # I
    .param p5, "x4"    # Lcom/samsung/musicplus/player/FullPlayerView$1;

    .prologue
    .line 2385
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;-><init>(Lcom/samsung/musicplus/player/FullPlayerView;Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method

.method private initNormal(III)V
    .registers 8
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "maxVolume"    # I

    .prologue
    .line 2426
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v1, v1, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f04004a

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 2428
    .local v0, "v":Landroid/view/View;
    new-instance v1, Landroid/widget/PopupWindow;

    const/4 v2, 0x0

    invoke-direct {v1, v0, p1, p2, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowNormal:Landroid/widget/PopupWindow;

    .line 2431
    const v1, 0x7f0a00e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mSoundAliveButton:Landroid/view/View;

    .line 2432
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mSoundAliveButton:Landroid/view/View;

    new-instance v2, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow$1;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow$1;-><init>(Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2442
    const v1, 0x7f0a00e3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    .line 2443
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mVolumeChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;
    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$3700(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 2444
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    invoke-virtual {v1, p3}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->setMax(I)V

    .line 2445
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/sori/shim/S;->ProgressBar_setDualColorProgress(Landroid/widget/ProgressBar;I)Z

    .line 2446
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v2, v2, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020097

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->setDualProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2447
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isAudioShockWarningEnabled()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->setVolumeSeekbarDualMode(Z)V

    .line 2449
    const v1, 0x7f0a00e2

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumeText:Landroid/widget/TextView;

    .line 2450
    return-void
.end method


# virtual methods
.method public getSoundAliveButton()Landroid/view/View;
    .registers 2

    .prologue
    .line 2493
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mSoundAliveButton:Landroid/view/View;

    return-object v0
.end method

.method public getVolumeSeekBar()Landroid/view/View;
    .registers 2

    .prologue
    .line 2497
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    return-object v0
.end method

.method public hide()V
    .registers 2

    .prologue
    .line 2470
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->isVisibleNormalVolumePanel()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2471
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowNormal:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 2473
    :cond_b
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowDmr:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowDmr:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 2475
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowDmr:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 2477
    :cond_1c
    return-void
.end method

.method public isVisibleNormalVolumePanel()Z
    .registers 2

    .prologue
    .line 2501
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowNormal:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowNormal:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public setVolume(I)V
    .registers 7
    .param p1, "volume"    # I

    .prologue
    .line 2453
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->setProgressAndThumb(I)V

    .line 2454
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumeText:Landroid/widget/TextView;

    const-string v1, "%d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    invoke-virtual {v4}, Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;->getProgress()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2455
    return-void
.end method

.method public setVolumeSeekbarDualMode(Z)V
    .registers 3
    .param p1, "b"    # Z

    .prologue
    .line 2506
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    invoke-static {v0, p1}, Lcom/sori/shim/S;->ProgressBar_setUseDualColorProgressBar(Landroid/widget/ProgressBar;Z)V

    .line 2507
    return-void
.end method

.method public showNormal()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 2458
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v0, v0, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isAllSoundOff(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 2461
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    # getter for: Lcom/samsung/musicplus/player/FullPlayerView;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$200(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v2, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->adjustStreamVolume(III)V

    .line 2467
    :goto_15
    return-void

    .line 2465
    :cond_16
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mVolumePopupSeekBar:Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isAudioShockWarningEnabled()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/sori/shim/S;->ProgressBar_setUseDualColorProgressBar(Landroid/widget/ProgressBar;Z)V

    .line 2466
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowNormal:Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mRootView:Landroid/view/View;

    const/16 v2, 0x33

    iget v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->x:I

    iget v4, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->y:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    goto :goto_15
.end method

.method public toggleNormal()V
    .registers 4

    .prologue
    .line 2480
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->isVisibleNormalVolumePanel()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 2481
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->getSoundAliveButton()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 2482
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.DISPLAY_AUDIO_EFFECT_CONTROL_PANEL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2483
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.media.extra.AUDIO_SESSION"

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getAudioSessionId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2484
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v1, v1, Lcom/samsung/musicplus/player/FullPlayerView;->mContext:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 2486
    .end local v0    # "i":Landroid/content/Intent;
    :cond_2a
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->mPopupWindowNormal:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 2490
    :goto_2f
    return-void

    .line 2488
    :cond_30
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/FullPlayerView$VolumePopupWindow;->showNormal()V

    goto :goto_2f
.end method
