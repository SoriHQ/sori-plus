.class Lcom/samsung/musicplus/player/FullPlayerView$2;
.super Landroid/content/BroadcastReceiver;
.source "FullPlayerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/FullPlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 2

    .prologue
    .line 380
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$2;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 384
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$2;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$100(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 385
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$2;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$100(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;->startRequery()V

    .line 387
    :cond_11
    return-void
.end method
