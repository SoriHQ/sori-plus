.class Lcom/samsung/musicplus/service/PlayerService$7;
.super Landroid/content/BroadcastReceiver;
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
.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 2

    .prologue
    .line 599
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private handleBtStateChange(Landroid/content/Intent;)V
    .registers 8
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v0, 0x0

    .line 637
    const-string v3, "android.bluetooth.profile.extra.STATE"

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 638
    .local v2, "state":I
    const-string v3, "android.bluetooth.profile.extra.PREVIOUS_STATE"

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 639
    .local v1, "prevState":I
    const-string v3, "MusicService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "BT ACTION_SINK_STATE_CHANGED "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 641
    if-eqz v2, :cond_34

    const/4 v3, 0x3

    if-ne v2, v3, :cond_35

    :cond_34
    const/4 v0, 0x1

    .line 643
    .local v0, "disConnected":Z
    :cond_35
    if-eqz v0, :cond_50

    .line 647
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z
    invoke-static {v3}, Lcom/samsung/musicplus/service/PlayerService;->access$1400(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v3

    if-nez v3, :cond_4b

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v3}, Lcom/samsung/musicplus/service/PlayerService;->access$2400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/samsung/library/music/audio/SecAudioManager;->isAudioPathBT()Z

    move-result v3

    if-eqz v3, :cond_50

    .line 650
    :cond_4b
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    .line 653
    :cond_50
    return-void
.end method

.method private handleHeadsetStateChange(Z)V
    .registers 5
    .param p1, "connected"    # Z

    .prologue
    .line 658
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->isMidi()Z
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$2500(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 660
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->getMidiVolumeRatio(Z)F
    invoke-static {v1, p1}, Lcom/samsung/musicplus/service/PlayerService;->access$2600(Lcom/samsung/musicplus/service/PlayerService;Z)F

    move-result v1

    # setter for: Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F
    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$002(Lcom/samsung/musicplus/service/PlayerService;F)F

    .line 661
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F
    invoke-static {v1}, Lcom/samsung/musicplus/service/PlayerService;->access$000(Lcom/samsung/musicplus/service/PlayerService;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->setVolume(F)V

    .line 665
    :cond_22
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleHeadsetStateChange() : headset - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v2}, Lcom/samsung/musicplus/service/PlayerService;->access$2400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/library/music/audio/SecAudioManager;->isWiredHeadsetOn()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", bt - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v2}, Lcom/samsung/musicplus/service/PlayerService;->access$2400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/library/music/audio/SecAudioManager;->isAudioPathBT()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", connected : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    return-void
.end method

.method private needToNotify(Ljava/lang/String;)Z
    .registers 3
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 633
    const-string v0, "android.bluetooth.a2dp.profile.action.PLAYING_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 603
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 604
    .local v0, "action":Ljava/lang/String;
    const-string v4, "MusicService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mHeadsetReceiver "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    const-string v4, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_53

    .line 607
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/service/PlayerService$7;->handleBtStateChange(Landroid/content/Intent;)V

    .line 616
    :cond_29
    :goto_29
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;
    invoke-static {v4}, Lcom/samsung/musicplus/service/PlayerService;->access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/samsung/musicplus/service/MultiPlayer;->getPlaySpeed()F

    move-result v4

    invoke-virtual {v2, v4}, Lcom/samsung/musicplus/service/PlayerService;->setPlaySpeed(F)V

    .line 621
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService$7;->needToNotify(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_52

    .line 622
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mAudioPathHandler:Landroid/os/Handler;
    invoke-static {v2}, Lcom/samsung/musicplus/service/PlayerService;->access$2300(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 623
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$7;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mAudioPathHandler:Landroid/os/Handler;
    invoke-static {v2}, Lcom/samsung/musicplus/service/PlayerService;->access$2300(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v2

    const-wide/16 v4, 0x1f4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 625
    :cond_52
    return-void

    .line 608
    :cond_53
    const-string v4, "android.intent.action.HEADSET_PLUG"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 609
    const-string v4, "state"

    invoke-virtual {p2, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 610
    .local v1, "connect":I
    const-string v4, "MusicService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Headset plug changed to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    if-ne v1, v2, :cond_7f

    :goto_7b
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/service/PlayerService$7;->handleHeadsetStateChange(Z)V

    goto :goto_29

    :cond_7f
    move v2, v3

    goto :goto_7b
.end method
