.class Lcom/samsung/musicplus/player/PlayerActivity$7;
.super Landroid/content/BroadcastReceiver;
.source "PlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/PlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/PlayerActivity;)V
    .registers 2

    .prologue
    .line 746
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x0

    .line 749
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 750
    .local v0, "action":Ljava/lang/String;
    const-string v4, "MusicUi"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mAudioReceiver : action - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    const-string v4, "android.media.RINGER_MODE_CHANGED"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_75

    .line 752
    const-string v4, "android.media.EXTRA_RINGER_MODE"

    invoke-virtual {p2, v4, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 753
    .local v1, "mode":I
    if-nez v1, :cond_4a

    .line 754
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$700(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v4

    invoke-virtual {v4, v8}, Lcom/samsung/library/music/audio/SecAudioManager;->isStreamMute(I)Z

    move-result v4

    if-eqz v4, :cond_49

    .line 755
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    const/4 v5, 0x1

    # setter for: Lcom/samsung/musicplus/player/PlayerActivity;->mIsVolumeMute:Z
    invoke-static {v4, v5}, Lcom/samsung/musicplus/player/PlayerActivity;->access$802(Lcom/samsung/musicplus/player/PlayerActivity;Z)Z

    .line 756
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-virtual {v4, v7}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeBar(I)V

    .line 793
    .end local v1    # "mode":I
    :cond_49
    :goto_49
    return-void

    .line 759
    .restart local v1    # "mode":I
    :cond_4a
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$700(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v4

    invoke-virtual {v4, v8}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v3

    .line 760
    .local v3, "volume":I
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mIsVolumeMute:Z
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$800(Lcom/samsung/musicplus/player/PlayerActivity;)Z

    move-result v4

    if-eqz v4, :cond_6b

    .line 761
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # setter for: Lcom/samsung/musicplus/player/PlayerActivity;->mIsVolumeMute:Z
    invoke-static {v4, v7}, Lcom/samsung/musicplus/player/PlayerActivity;->access$802(Lcom/samsung/musicplus/player/PlayerActivity;Z)Z

    .line 762
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeBar(I)V

    goto :goto_49

    .line 764
    :cond_6b
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButton(I)V

    goto :goto_49

    .line 767
    .end local v1    # "mode":I
    .end local v3    # "volume":I
    :cond_75
    const-string v4, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_be

    .line 768
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mVolumeUpdateBlock:Z
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$600(Lcom/samsung/musicplus/player/PlayerActivity;)Z

    move-result v4

    if-nez v4, :cond_49

    .line 774
    const-string v4, "android.media.EXTRA_VOLUME_STREAM_TYPE"

    invoke-virtual {p2, v4, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 775
    .local v2, "stream":I
    if-ne v2, v8, :cond_49

    .line 776
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mIsVolumeMute:Z
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$800(Lcom/samsung/musicplus/player/PlayerActivity;)Z

    move-result v4

    if-nez v4, :cond_49

    .line 777
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$700(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v4

    invoke-virtual {v4, v8}, Lcom/samsung/library/music/audio/SecAudioManager;->getStreamVolume(I)I

    move-result v3

    .line 778
    .restart local v3    # "volume":I
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->updateVolumeButton(I)V

    .line 779
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-virtual {v4}, Lcom/samsung/musicplus/player/FullPlayerView;->isVolumeBarShowing()Z

    move-result v4

    if-eqz v4, :cond_49

    .line 782
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/samsung/musicplus/player/FullPlayerView;->invalidateVolumeBar(I)V

    goto :goto_49

    .line 786
    .end local v2    # "stream":I
    .end local v3    # "volume":I
    :cond_be
    const-string v4, "com.samsung.musicplus.action.AUDIO_PATH_CHANGED"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_49

    .line 789
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # invokes: Lcom/samsung/musicplus/player/PlayerActivity;->hideOptionsMenu()V
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$900(Lcom/samsung/musicplus/player/PlayerActivity;)V

    .line 790
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isAudioShockWarningEnabled()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/samsung/musicplus/player/FullPlayerView;->setVolumeSeekbarDualMode(Z)V

    .line 791
    iget-object v4, p0, Lcom/samsung/musicplus/player/PlayerActivity$7;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    # getter for: Lcom/samsung/musicplus/player/PlayerActivity;->mPlayerView:Lcom/samsung/musicplus/player/FullPlayerView;
    invoke-static {v4}, Lcom/samsung/musicplus/player/PlayerActivity;->access$500(Lcom/samsung/musicplus/player/PlayerActivity;)Lcom/samsung/musicplus/player/FullPlayerView;

    move-result-object v4

    invoke-virtual {v4}, Lcom/samsung/musicplus/player/FullPlayerView;->showVolumePanel()V

    goto/16 :goto_49
.end method
