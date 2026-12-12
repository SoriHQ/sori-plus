.class Lcom/samsung/musicplus/service/PlayerService$5;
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
    .line 580
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$5;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 583
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$5;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v0, p2}, Lcom/samsung/musicplus/service/PlayerService;->access$2200(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Intent;)V

    .line 584
    return-void
.end method
