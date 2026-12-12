.class Lcom/samsung/musicplus/service/PlayerService$14;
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
    .line 1001
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$14;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v2, 0x0

    .line 1004
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$14;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0}, Lcom/samsung/musicplus/service/PlayerService;->access$3200(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 1005
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$14;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3302(Lcom/samsung/musicplus/service/PlayerService;Z)Z

    .line 1006
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$14;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->access$300(Lcom/samsung/musicplus/service/PlayerService;Z)V

    .line 1007
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$14;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->access$3302(Lcom/samsung/musicplus/service/PlayerService;Z)Z

    .line 1009
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$14;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->access$3400(Lcom/samsung/musicplus/service/PlayerService;Z)V

    .line 1010
    return-void
.end method
