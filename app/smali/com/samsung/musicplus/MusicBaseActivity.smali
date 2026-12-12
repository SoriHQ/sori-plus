.class public Lcom/samsung/musicplus/MusicBaseActivity;
.super Landroid/app/Activity;
.source "MusicBaseActivity.java"

# interfaces
.implements Lcom/samsung/musicplus/util/UiUtils$Defs;
.implements Landroid/content/ServiceConnection;


# static fields
.field private static final DEBUG:Z = true

.field private static final KEY_IS_PROGRESS:Ljava/lang/String; = "is_progress"

.field private static final TAG:Ljava/lang/String; = "MusicUi"


# instance fields
.field private mLoadingProgress:Landroid/app/ProgressDialog;

.field private mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

.field protected mMiniPlayerRoot:Landroid/view/View;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field protected mPause:Z

.field private mPlayerCancelListener:Landroid/content/DialogInterface$OnCancelListener;

.field private final mPlayerStatusListener:Landroid/content/BroadcastReceiver;

.field private mReservedAction:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mScanListener:Landroid/content/BroadcastReceiver;

.field private mService:Lcom/samsung/musicplus/service/IPlayerService;

.field private mServiceToken:Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;

.field protected mStop:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, 0x1

    .line 75
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 91
    iput-boolean v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mStop:Z

    .line 93
    iput-boolean v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPause:Z

    .line 357
    new-instance v0, Lcom/samsung/musicplus/MusicBaseActivity$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/MusicBaseActivity$2;-><init>(Lcom/samsung/musicplus/MusicBaseActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPlayerCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    .line 397
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mReservedAction:Ljava/util/ArrayList;

    .line 409
    new-instance v0, Lcom/samsung/musicplus/MusicBaseActivity$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/MusicBaseActivity$3;-><init>(Lcom/samsung/musicplus/MusicBaseActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPlayerStatusListener:Landroid/content/BroadcastReceiver;

    .line 448
    new-instance v0, Lcom/samsung/musicplus/MusicBaseActivity$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/MusicBaseActivity$4;-><init>(Lcom/samsung/musicplus/MusicBaseActivity;)V

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mScanListener:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/MusicBaseActivity;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/MusicBaseActivity;

    .prologue
    .line 75
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->isStartReservation()Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/MusicBaseActivity;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/MusicBaseActivity;

    .prologue
    .line 75
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mReservedAction:Ljava/util/ArrayList;

    return-object v0
.end method

.method private closePrevDrmPopup()V
    .registers 7

    .prologue
    .line 377
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    .line 378
    .local v1, "fm":Landroid/app/FragmentManager;
    const-string v4, "drm"

    invoke-virtual {v1, v4}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v3

    .line 379
    .local v3, "prev":Landroid/app/Fragment;
    if-eqz v3, :cond_2d

    .line 380
    invoke-virtual {v3}, Landroid/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "path"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 381
    .local v2, "path":Ljava/lang/String;
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentPath()Ljava/lang/String;

    move-result-object v0

    .line 382
    .local v0, "currentPath":Ljava/lang/String;
    if-eqz v2, :cond_2d

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2d

    .line 384
    invoke-virtual {v1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/FragmentTransaction;->commit()I

    .line 387
    .end local v0    # "currentPath":Ljava/lang/String;
    .end local v2    # "path":Ljava/lang/String;
    :cond_2d
    return-void
.end method

.method private hideProgressDialog()V
    .registers 3

    .prologue
    .line 369
    const-string v0, "MusicUi"

    const-string v1, "hideProgressDialog()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 371
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 372
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 374
    :cond_1b
    return-void
.end method

.method private isStartReservation()Z
    .registers 3

    .prologue
    .line 404
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mReservedAction:Ljava/util/ArrayList;

    const-string v1, "com.android.music.metachanged"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isSupportChangeAudioPath()Z
    .registers 2

    .prologue
    .line 614
    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isKnoxModeOn()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 615
    const/4 v0, 0x1

    .line 617
    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private prepareViaBtOption(Landroid/view/Menu;)V
    .registers 8
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 585
    const v3, 0x7f0a0123

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 586
    .local v1, "bt":Landroid/view/MenuItem;
    const v3, 0x7f0a0124

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 587
    .local v2, "phone":Landroid/view/MenuItem;
    if-eqz v1, :cond_28

    if-eqz v2, :cond_28

    .line 588
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/library/music/audio/SecAudioManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v0

    .line 589
    .local v0, "audio":Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->isSupportChangeAudioPath()Z

    move-result v3

    if-eqz v3, :cond_29

    .line 590
    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 591
    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 607
    .end local v0    # "audio":Lcom/samsung/library/music/audio/SecAudioManager;
    :cond_28
    :goto_28
    return-void

    .line 592
    .restart local v0    # "audio":Lcom/samsung/library/music/audio/SecAudioManager;
    :cond_29
    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isWiredHeadsetOn()Z

    move-result v3

    if-eqz v3, :cond_36

    .line 593
    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 594
    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_28

    .line 595
    :cond_36
    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isAudioPathBtModeSco()Z

    move-result v3

    if-eqz v3, :cond_43

    .line 597
    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 598
    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_28

    .line 599
    :cond_43
    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isAudioPathBT()Z

    move-result v3

    if-eqz v3, :cond_50

    .line 600
    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 601
    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_28

    .line 603
    :cond_50
    invoke-interface {v1, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 604
    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_28
.end method

.method private showBuffering()V
    .registers 3

    .prologue
    .line 537
    const v0, 0x7f0e0076

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPlayerCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/MusicBaseActivity;->showProgressDialog(Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V

    .line 538
    return-void
.end method

.method private showProgressDialog(Ljava/lang/String;)V
    .registers 3
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 329
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->showProgressDialog(Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V

    .line 330
    return-void
.end method

.method private showProgressDialog(Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V
    .registers 7
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "listener"    # Landroid/content/DialogInterface$OnCancelListener;

    .prologue
    const/4 v3, 0x0

    .line 333
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->hideProgressDialog()V

    .line 334
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "showProgressDialog() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 341
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 342
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 343
    if-nez p2, :cond_41

    .line 344
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 350
    :goto_34
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_40

    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 355
    :cond_40
    :goto_40
    return-void

    .line 346
    :cond_41
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0, p2}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 347
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    goto :goto_34

    .line 354
    :cond_4d
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    goto :goto_40
.end method

.method private updateMiniPlayerInfo(Ljava/lang/String;)V
    .registers 3
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 541
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    if-eqz v0, :cond_11

    .line 542
    const-string v0, "com.android.music.metachanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 543
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateTrackAllInfo()V

    .line 557
    :cond_11
    :goto_11
    return-void

    .line 544
    :cond_12
    const-string v0, "com.android.music.playstatechanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 545
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->updatePlayState()V

    goto :goto_11

    .line 546
    :cond_20
    const-string v0, "com.samsung.musicplus.action.PREPARE_COMPLETED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 547
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateTotalTime()Z

    goto :goto_11

    .line 548
    :cond_2e
    const-string v0, "com.samsung.musicplus.action.META_EDITED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 549
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateSongInfo()V

    goto :goto_11

    .line 550
    :cond_3c
    const-string v0, "com.android.music.settingchanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 551
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateRepeatIcon()V

    .line 552
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateShuffleIcon()V

    goto :goto_11

    .line 553
    :cond_4f
    const-string v0, "com.samsung.musicplus.action.QUEUE_COMPLETED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 554
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->cancelFfRew()V

    goto :goto_11
.end method


# virtual methods
.method protected getMiniPlayer()Lcom/samsung/musicplus/player/MiniPlayer;
    .registers 2

    .prologue
    .line 293
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    return-object v0
.end method

.method protected final getService()Lcom/samsung/musicplus/service/IPlayerService;
    .registers 5

    .prologue
    .line 560
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v0, :cond_8

    .line 561
    sget-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    .line 563
    :cond_8
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " getService "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 564
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    return-object v0
.end method

.method protected final isServiceConnected()Z
    .registers 2

    .prologue
    .line 568
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getService()Lcom/samsung/musicplus/service/IPlayerService;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method protected launchQueryBrowser()V
    .registers 4

    .prologue
    .line 667
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sori/plus/ui/OnlineActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 668
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "keyword"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 669
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->startActivity(Landroid/content/Intent;)V

    .line 670
    return-void
.end method

.method protected makeMiniPlayer()V
    .registers 4

    .prologue
    .line 279
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    if-nez v0, :cond_1f

    .line 280
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayerRoot:Landroid/view/View;

    if-eqz v0, :cond_1f

    .line 281
    new-instance v0, Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayerRoot:Landroid/view/View;

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/player/MiniPlayer;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    .line 282
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    new-instance v1, Lcom/samsung/musicplus/MusicBaseActivity$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/MusicBaseActivity$1;-><init>(Lcom/samsung/musicplus/MusicBaseActivity;)V

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/player/MiniPlayer;->setAlbumArtClickListener(Landroid/view/View$OnClickListener;)V

    .line 290
    :cond_1f
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v5, 0x1

    .line 130
    const-string v2, "MusicUi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " onCreate "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 136
    invoke-static {p0}, Lcom/samsung/library/music/view/WindowManagerCompat;->setWindowStatusBarFlag(Landroid/app/Activity;)V

    .line 137
    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/MusicBaseActivity;->setVolumeControlStream(I)V

    .line 139
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 140
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.MEDIA_UNMOUNTED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 141
    const-string v2, "android.intent.action.MEDIA_EJECT"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 142
    const-string v2, "android.intent.action.MEDIA_SCANNER_FINISHED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 143
    const-string v2, "file"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 144
    iget-object v2, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mScanListener:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 146
    invoke-static {p0, p0}, Lcom/samsung/musicplus/util/ServiceUtils;->bindToService(Landroid/content/Context;Landroid/content/ServiceConnection;)Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mServiceToken:Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;

    .line 148
    if-eqz p1, :cond_59

    .line 149
    const-string v2, "is_progress"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 150
    .local v1, "showProgress":Z
    if-eqz v1, :cond_59

    .line 151
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->showBuffering()V

    .line 158
    .end local v1    # "showProgress":Z
    :cond_59
    const-string v2, "MusicUi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " onCreate End"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 160
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 6
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 573
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onCreateOptionsMenu "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 574
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onDestroy()V
    .registers 5

    .prologue
    .line 239
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onDestroy"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mScanListener:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 242
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mServiceToken:Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;

    invoke-static {v0}, Lcom/samsung/musicplus/util/ServiceUtils;->unbindFromService(Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;)V

    .line 243
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 244
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 5
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 622
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " onOptionsItemSelected item : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 623
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sparse-switch v0, :sswitch_data_48

    .line 641
    :goto_23
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 625
    :sswitch_28
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->finish()V

    goto :goto_23

    .line 628
    :sswitch_2c
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->viaBluetooth()V

    goto :goto_23

    .line 631
    :sswitch_30
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->viaDevice()V

    goto :goto_23

    .line 634
    :sswitch_34
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/settings/PlayerSettingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_23

    .line 637
    :sswitch_3f
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->moveTaskToBack(Z)Z

    .line 638
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->killMusicProcess()V

    goto :goto_23

    .line 623
    nop

    :sswitch_data_48
    .sparse-switch
        0x102002c -> :sswitch_28
        0x7f0a0123 -> :sswitch_2c
        0x7f0a0124 -> :sswitch_30
        0x7f0a0127 -> :sswitch_34
        0x7f0a0129 -> :sswitch_3f
    .end sparse-switch
.end method

.method protected onPause()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 213
    iput-boolean v3, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPause:Z

    .line 214
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " onPause"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 216
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 217
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 6
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 579
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onPrepareOptionsMenu "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 580
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->prepareViaBtOption(Landroid/view/Menu;)V

    .line 581
    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onReceiveMediaState(Landroid/content/Intent;)V
    .registers 7
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 465
    const/4 v1, 0x1

    const-string v2, "MusicUi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mScanListener intent "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 466
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 468
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.MEDIA_UNMOUNTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    const-string v1, "android.intent.action.MEDIA_EJECT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 480
    :cond_31
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtUtils;->clearAlbumArtCache()V

    .line 482
    :cond_34
    return-void
.end method

.method protected onReceivePlayerState(Landroid/content/Intent;)V
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 496
    const/4 v5, 0x1

    const-string v6, "MusicUi"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " onReceivePlayerState intent "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 497
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 498
    .local v0, "action":Ljava/lang/String;
    const-string v5, "com.samsung.musicplus.action.DRM_REQUEST"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6e

    .line 499
    iget-boolean v5, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPause:Z

    if-eqz v5, :cond_2e

    .line 534
    :goto_2d
    return-void

    .line 504
    :cond_2e
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->closePrevDrmPopup()V

    .line 506
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 507
    .local v3, "data":Landroid/os/Bundle;
    const-string v5, "command"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 509
    .local v2, "command":Ljava/lang/String;
    const-string v5, "startRights"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_51

    .line 510
    const v5, 0x7f0e007e

    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/MusicBaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/samsung/musicplus/MusicBaseActivity;->showProgressDialog(Ljava/lang/String;)V

    .line 532
    .end local v2    # "command":Ljava/lang/String;
    .end local v3    # "data":Landroid/os/Bundle;
    :cond_4d
    :goto_4d
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->updateMiniPlayerInfo(Ljava/lang/String;)V

    goto :goto_2d

    .line 511
    .restart local v2    # "command":Ljava/lang/String;
    .restart local v3    # "data":Landroid/os/Bundle;
    :cond_51
    const-string v5, "successRights"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    .line 512
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->hideProgressDialog()V

    goto :goto_4d

    .line 516
    :cond_5d
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->hideProgressDialog()V

    .line 517
    invoke-static {v3}, Lcom/samsung/musicplus/dialog/DrmPopupFragment;->newInstance(Landroid/os/Bundle;)Lcom/samsung/musicplus/dialog/DrmPopupFragment;

    move-result-object v4

    .line 518
    .local v4, "dialog":Landroid/app/DialogFragment;
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v5

    const-string v6, "drm"

    invoke-virtual {v4, v5, v6}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_4d

    .line 520
    .end local v2    # "command":Ljava/lang/String;
    .end local v3    # "data":Landroid/os/Bundle;
    .end local v4    # "dialog":Landroid/app/DialogFragment;
    :cond_6e
    const-string v5, "com.android.music.metachanged"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7d

    .line 521
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->closePrevDrmPopup()V

    .line 523
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->hideProgressDialog()V

    goto :goto_4d

    .line 524
    :cond_7d
    const-string v5, "com.samsung.musicplus.action.PLAYER_BUFFERING"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4d

    .line 525
    const-string v5, "is_buffering"

    const/4 v6, 0x0

    invoke-virtual {p1, v5, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    .line 526
    .local v1, "buffering":Z
    if-eqz v1, :cond_92

    .line 527
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->showBuffering()V

    goto :goto_4d

    .line 529
    :cond_92
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->hideProgressDialog()V

    goto :goto_4d
.end method

.method protected onResume()V
    .registers 5

    .prologue
    .line 198
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPause:Z

    .line 203
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onResume"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 204
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 209
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 248
    const-string v1, "is_progress"

    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    if-nez v0, :cond_43

    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 250
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 251
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onSaveInstanceState done."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 252
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " onSaveInstanceState outState :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    return-void

    .line 248
    :cond_43
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    goto :goto_7
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 10
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .prologue
    .line 107
    invoke-static {p2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/samsung/musicplus/service/IPlayerService;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    .line 108
    const/4 v3, 0x1

    const-string v4, "MusicUi"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " onServiceConnected mService = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->makeMiniPlayer()V

    .line 110
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->updateMiniPlayer()V

    .line 111
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 112
    .local v1, "i":Landroid/content/Intent;
    iget-object v3, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mReservedAction:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :goto_36
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 113
    .local v0, "action":Ljava/lang/String;
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/MusicBaseActivity;->onReceivePlayerState(Landroid/content/Intent;)V

    goto :goto_36

    .line 115
    .end local v0    # "action":Ljava/lang/String;
    :cond_4a
    iget-object v3, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mReservedAction:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 116
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;

    .prologue
    .line 120
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onServiceDisconnected "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 121
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mService:Lcom/samsung/musicplus/service/IPlayerService;

    .line 122
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->finish()V

    .line 123
    return-void
.end method

.method protected onStart()V
    .registers 6

    .prologue
    .line 164
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mStop:Z

    .line 168
    const/4 v1, 0x1

    const-string v2, "MusicUi"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " onStart"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 170
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 171
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "com.android.music.metachanged"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 172
    const-string v1, "com.samsung.musicplus.action.PREPARE_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 173
    const-string v1, "com.android.music.playstatechanged"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 174
    const-string v1, "com.samsung.musicplus.action.DRM_REQUEST"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 175
    const-string v1, "com.samsung.musicplus.action.PLAYER_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 176
    const-string v1, "com.samsung.musicplus.action.QUEUE_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 177
    const-string v1, "com.samsung.musicplus.action.PLAYER_BUFFERING"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 178
    const-string v1, "com.samsung.musicplus.action.META_EDITED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 179
    const-string v1, "com.samsung.musicplus.favouritechanged"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 180
    const-string v1, "com.android.music.settingchanged"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 182
    iget-object v1, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPlayerStatusListener:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 184
    const v1, 0x7f0a00af

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/MusicBaseActivity;->setMiniPlayerLayout(I)V

    .line 186
    iget-object v1, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    if-eqz v1, :cond_67

    .line 187
    iget-object v1, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v1}, Lcom/samsung/musicplus/player/MiniPlayer;->onStart()V

    .line 189
    :cond_67
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 194
    return-void
.end method

.method protected onStop()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 221
    iput-boolean v3, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mStop:Z

    .line 222
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mReservedAction:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 223
    const-string v0, "MusicUi"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " onStop"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 225
    :try_start_20
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mPlayerStatusListener:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicBaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_25} :catch_32

    .line 231
    :goto_25
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    if-eqz v0, :cond_2e

    .line 232
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->onStop()V

    .line 234
    :cond_2e
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 235
    return-void

    .line 226
    :catch_32
    move-exception v0

    goto :goto_25
.end method

.method public onTrimMemory(I)V
    .registers 6
    .param p1, "level"    # I

    .prologue
    .line 257
    const/4 v0, 0x1

    const-string v1, "MusicUi"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onTrimMemory level :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 258
    const/16 v0, 0x28

    if-lt p1, v0, :cond_24

    .line 263
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtUtils;->clearCaches()V

    .line 265
    :cond_24
    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    .line 266
    return-void
.end method

.method protected releaseMiniPlayer()V
    .registers 2

    .prologue
    .line 301
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    if-eqz v0, :cond_11

    .line 302
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->onStop()V

    .line 303
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->onDestroy()V

    .line 304
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    .line 306
    :cond_11
    return-void
.end method

.method protected setMiniPlayerLayout(I)V
    .registers 3
    .param p1, "resId"    # I

    .prologue
    .line 272
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayerRoot:Landroid/view/View;

    .line 273
    return-void
.end method

.method public setMiniPlayerVisible(Z)V
    .registers 4
    .param p1, "visible"    # Z

    .prologue
    .line 319
    if-eqz p1, :cond_8

    .line 320
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayerRoot:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 322
    :cond_8
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    if-eqz v0, :cond_11

    .line 323
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->updateTrackAllInfo()V

    .line 325
    :cond_11
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->updateMiniPlayer()V

    .line 326
    return-void
.end method

.method protected updateMiniPlayer()V
    .registers 2

    .prologue
    .line 309
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    if-eqz v0, :cond_d

    .line 310
    iget-boolean v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mStop:Z

    if-eqz v0, :cond_e

    .line 311
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->onStop()V

    .line 316
    :cond_d
    :goto_d
    return-void

    .line 313
    :cond_e
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity;->mMiniPlayer:Lcom/samsung/musicplus/player/MiniPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/MiniPlayer;->onStart()V

    goto :goto_d
.end method

.method protected viaBluetooth()V
    .registers 4

    .prologue
    .line 657
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 658
    .local v1, "context":Landroid/content/Context;
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isBtConnected()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 659
    invoke-static {v1}, Lcom/samsung/library/music/audio/SecAudioManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v0

    .line 660
    .local v0, "audioManager":Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-virtual {v0, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->setSoundPathToBT(Landroid/content/Context;)V

    .line 664
    .end local v0    # "audioManager":Lcom/samsung/library/music/audio/SecAudioManager;
    :goto_11
    return-void

    .line 662
    :cond_12
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->startBluetoothDevicePicker(Landroid/app/Activity;)V

    goto :goto_11
.end method

.method protected viaDevice()V
    .registers 3

    .prologue
    .line 648
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 649
    .local v1, "context":Landroid/content/Context;
    invoke-static {v1}, Lcom/samsung/library/music/audio/SecAudioManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v0

    .line 650
    .local v0, "audioManager":Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-virtual {v0, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->setSoundPathToDevice(Landroid/content/Context;)V

    .line 651
    return-void
.end method
