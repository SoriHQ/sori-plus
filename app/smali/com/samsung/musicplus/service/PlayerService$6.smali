.class Lcom/samsung/musicplus/service/PlayerService$6;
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
    .line 587
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$6;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 590
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.musicplus.action.AUDIO_PATH_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 591
    .local v0, "i":Landroid/content/Intent;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$6;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V

    .line 592
    return-void
.end method
