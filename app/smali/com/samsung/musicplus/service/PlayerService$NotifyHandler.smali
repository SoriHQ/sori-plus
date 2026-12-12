.class Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;
.super Landroid/os/Handler;
.source "PlayerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/PlayerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NotifyHandler"
.end annotation


# static fields
.field private static final NOTIFY_META_CHANGED:I = 0x1

.field private static final NOTIFY_MUSIC_INFO:I = 0x7

.field private static final NOTIFY_PLAYSTATE_CHANGED:I = 0x2

.field private static final NOTIFY_PREPARE_COMPLETED:I = 0x3

.field private static final NOTIFY_QUEUE_CHANGED:I = 0x4

.field private static final THROTTLE:I = 0x64

.field private static final THROTTLE_NOTIFICATION:I = 0x1f4

.field private static final UPDATE_NOTIFICATION_ALL_INFO:I = 0x5

.field private static final UPDATE_NOTIFICATION_PLAYSTATUS:I = 0x6


# instance fields
.field private mService:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 2
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 2562
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 2563
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    .line 2564
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 2618
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_44

    .line 2647
    :goto_5
    return-void

    .line 2620
    :pswitch_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    const-string v1, "com.android.music.metachanged"

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3000(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;)V

    .line 2621
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->sendMusicInfo()V

    goto :goto_5

    .line 2624
    :pswitch_11
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    const-string v1, "com.android.music.playstatechanged"

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3000(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;)V

    .line 2625
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$3700(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 2626
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->sendMusicInfo()V

    goto :goto_5

    .line 2629
    :pswitch_21
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    const-string v1, "com.samsung.musicplus.action.PREPARE_COMPLETED"

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3000(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;)V

    goto :goto_5

    .line 2632
    :pswitch_29
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    const-string v1, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3000(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;)V

    goto :goto_5

    .line 2635
    :pswitch_31
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$2700(Lcom/samsung/musicplus/service/PlayerService;)V

    goto :goto_5

    .line 2638
    :pswitch_37
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$3800(Lcom/samsung/musicplus/service/PlayerService;)V

    goto :goto_5

    .line 2642
    :pswitch_3d
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->mService:Lcom/samsung/musicplus/service/PlayerService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3900(Lcom/samsung/musicplus/service/PlayerService;Z)V

    goto :goto_5

    .line 2618
    :pswitch_data_44
    .packed-switch 0x1
        :pswitch_6
        :pswitch_11
        :pswitch_21
        :pswitch_29
        :pswitch_31
        :pswitch_37
        :pswitch_3d
    .end packed-switch
.end method

.method notifyMetaChanged()V
    .registers 2

    .prologue
    .line 2568
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 2569
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2570
    return-void
.end method

.method notifyPlayStatusChanged()V
    .registers 3

    .prologue
    const/4 v1, 0x2

    .line 2574
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2576
    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2577
    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2578
    return-void
.end method

.method notifyPrepareCompleted()V
    .registers 2

    .prologue
    const/4 v0, 0x3

    .line 2582
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2583
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2584
    return-void
.end method

.method notifyQueueChange(I)V
    .registers 5
    .param p1, "delay"    # I

    .prologue
    const/4 v2, 0x4

    .line 2612
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2613
    int-to-long v0, p1

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2614
    return-void
.end method

.method removeMusicInfoMsg()V
    .registers 2

    .prologue
    .line 2602
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 2603
    return-void
.end method

.method sendMusicInfo()V
    .registers 4

    .prologue
    const/4 v2, 0x7

    .line 2597
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2598
    const-wide/16 v0, 0x64

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2599
    return-void
.end method

.method updateNotificationAllInfo()V
    .registers 4

    .prologue
    const/4 v2, 0x5

    .line 2587
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2588
    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2589
    return-void
.end method

.method updateNotificationPlayStatus()V
    .registers 4

    .prologue
    const/4 v2, 0x6

    .line 2592
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2593
    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2594
    return-void
.end method
