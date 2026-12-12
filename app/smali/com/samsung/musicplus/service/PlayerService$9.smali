.class Lcom/samsung/musicplus/service/PlayerService$9;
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
.field mIsRinging:Z

.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 3

    .prologue
    .line 711
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 713
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService$9;->mIsRinging:Z

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v8, 0x1

    .line 717
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 718
    .local v0, "action":Ljava/lang/String;
    const-string v5, "MusicService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mSystemReceiver action : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 724
    const-string v5, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_38

    .line 725
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z
    invoke-static {v5}, Lcom/samsung/musicplus/service/PlayerService;->access$1900(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v5

    if-eqz v5, :cond_37

    .line 734
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v5, v8}, Lcom/samsung/musicplus/service/PlayerService;->stopForeground(Z)V

    .line 735
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->updateNotificationAllInfo()V
    invoke-static {v5}, Lcom/samsung/musicplus/service/PlayerService;->access$2700(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 769
    :cond_37
    :goto_37
    return-void

    .line 737
    :cond_38
    const-string v5, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4b

    .line 738
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->stop()V
    invoke-static {v5}, Lcom/samsung/musicplus/service/PlayerService;->access$2800(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 740
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v5}, Lcom/samsung/musicplus/service/PlayerService;->stopSelf()V

    goto :goto_37

    .line 741
    :cond_4b
    const-string v5, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c5

    .line 742
    const-string v5, "status"

    invoke-virtual {p2, v5, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 744
    .local v4, "status":I
    const-string v5, "level"

    const/4 v6, -0x1

    invoke-virtual {p2, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 745
    .local v2, "level":I
    const-string v5, "MusicService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mSystemReceiver - batteryLevel: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " batteryStatus: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    const/4 v5, 0x2

    if-eq v4, v5, :cond_37

    if-gt v2, v8, :cond_37

    .line 748
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v5}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    .line 749
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v5}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/musicplus/util/UiUtils;->isMusicUiTop(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_b1

    .line 750
    new-instance v1, Landroid/content/Intent;

    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const-class v6, Lcom/samsung/musicplus/dialog/LowBatteryPopup;

    invoke-direct {v1, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 751
    .local v1, "i":Landroid/content/Intent;
    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 752
    const/high16 v5, 0x10000000

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 753
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v5, v1}, Lcom/samsung/musicplus/service/PlayerService;->startActivity(Landroid/content/Intent;)V

    goto :goto_37

    .line 755
    .end local v1    # "i":Landroid/content/Intent;
    :cond_b1
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const v6, 0x7f0e00cd

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->simpleWarningNoti(I)V
    invoke-static {v5, v6}, Lcom/samsung/musicplus/service/PlayerService;->access$2900(Lcom/samsung/musicplus/service/PlayerService;I)V

    .line 756
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # invokes: Lcom/samsung/musicplus/service/PlayerService;->stop()V
    invoke-static {v5}, Lcom/samsung/musicplus/service/PlayerService;->access$2800(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 757
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v5}, Lcom/samsung/musicplus/service/PlayerService;->stopSelf()V

    goto/16 :goto_37

    .line 760
    .end local v2    # "level":I
    .end local v4    # "status":I
    :cond_c5
    const-string v5, "android.intent.action.PHONE_STATE"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_37

    .line 762
    const-string v5, "state"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 763
    .local v3, "state":Ljava/lang/String;
    sget-object v5, Landroid/telephony/TelephonyManager;->EXTRA_STATE_RINGING:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_df

    .line 764
    iput-boolean v8, p0, Lcom/samsung/musicplus/service/PlayerService$9;->mIsRinging:Z

    goto/16 :goto_37

    .line 765
    :cond_df
    sget-object v5, Landroid/telephony/TelephonyManager;->EXTRA_STATE_IDLE:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_37

    .line 766
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/samsung/musicplus/service/PlayerService$9;->mIsRinging:Z

    goto/16 :goto_37
.end method
