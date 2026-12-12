.class Lcom/samsung/musicplus/player/PlayerActivity$6;
.super Landroid/os/Handler;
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
    .line 594
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerActivity$6;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 597
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity$6;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->access$602(Lcom/samsung/musicplus/player/PlayerActivity;Z)Z

    .line 598
    return-void
.end method
