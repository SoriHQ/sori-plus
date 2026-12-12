.class Lcom/samsung/musicplus/service/PlayerService$1;
.super Landroid/os/Handler;
.source "PlayerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/PlayerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field mCurrentVolume:F

.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 3

    .prologue
    .line 301
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 302
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$000(Lcom/samsung/musicplus/service/PlayerService;)F

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    return-void
.end method

.method private handleAudioFocus(I)V
    .registers 5
    .param p1, "focusChange"    # I

    .prologue
    .line 502
    packed-switch p1, :pswitch_data_8e

    .line 532
    :pswitch_3
    const-string v0, "MusicService"

    const-string v1, "Unknown audio focus change code"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    :cond_a
    :goto_a
    return-void

    .line 504
    :pswitch_b
    const-string v0, "MusicService"

    const-string v1, "AudioFocus: received AUDIOFOCUS_LOSS"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    goto :goto_a

    .line 511
    :pswitch_18
    const-string v0, "MusicService"

    const-string v1, "AudioFocus: received AUDIOFOCUS_LOSS_TRANSIENT"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 513
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const/4 v1, 0x1

    # setter for: Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z
    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$1402(Lcom/samsung/musicplus/service/PlayerService;Z)Z

    .line 516
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    goto :goto_a

    .line 520
    :pswitch_33
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AudioFocus: received AUDIOFOCUS_GAIN paused by focus before ? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z
    invoke-static {v2}, Lcom/samsung/musicplus/service/PlayerService;->access$1400(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1400(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 523
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    .line 524
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->setVolume(F)V

    .line 525
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->play(Z)V

    goto :goto_a

    .line 527
    :cond_76
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 528
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_a

    .line 502
    :pswitch_data_8e
    .packed-switch -0x3
        :pswitch_18
        :pswitch_18
        :pswitch_b
        :pswitch_3
        :pswitch_33
    .end packed-switch
.end method

.method private handleDrmRequest(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v0, 0x0

    .line 427
    const/4 v1, 0x0

    .line 428
    .local v1, "data":Landroid/os/Bundle;
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v3, v3, Landroid/os/Bundle;

    if-eqz v3, :cond_c

    .line 429
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .end local v1    # "data":Landroid/os/Bundle;
    check-cast v1, Landroid/os/Bundle;

    .line 431
    .restart local v1    # "data":Landroid/os/Bundle;
    :cond_c
    if-nez v1, :cond_17

    .line 432
    .local v0, "byUser":Z
    :goto_e
    iget v3, p1, Landroid/os/Message;->arg2:I

    packed-switch v3, :pswitch_data_50

    .line 449
    invoke-direct {p0, v1, v0}, Lcom/samsung/musicplus/service/PlayerService$1;->normalDrmRequest(Landroid/os/Bundle;Z)V

    .line 452
    :goto_16
    return-void

    .line 431
    .end local v0    # "byUser":Z
    :cond_17
    const-string v3, "byUser"

    invoke-virtual {v1, v3, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_e

    .line 434
    .restart local v0    # "byUser":Z
    :pswitch_1e
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v3}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v3

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/MultiPlayer;->stop()V

    .line 436
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.samsung.musicplus.action.DRM_REQUEST"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 437
    .local v2, "i":Landroid/content/Intent;
    const-string v3, "command"

    const-string v4, "startRights"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 438
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3, v2}, Lcom/samsung/musicplus/service/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_16

    .line 443
    .end local v2    # "i":Landroid/content/Intent;
    :pswitch_3b
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.samsung.musicplus.action.DRM_REQUEST"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 444
    .restart local v2    # "i":Landroid/content/Intent;
    const-string v3, "command"

    const-string v4, "successRights"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 445
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3, v2}, Lcom/samsung/musicplus/service/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_16

    .line 432
    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_3b
    .end packed-switch
.end method

.method private normalDrmRequest(Landroid/os/Bundle;Z)V
    .registers 6
    .param p1, "data"    # Landroid/os/Bundle;
    .param p2, "byUser"    # Z

    .prologue
    .line 461
    if-eqz p2, :cond_29

    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isMusicUiTop(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 462
    const-string v0, "MusicService"

    const-string v1, "open drm fail ui top"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->stop()V

    .line 476
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$1$1;

    invoke-direct {v0, p0, p1}, Lcom/samsung/musicplus/service/PlayerService$1$1;-><init>(Lcom/samsung/musicplus/service/PlayerService$1;Landroid/os/Bundle;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService$1;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 499
    :cond_28
    :goto_28
    return-void

    .line 491
    :cond_29
    const-string v0, "MusicService"

    const-string v1, "open drm fail ui background"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$200(Lcom/samsung/musicplus/service/PlayerService;)I

    move-result v0

    const/16 v1, 0x14

    if-gt v0, v1, :cond_28

    .line 496
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # operator++ for: Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$208(Lcom/samsung/musicplus/service/PlayerService;)I

    .line 497
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const/4 v1, 0x1

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->nextInternal(Z)V
    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$1000(Lcom/samsung/musicplus/service/PlayerService;Z)V

    goto :goto_28
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 11
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const-wide/16 v7, 0xa

    const/16 v6, 0xe

    const v5, 0x3e4ccccd    # 0.2f

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 306
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mPlayerHandler what : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1d0

    .line 419
    :goto_28
    :pswitch_28
    return-void

    .line 309
    :pswitch_29
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$100(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/PlayerListManager;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/samsung/musicplus/service/PlayerListManager;->moveToNext(Z)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 311
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # setter for: Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I
    invoke-static {v0, v3}, Lcom/samsung/musicplus/service/PlayerService;->access$202(Lcom/samsung/musicplus/service/PlayerService;I)I

    .line 313
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v1

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V
    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$300(Lcom/samsung/musicplus/service/PlayerService;Z)V

    .line 335
    :goto_45
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v0

    invoke-virtual {v0, v3, v3}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyOpenSessionForSoundAlive(ZZ)V

    goto :goto_28

    .line 315
    :cond_4f
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->isDrm()Z

    move-result v0

    if-eqz v0, :cond_97

    .line 318
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V
    invoke-static {v0, v3}, Lcom/samsung/musicplus/service/PlayerService;->access$300(Lcom/samsung/musicplus/service/PlayerService;Z)V

    .line 323
    :goto_60
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # setter for: Lcom/samsung/musicplus/service/PlayerService;->mIsSeekReady:Z
    invoke-static {v0, v3}, Lcom/samsung/musicplus/service/PlayerService;->access$502(Lcom/samsung/musicplus/service/PlayerService;Z)Z

    .line 324
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 325
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v6, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 327
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$700(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    move-result-object v0

    if-eqz v0, :cond_8a

    .line 330
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$700(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    .line 333
    :cond_8a
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.musicplus.action.QUEUE_COMPLETED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_45

    .line 320
    :cond_97
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    .line 321
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->seek(J)J

    goto :goto_60

    .line 338
    :pswitch_a4
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # setter for: Lcom/samsung/musicplus/service/PlayerService;->mIsSeekReady:Z
    invoke-static {v0, v4}, Lcom/samsung/musicplus/service/PlayerService;->access$502(Lcom/samsung/musicplus/service/PlayerService;Z)Z

    goto/16 :goto_28

    .line 341
    :pswitch_ab
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService$1;->handleDrmRequest(Landroid/os/Message;)V

    goto/16 :goto_28

    .line 344
    :pswitch_b0
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->sendPlayerBuffering(Z)V
    invoke-static {v0, v4}, Lcom/samsung/musicplus/service/PlayerService;->access$800(Lcom/samsung/musicplus/service/PlayerService;Z)V

    goto/16 :goto_28

    .line 347
    :pswitch_b7
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->sendPlayerBuffering(Z)V
    invoke-static {v0, v3}, Lcom/samsung/musicplus/service/PlayerService;->access$800(Lcom/samsung/musicplus/service/PlayerService;Z)V

    goto/16 :goto_28

    .line 350
    :pswitch_be
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isMusicUiTop(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_eb

    .line 351
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 355
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->savePlayPosition()V
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$900(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 356
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    goto/16 :goto_28

    .line 359
    :cond_eb
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$200(Lcom/samsung/musicplus/service/PlayerService;)I

    move-result v0

    const/16 v1, 0x14

    if-le v0, v1, :cond_fc

    .line 360
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    goto/16 :goto_28

    .line 363
    :cond_fc
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # operator++ for: Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$208(Lcom/samsung/musicplus/service/PlayerService;)I

    .line 364
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->nextInternal(Z)V
    invoke-static {v0, v4}, Lcom/samsung/musicplus/service/PlayerService;->access$1000(Lcom/samsung/musicplus/service/PlayerService;Z)V

    goto/16 :goto_28

    .line 368
    :pswitch_108
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1100(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyPlayStatusChanged()V

    .line 369
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1100(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->updateNotificationPlayStatus()V

    .line 370
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerService;->isPreparing()Z

    move-result v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v3

    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v5}, Lcom/samsung/musicplus/service/PlayerService;->getPlaySpeed()F

    move-result v5

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->setPlaybackState(ZZJF)V
    invoke-static/range {v0 .. v5}, Lcom/samsung/musicplus/service/PlayerService;->access$1200(Lcom/samsung/musicplus/service/PlayerService;ZZJF)V

    goto/16 :goto_28

    .line 373
    :pswitch_139
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_148

    .line 377
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0, v4}, Lcom/samsung/musicplus/service/PlayerService;->play(Z)V

    goto/16 :goto_28

    .line 383
    :cond_148
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V
    invoke-static {v0, v3}, Lcom/samsung/musicplus/service/PlayerService;->access$300(Lcom/samsung/musicplus/service/PlayerService;Z)V

    goto/16 :goto_28

    .line 387
    :pswitch_14f
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    const v1, 0x3d4ccccd    # 0.05f

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    .line 388
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_175

    .line 389
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 393
    :goto_168
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->setVolume(F)V

    goto/16 :goto_28

    .line 391
    :cond_175
    iput v5, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    goto :goto_168

    .line 396
    :pswitch_178
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    const v1, 0x3c23d70a    # 0.01f

    add-float/2addr v0, v1

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    .line 397
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F
    invoke-static {v1}, Lcom/samsung/musicplus/service/PlayerService;->access$000(Lcom/samsung/musicplus/service/PlayerService;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1a4

    .line 398
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 402
    :goto_197
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->setVolume(F)V

    goto/16 :goto_28

    .line 400
    :cond_1a4
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$000(Lcom/samsung/musicplus/service/PlayerService;)F

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->mCurrentVolume:F

    goto :goto_197

    .line 407
    :pswitch_1ad
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService$1;->handleAudioFocus(I)V

    goto/16 :goto_28

    .line 410
    :pswitch_1b4
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # setter for: Lcom/samsung/musicplus/service/PlayerService;->mRepeatCount:I
    invoke-static {v0, v3}, Lcom/samsung/musicplus/service/PlayerService;->access$1302(Lcom/samsung/musicplus/service/PlayerService;I)I

    goto/16 :goto_28

    .line 413
    :pswitch_1bb
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;
    invoke-static {v1}, Lcom/samsung/musicplus/service/PlayerService;->access$100(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/PlayerListManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getOrganizedQueue()[J

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->saveNowPlayingQueue(Landroid/content/Context;[J)V

    goto/16 :goto_28

    .line 307
    :pswitch_data_1d0
    .packed-switch 0x1
        :pswitch_29
        :pswitch_139
        :pswitch_be
        :pswitch_ab
        :pswitch_b0
        :pswitch_b7
        :pswitch_28
        :pswitch_108
        :pswitch_28
        :pswitch_14f
        :pswitch_178
        :pswitch_1ad
        :pswitch_1b4
        :pswitch_a4
        :pswitch_1bb
    .end packed-switch
.end method
