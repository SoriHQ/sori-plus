.class public Lcom/samsung/musicplus/player/PlayerActivity;
.super Lcom/samsung/musicplus/MusicBaseActivity;
.source "PlayerActivity.java"

# interfaces
.implements Lcom/samsung/musicplus/util/UiUtils$Defs;
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;


# static fields
.field public static final LAUNCH_SET_AS:Ljava/lang/String; = "com.sec.android.music.intent.action.LAUNCH_SET_AS"

.field private static final MAX_STREAM_VOLUME:I = 0xf

.field private static final MIN_STREAM_VOLUME:I = 0x0

.field private static final OPTION_MENU_STATE:Ljava/lang/String; = "option_menu_show"

.field private static final REQ_CODE_SEND_TO_OTHER_DEVICE:I = 0x1

.field private static final SELECTED_ID:Ljava/lang/String; = "selected_id"

.field private static final TAG:Ljava/lang/String; = "MusicUi"


# instance fields
.field private mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

.field private final mAudioReceiver:Landroid/content/BroadcastReceiver;

.field private final mEasyModeReceiver:Landroid/content/BroadcastReceiver;

.field private final mHdmiReceiver:Landroid/content/BroadcastReceiver;

.field private mIsOptionMenuShown:Z

.field private mIsShowingMenu:Z

.field private mIsVolumeMute:Z

.field private mMenuButton:Landroid/widget/ImageView;

.field private mMenuDivider:Landroid/widget/ImageView;

.field private mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

.field mPopupMenu:Landroid/widget/PopupMenu;

.field private mSelectedId:J

.field private mVolumeUpdateBlock:Z

.field private final mVolumeUpdateBlockHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 75
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;-><init>()V

    .line 136
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsOptionMenuShown:Z

    .line 488
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z

    .line 592
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlock:Z

    .line 594
    new-instance v0, Lcom/samsung/musicplus/player/PlayerActivity$6;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerActivity$6;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlockHandler:Landroid/os/Handler;

    .line 744
    iput-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsVolumeMute:Z

    .line 746
    new-instance v0, Lcom/samsung/musicplus/player/PlayerActivity$7;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerActivity$7;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioReceiver:Landroid/content/BroadcastReceiver;

    .line 801
    new-instance v0, Lcom/samsung/musicplus/player/PlayerActivity$8;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerActivity$8;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mHdmiReceiver:Landroid/content/BroadcastReceiver;

    .line 821
    new-instance v0, Lcom/samsung/musicplus/player/PlayerActivity$9;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/PlayerActivity$9;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mEasyModeReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/player/PlayerActivity;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPause:Z

    return v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/player/PlayerActivity;)Landroid/widget/ImageView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/player/PlayerActivity;)Landroid/widget/ImageView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuDivider:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/player/PlayerActivity;Landroid/view/View;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;
    .param p1, "x1"    # Landroid/view/View;

    .prologue
    .line 75
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/PlayerActivity;->showOptionsMenu(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$302(Lcom/samsung/musicplus/player/PlayerActivity;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;
    .param p1, "x1"    # Z

    .prologue
    .line 75
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z

    return p1
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/player/PlayerActivity;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPause:Z

    return v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/player/PlayerActivity;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlock:Z

    return v0
.end method

.method static synthetic access$602(Lcom/samsung/musicplus/player/PlayerActivity;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;
    .param p1, "x1"    # Z

    .prologue
    .line 75
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlock:Z

    return p1
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/library/music/audio/SecAudioManager;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    return-object v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/player/PlayerActivity;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsVolumeMute:Z

    return v0
.end method

.method static synthetic access$802(Lcom/samsung/musicplus/player/PlayerActivity;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;
    .param p1, "x1"    # Z

    .prologue
    .line 75
    iput-boolean p1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsVolumeMute:Z

    return p1
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/player/PlayerActivity;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/PlayerActivity;

    .prologue
    .line 75
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->hideOptionsMenu()V

    return-void
.end method

.method private handleVolumeKey(ILandroid/view/KeyEvent;)Z
    .registers 8
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x0

    .line 709
    const/4 v0, 0x0

    .line 710
    .local v0, "consumed":Z
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->isSideCastView()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 729
    :goto_a
    return v1

    .line 715
    :cond_b
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlock:Z

    .line 716
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlockHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 717
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlockHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x1f4

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 719
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerActivity;->isVolumeUp(ILandroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 720
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->volumeUp()V

    .line 721
    const/4 v0, 0x1

    :cond_26
    :goto_26
    move v1, v0

    .line 729
    goto :goto_a

    .line 722
    :cond_28
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerActivity;->isVolumeDown(ILandroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 723
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->volumeDown()V

    .line 724
    const/4 v0, 0x1

    goto :goto_26

    .line 725
    :cond_35
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/PlayerActivity;->isVolumeMute(I)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 726
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->toggleMute()V

    .line 727
    const/4 v0, 0x1

    goto :goto_26
.end method

.method private hideOptionsMenu()V
    .registers 2

    .prologue
    .line 529
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPopupMenu:Landroid/widget/PopupMenu;

    if-eqz v0, :cond_9

    .line 530
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPopupMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->dismiss()V

    .line 532
    :cond_9
    return-void
.end method

.method private initializeViews()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 535
    const v3, 0x7f0a00bd

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/player/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 536
    .local v1, "root":Landroid/view/View;
    new-instance v3, Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {v3, p0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    .line 538
    const v3, 0x7f0a00d3

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuDivider:Landroid/widget/ImageView;

    .line 539
    const v3, 0x7f0a00c9

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    .line 540
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    if-eqz v3, :cond_3d

    .line 541
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    new-instance v4, Lcom/samsung/musicplus/player/PlayerActivity$4;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/player/PlayerActivity$4;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 554
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    new-instance v4, Lcom/samsung/musicplus/player/PlayerActivity$5;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/player/PlayerActivity$5;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 567
    :cond_3d
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_6f

    .line 568
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v0, v3, Landroid/content/res/Configuration;->orientation:I

    .line 569
    .local v0, "orientation":I
    const/4 v3, 0x2

    if-ne v0, v3, :cond_6c

    const/4 v2, 0x4

    .line 572
    .local v2, "visibility":I
    :goto_59
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuDivider:Landroid/widget/ImageView;

    if-eqz v3, :cond_62

    .line 573
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuDivider:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 575
    :cond_62
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    if-eqz v3, :cond_6b

    .line 576
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 586
    .end local v0    # "orientation":I
    .end local v2    # "visibility":I
    :cond_6b
    :goto_6b
    return-void

    .line 569
    .restart local v0    # "orientation":I
    :cond_6c
    const/16 v2, 0x8

    goto :goto_59

    .line 579
    .end local v0    # "orientation":I
    :cond_6f
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuDivider:Landroid/widget/ImageView;

    if-eqz v3, :cond_78

    .line 580
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuDivider:Landroid/widget/ImageView;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 582
    :cond_78
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    if-eqz v3, :cond_6b

    .line 583
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_6b
.end method

.method private isVolumeDown(ILandroid/view/KeyEvent;)Z
    .registers 6
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 692
    const/4 v0, 0x0

    .line 693
    .local v0, "down":Z
    const/16 v1, 0x19

    if-eq p1, v1, :cond_9

    const/16 v1, 0xf2

    if-ne p1, v1, :cond_b

    .line 694
    :cond_9
    const/4 v0, 0x1

    .line 701
    :cond_a
    :goto_a
    return v0

    .line 695
    :cond_b
    const/16 v1, 0xa9

    if-ne p1, v1, :cond_a

    .line 697
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v1

    const/16 v2, 0x222

    if-ne v1, v2, :cond_a

    .line 698
    const/4 v0, 0x1

    goto :goto_a
.end method

.method private isVolumeEvent(ILandroid/view/KeyEvent;)Z
    .registers 4
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 675
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerActivity;->isVolumeUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerActivity;->isVolumeDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/PlayerActivity;->isVolumeMute(I)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method private isVolumeMute(I)Z
    .registers 3
    .param p1, "keyCode"    # I

    .prologue
    .line 705
    const/16 v0, 0x5b

    if-eq p1, v0, :cond_8

    const/16 v0, 0xa4

    if-ne p1, v0, :cond_a

    :cond_8
    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private isVolumeUp(ILandroid/view/KeyEvent;)Z
    .registers 6
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 679
    const/4 v0, 0x0

    .line 680
    .local v0, "up":Z
    const/16 v1, 0x18

    if-eq p1, v1, :cond_9

    const/16 v1, 0xf3

    if-ne p1, v1, :cond_b

    .line 681
    :cond_9
    const/4 v0, 0x1

    .line 688
    :cond_a
    :goto_a
    return v0

    .line 682
    :cond_b
    const/16 v1, 0xa8

    if-ne p1, v1, :cond_a

    .line 684
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v1

    const/16 v2, 0x221

    if-ne v1, v2, :cond_a

    .line 685
    const/4 v0, 0x1

    goto :goto_a
.end method

.method private launchSetAs()V
    .registers 7

    .prologue
    .line 453
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentUri()Ljava/lang/String;

    move-result-object v3

    .line 454
    .local v3, "url":Ljava/lang/String;
    if-nez v3, :cond_e

    .line 455
    const-string v4, "MusicUi"

    const-string v5, "launchSetAs - getCurrentUri == null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    :goto_d
    return-void

    .line 458
    :cond_e
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 460
    .local v2, "uri":Landroid/net/Uri;
    if-nez v2, :cond_1c

    .line 461
    const-string v4, "MusicUi"

    const-string v5, "launchSetAs - uri == null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    .line 470
    :cond_1c
    sget-boolean v4, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    if-eqz v4, :cond_39

    .line 471
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-direct {v1, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 477
    .local v1, "i":Landroid/content/Intent;
    :goto_27
    :try_start_27
    const-string v4, "extra_uri"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 478
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_27 .. :try_end_2f} :catch_30
    .catch Ljava/lang/NullPointerException; {:try_start_27 .. :try_end_2f} :catch_41

    goto :goto_d

    .line 479
    :catch_30
    move-exception v0

    .line 480
    .local v0, "e1":Landroid/content/ActivityNotFoundException;
    const-string v4, "MusicUi"

    const-string v5, "SetAs - ActivityNotFoundException "

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    .line 473
    .end local v0    # "e1":Landroid/content/ActivityNotFoundException;
    .end local v1    # "i":Landroid/content/Intent;
    :cond_39
    new-instance v1, Landroid/content/Intent;

    const-string v4, "com.sec.android.music.intent.action.LAUNCH_SET_AS"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .restart local v1    # "i":Landroid/content/Intent;
    goto :goto_27

    .line 481
    :catch_41
    move-exception v0

    .line 482
    .local v0, "e1":Ljava/lang/NullPointerException;
    const-string v4, "MusicUi"

    const-string v5, "SetAs - NullPointerException, uri is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d
.end method

.method private prepareLocalOptions(Landroid/view/Menu;Ljava/lang/String;)V
    .registers 16
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "filePath"    # Ljava/lang/String;

    .prologue
    const v12, 0x7f0a011d

    const v11, 0x7f0a011a

    const/4 v10, 0x0

    const/4 v9, 0x1

    .line 325
    const/4 v6, 0x0

    .line 326
    .local v6, "isDrm":Z
    const/4 v4, 0x1

    .line 327
    .local v4, "enableRingtone":Z
    const/4 v3, 0x0

    .line 329
    .local v3, "drmManager":Lcom/samsung/library/music/drm/DrmManager;
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 330
    .local v2, "context":Landroid/content/Context;
    invoke-static {v2}, Lcom/samsung/library/music/drm/DrmManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/drm/DrmManager;

    move-result-object v3

    .line 331
    invoke-virtual {v3, p2}, Lcom/samsung/library/music/drm/DrmManager;->isDrm(Ljava/lang/String;)Z

    move-result v6

    .line 333
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v0

    .line 334
    .local v0, "audioId":J
    const-wide/16 v7, 0x0

    cmp-long v7, v0, v7

    if-lez v7, :cond_5a

    .line 335
    invoke-interface {p1, v12}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 340
    :goto_28
    if-eqz v6, :cond_30

    .line 341
    invoke-virtual {v3, p2}, Lcom/samsung/library/music/drm/DrmManager;->getOptionInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$OptionInfo;

    move-result-object v5

    .line 342
    .local v5, "info":Lcom/samsung/library/music/drm/DrmManager$OptionInfo;
    iget-boolean v4, v5, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;->ringtone:Z

    .line 345
    .end local v5    # "info":Lcom/samsung/library/music/drm/DrmManager$OptionInfo;
    :cond_30
    if-eqz v4, :cond_45

    .line 346
    invoke-static {v2, p2}, Lcom/samsung/musicplus/util/UiUtils;->isPossibleSetAsRingtone(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    .line 348
    if-eqz v4, :cond_6a

    .line 349
    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isKnoxModeOn()Z

    move-result v7

    if-eqz v7, :cond_62

    .line 350
    invoke-interface {p1, v11}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v10}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 360
    :cond_45
    :goto_45
    const v7, 0x7f0a0118

    invoke-interface {p1, v7}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 361
    const v7, 0x7f0a012b

    invoke-interface {p1, v7}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 363
    return-void

    .line 337
    :cond_5a
    invoke-interface {p1, v12}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v10}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_28

    .line 352
    :cond_62
    invoke-interface {p1, v11}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_45

    .line 355
    :cond_6a
    invoke-interface {p1, v11}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v7, v10}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_45
.end method

.method private prepareOptionMenu(Landroid/view/Menu;)V
    .registers 5
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v2, 0x0

    .line 314
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentPath()Ljava/lang/String;

    move-result-object v0

    .line 316
    .local v0, "filePath":Ljava/lang/String;
    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isLocalContents(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 317
    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->prepareLocalOptions(Landroid/view/Menu;Ljava/lang/String;)V

    .line 322
    :goto_e
    return-void

    .line 319
    :cond_f
    const v1, 0x7f0a011a

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 320
    const v1, 0x7f0a011d

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_e
.end method

.method private registerAudioReceiver()V
    .registers 3

    .prologue
    .line 733
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 734
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 735
    const-string v1, "android.media.RINGER_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 736
    const-string v1, "com.samsung.musicplus.action.AUDIO_PATH_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 737
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 738
    return-void
.end method

.method private registerEasyModeReceiver()V
    .registers 6

    .prologue
    .line 811
    const-string v3, "MusicUi"

    const-string v4, "registerEasyModeReceiver()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 814
    .local v2, "f":Landroid/content/IntentFilter;
    const-string v0, "com.android.launcher.action.EASY_MODE_CHANGE"

    .line 815
    .local v0, "ACTION_EASY_MODE_CHANGED":Ljava/lang/String;
    const-string v1, "com.android.launcher.action.EASY_MODE_CHANGE_MUSIC"

    .line 817
    .local v1, "ACTION_MUSIC_EASY_MODE_CHANGED":Ljava/lang/String;
    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 818
    invoke-virtual {v2, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 819
    iget-object v3, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mEasyModeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v2}, Lcom/samsung/musicplus/player/PlayerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 820
    return-void
.end method

.method private registerHdmiReceiver()V
    .registers 4

    .prologue
    .line 797
    const-string v0, "MusicUi"

    const-string v1, "registerHdmiReceiver()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mHdmiReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.HDMI_PLUGGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 799
    return-void
.end method

.method private showOptionsMenu(Landroid/view/View;)V
    .registers 8
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v5, 0x0

    .line 491
    if-eqz p1, :cond_7

    iget-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z

    if-eqz v2, :cond_8

    .line 526
    :cond_7
    :goto_7
    return-void

    .line 495
    :cond_8
    new-instance v2, Landroid/widget/PopupMenu;

    invoke-direct {v2, p0, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPopupMenu:Landroid/widget/PopupMenu;

    .line 496
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPopupMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v2}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    .line 497
    .local v1, "menu":Landroid/view/Menu;
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    .line 498
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 499
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPopupMenu:Landroid/widget/PopupMenu;

    new-instance v3, Lcom/samsung/musicplus/player/PlayerActivity$2;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/player/PlayerActivity$2;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 505
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPopupMenu:Landroid/widget/PopupMenu;

    new-instance v3, Lcom/samsung/musicplus/player/PlayerActivity$3;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/player/PlayerActivity$3;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/PopupMenu;->setOnDismissListener(Landroid/widget/PopupMenu$OnDismissListener;)V

    .line 512
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_41

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_41

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_44

    .line 513
    :cond_41
    iput-boolean v5, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z

    goto :goto_7

    .line 517
    :cond_44
    :try_start_44
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPopupMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v2}, Landroid/widget/PopupMenu;->show()V

    .line 518
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z
    :try_end_4c
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_44 .. :try_end_4c} :catch_4d

    goto :goto_7

    .line 519
    :catch_4d
    move-exception v0

    .line 521
    .local v0, "e":Landroid/view/WindowManager$BadTokenException;
    const-string v2, "MusicUi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "showOptionsMenu() trying to option menu but it\'s bad token. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/view/WindowManager$BadTokenException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    iput-boolean v5, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z

    goto :goto_7
.end method

.method private updatePlayerOptionsView()V
    .registers 2

    .prologue
    .line 201
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->updatePlayerOptionButtons()V

    .line 202
    return-void
.end method


# virtual methods
.method public hideAddToPlaylist()V
    .registers 3

    .prologue
    .line 842
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->hideAddToPlaylist(Z)V

    .line 843
    return-void
.end method

.method public hideVolumePanel()V
    .registers 2

    .prologue
    .line 846
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    .line 847
    return-void
.end method

.method protected launchDetailsInfo(I)V
    .registers 5
    .param p1, "listType"    # I

    .prologue
    .line 447
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 448
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "uri"

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 449
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->startActivity(Landroid/content/Intent;)V

    .line 450
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 424
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onActivityResult requestCode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " resultCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    packed-switch p1, :pswitch_data_2e

    .line 437
    :cond_25
    :goto_25
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/MusicBaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 438
    return-void

    .line 427
    :pswitch_29
    const/4 v0, -0x1

    if-ne p2, v0, :cond_25

    goto :goto_25

    .line 425
    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_29
    .end packed-switch
.end method

.method public onBackPressed()V
    .registers 3

    .prologue
    .line 254
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->isNowPlayingListShown()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 255
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->togglePlayerView()V

    .line 266
    :cond_11
    :goto_11
    return-void

    .line 259
    :cond_12
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->popBackStackImmediate()Z

    move-result v0

    if-nez v0, :cond_26

    .line 260
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->finish()V

    .line 261
    const/4 v0, 0x0

    const v1, 0x7f05000e

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->overridePendingTransition(II)V

    .line 263
    :cond_26
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    if-eqz v0, :cond_11

    .line 264
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->onBackPressed()V

    goto :goto_11
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 108
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 109
    if-eqz p1, :cond_16

    .line 111
    const-string v0, "selected_id"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mSelectedId:J

    .line 112
    const-string v0, "option_menu_show"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsOptionMenuShown:Z

    .line 114
    :cond_16
    const v0, 0x7f04003e

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->setContentView(I)V

    .line 115
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->setVolumeControlStream(I)V

    .line 117
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    .line 119
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->initializeViews()V

    .line 120
    sget-boolean v0, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    if-eqz v0, :cond_34

    .line 121
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->registerEasyModeReceiver()V

    .line 123
    :cond_34
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 279
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 280
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_15

    .line 281
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 283
    :cond_15
    const/4 v0, 0x0

    .line 288
    :goto_16
    return v0

    .line 287
    :cond_17
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f120008

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 288
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    goto :goto_16
.end method

.method protected onDestroy()V
    .registers 3

    .prologue
    .line 184
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlockHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 185
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->dismissVolumePanel()V

    .line 186
    sget-boolean v0, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    if-eqz v0, :cond_14

    .line 187
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mEasyModeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 190
    :cond_14
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onDestroy()V

    .line 191
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->onDestroy()V

    .line 192
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 8
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v4, 0x3

    const/4 v0, 0x1

    .line 603
    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onKeyDown keyCode : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    sparse-switch p1, :sswitch_data_9e

    .line 643
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerActivity;->isVolumeEvent(ILandroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_98

    .line 644
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/player/PlayerActivity;->handleVolumeKey(ILandroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_96

    .line 655
    :cond_29
    :goto_29
    return v0

    .line 606
    :sswitch_2a
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->toggleShuffle()V

    goto :goto_29

    .line 609
    :sswitch_30
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    goto :goto_29

    .line 612
    :sswitch_34
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 613
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->showOptionsMenu(Landroid/view/View;)V

    goto :goto_29

    .line 618
    :sswitch_40
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->isVisibleNormalVolumePanel()Z

    move-result v1

    if-eqz v1, :cond_98

    .line 619
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v1, v4}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v1

    if-eqz v1, :cond_5f

    .line 620
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->volumeDown()V

    .line 621
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->getVolumeSeekBar()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    goto :goto_29

    .line 623
    :cond_5f
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->getSoundAliveButton()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    goto :goto_29

    .line 631
    :sswitch_69
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->isVisibleNormalVolumePanel()Z

    move-result v1

    if-eqz v1, :cond_98

    .line 632
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v1, v4}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v1

    const/16 v2, 0xf

    if-eq v1, v2, :cond_29

    .line 633
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->getSoundAliveButton()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-nez v1, :cond_8c

    .line 634
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->volumeUp()V

    .line 636
    :cond_8c
    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->getVolumeSeekBar()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    goto :goto_29

    .line 650
    :cond_96
    const/4 v0, 0x0

    goto :goto_29

    .line 655
    :cond_98
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_29

    .line 604
    nop

    :sswitch_data_9e
    .sparse-switch
        0x13 -> :sswitch_69
        0x14 -> :sswitch_40
        0x29 -> :sswitch_34
        0x2f -> :sswitch_2a
        0x52 -> :sswitch_30
    .end sparse-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 6
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 660
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onKeyUp keyCode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 661
    packed-switch p1, :pswitch_data_3e

    .line 671
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    :goto_1f
    return v0

    .line 663
    :pswitch_20
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isTracking()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_3b

    .line 665
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->showOptionsMenu(Landroid/view/View;)V

    .line 667
    :cond_3b
    const/4 v0, 0x1

    goto :goto_1f

    .line 661
    nop

    :pswitch_data_3e
    .packed-switch 0x52
        :pswitch_20
    .end packed-switch
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 8
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 367
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v2

    sparse-switch v2, :sswitch_data_58

    .line 396
    :goto_9
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v2

    return v2

    .line 369
    :sswitch_e
    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/player/PlayerActivity;->moveTaskToBack(Z)Z

    .line 370
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->killMusicProcess()V

    goto :goto_9

    .line 373
    :sswitch_15
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->launchSetAs()V

    goto :goto_9

    .line 376
    :sswitch_19
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/player/PlayerActivity;->launchDetailsInfo(I)V

    goto :goto_9

    .line 379
    :sswitch_21
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mSelectedId:J

    .line 380
    new-array v1, v4, [J

    iget-wide v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mSelectedId:J

    aput-wide v2, v1, v5

    .line 383
    .local v1, "id":[J
    new-instance v2, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    array-length v3, v1

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v4

    invoke-direct {v2, v1, v3, v4, v5}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;-><init>([JIIZ)V

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v3

    const-string v4, "deleteDialog"

    invoke-virtual {v2, v3, v4}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_9

    .line 387
    .end local v1    # "id":[J
    :sswitch_41
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 388
    .local v0, "i":Landroid/content/Intent;
    const-string v2, "list_mode"

    const/16 v3, 0x15

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 390
    const-string v2, "header_mode"

    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 391
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_9

    .line 367
    :sswitch_data_58
    .sparse-switch
        0x7f0a0118 -> :sswitch_21
        0x7f0a011a -> :sswitch_15
        0x7f0a011d -> :sswitch_19
        0x7f0a0129 -> :sswitch_e
        0x7f0a012b -> :sswitch_41
    .end sparse-switch
.end method

.method protected onPause()V
    .registers 2

    .prologue
    .line 166
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onPause()V

    .line 167
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->onPause()V

    .line 168
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 3
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 293
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isEasyMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 294
    const/4 v0, 0x0

    .line 303
    :goto_b
    return v0

    .line 302
    :cond_c
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/PlayerActivity;->prepareOptionMenu(Landroid/view/Menu;)V

    .line 303
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    goto :goto_b
.end method

.method protected onReceivePlayerState(Landroid/content/Intent;)V
    .registers 7
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v4, 0x1

    .line 206
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onReceivePlayerState(Landroid/content/Intent;)V

    .line 208
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 209
    .local v0, "action":Ljava/lang/String;
    const-string v2, "com.android.music.metachanged"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 210
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListItemCount()I

    move-result v2

    if-nez v2, :cond_1a

    .line 213
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->finish()V

    .line 250
    :cond_19
    :goto_19
    return-void

    .line 216
    :cond_1a
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isLocalTrack()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->showPrepareLoading(Z)V

    .line 217
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateTrackAllInfo()V

    .line 218
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateStarredIcon()V

    .line 221
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    .line 222
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateNowPlayingList(Landroid/content/Intent;)V

    .line 225
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->startRequery()V

    .line 226
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPreparing()Z

    move-result v2

    if-nez v2, :cond_19

    .line 229
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->updatePrepareLoading(Z)V

    .line 230
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateNowPlayingList(Landroid/content/Intent;)V

    goto :goto_19

    .line 232
    :cond_4d
    const-string v2, "com.android.music.playstatechanged"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_64

    .line 233
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v1

    .line 234
    .local v1, "isPlaying":Z
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updatePlayState(Z)V

    .line 235
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateNowPlayingList(Landroid/content/Intent;)V

    goto :goto_19

    .line 236
    .end local v1    # "isPlaying":Z
    :cond_64
    const-string v2, "com.samsung.musicplus.action.PREPARE_COMPLETED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_77

    .line 237
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, v4}, Lcom/samsung/musicplus/player/FullPlayerView;->updatePrepareLoading(Z)V

    .line 238
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateNowPlayingList(Landroid/content/Intent;)V

    goto :goto_19

    .line 239
    :cond_77
    const-string v2, "com.samsung.musicplus.action.META_EDITED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8a

    .line 240
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateSongInfo()V

    .line 241
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2, p1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateNowPlayingList(Landroid/content/Intent;)V

    goto :goto_19

    .line 242
    :cond_8a
    const-string v2, "com.samsung.musicplus.favouritechanged"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_98

    .line 243
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateStarredIcon()V

    goto :goto_19

    .line 244
    :cond_98
    const-string v2, "com.android.music.settingchanged"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ac

    .line 245
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateRepeatIcon()V

    .line 246
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateShuffleIcon()V

    goto/16 :goto_19

    .line 247
    :cond_ac
    const-string v2, "com.samsung.musicplus.action.QUEUE_COMPLETED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 248
    iget-object v2, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->cancelFfRew()V

    goto/16 :goto_19
.end method

.method protected onResume()V
    .registers 2

    .prologue
    .line 160
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onResume()V

    .line 161
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->onResume()V

    .line 162
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 308
    const-string v0, "selected_id"

    iget-wide v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mSelectedId:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 309
    const-string v0, "option_menu_show"

    iget-boolean v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 310
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 311
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .prologue
    .line 127
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    .line 129
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButton(I)V

    .line 130
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateControllerView(I)V

    .line 131
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->updateNowPlayingListView()V

    .line 132
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->invalidateOptionsMenu()V

    .line 133
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->updatePlayerOptionsView()V

    .line 134
    return-void
.end method

.method protected onStart()V
    .registers 3

    .prologue
    .line 140
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->registerAudioReceiver()V

    .line 141
    invoke-direct {p0}, Lcom/samsung/musicplus/player/PlayerActivity;->registerHdmiReceiver()V

    .line 143
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onStart()V

    .line 144
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->onStart()V

    .line 145
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsShowingMenu:Z

    if-nez v0, :cond_23

    iget-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsOptionMenuShown:Z

    if-eqz v0, :cond_23

    .line 146
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mIsOptionMenuShown:Z

    .line 147
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mMenuButton:Landroid/widget/ImageView;

    new-instance v1, Lcom/samsung/musicplus/player/PlayerActivity$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/player/PlayerActivity$1;-><init>(Lcom/samsung/musicplus/player/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    .line 156
    :cond_23
    return-void
.end method

.method protected onStop()V
    .registers 2

    .prologue
    .line 176
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mAudioReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 177
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mHdmiReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/PlayerActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 178
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onStop()V

    .line 179
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->onStop()V

    .line 180
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 5
    .param p1, "hasFocus"    # Z

    .prologue
    .line 270
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWindowFocusChanged hasFocus : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    if-nez p1, :cond_1f

    .line 272
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    .line 274
    :cond_1f
    return-void
.end method

.method public viaBluetooth()V
    .registers 3

    .prologue
    .line 403
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    .line 404
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    const/16 v1, 0x1f4

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButtonWithDealy(I)V

    .line 405
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->viaBluetooth()V

    .line 406
    return-void
.end method

.method public viaDevice()V
    .registers 3

    .prologue
    .line 412
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->hideVolumePanel()V

    .line 413
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;

    const/16 v1, 0x1f4

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButtonWithDealy(I)V

    .line 414
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->viaDevice()V

    .line 415
    return-void
.end method
