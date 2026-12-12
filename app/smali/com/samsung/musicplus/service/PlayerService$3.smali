.class Lcom/samsung/musicplus/service/PlayerService$3;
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
    .line 544
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$3;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 547
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1c

    .line 548
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    .line 549
    .local v0, "album":Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$3;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v1, v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1500(Lcom/samsung/musicplus/service/PlayerService;Landroid/graphics/Bitmap;)V

    .line 550
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$3;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v1}, Lcom/samsung/musicplus/service/PlayerService;->access$1600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/media/RemoteControlClient;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 551
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$3;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v1, v0}, Lcom/samsung/musicplus/service/PlayerService;->access$1700(Lcom/samsung/musicplus/service/PlayerService;Landroid/graphics/Bitmap;)V

    .line 554
    .end local v0    # "album":Landroid/graphics/Bitmap;
    :cond_1c
    return-void
.end method
