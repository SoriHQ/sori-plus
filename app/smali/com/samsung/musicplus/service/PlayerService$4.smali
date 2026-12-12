.class Lcom/samsung/musicplus/service/PlayerService$4;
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
.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 2

    .prologue
    .line 559
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 563
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1400(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1800(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1900(Lcom/samsung/musicplus/service/PlayerService;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 577
    :cond_2d
    :goto_2d
    return-void

    .line 572
    :cond_2e
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v1}, Lcom/samsung/musicplus/service/PlayerService;->access$2000(Lcom/samsung/musicplus/service/PlayerService;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Service;->stopSelf(I)V

    .line 574
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_2d

    .line 575
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$4;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$2100(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_2d
.end method
