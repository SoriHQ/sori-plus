.class Lcom/samsung/musicplus/service/PlayerService$1$1;
.super Ljava/lang/Object;
.source "PlayerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/service/PlayerService$1;->normalDrmRequest(Landroid/os/Bundle;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/service/PlayerService$1;

.field final synthetic val$data:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService$1;Landroid/os/Bundle;)V
    .registers 3

    .prologue
    .line 476
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$1$1;->this$1:Lcom/samsung/musicplus/service/PlayerService$1;

    iput-object p2, p0, Lcom/samsung/musicplus/service/PlayerService$1$1;->val$data:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 480
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1$1;->this$1:Lcom/samsung/musicplus/service/PlayerService$1;

    iget-object v1, v1, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/musicplus/util/UiUtils;->isMusicUiTop(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 482
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.musicplus.action.DRM_REQUEST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 483
    .local v0, "i":Landroid/content/Intent;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1$1;->val$data:Landroid/os/Bundle;

    if-eqz v1, :cond_1e

    .line 484
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1$1;->val$data:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 486
    :cond_1e
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$1$1;->this$1:Lcom/samsung/musicplus/service/PlayerService$1;

    iget-object v1, v1, Lcom/samsung/musicplus/service/PlayerService$1;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V

    .line 488
    .end local v0    # "i":Landroid/content/Intent;
    :cond_25
    return-void
.end method
