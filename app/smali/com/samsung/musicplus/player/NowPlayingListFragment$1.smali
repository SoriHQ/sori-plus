.class Lcom/samsung/musicplus/player/NowPlayingListFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "NowPlayingListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/NowPlayingListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V
    .registers 2

    .prologue
    .line 99
    iput-object p1, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$1;->this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 103
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$1;->this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->access$000(Lcom/samsung/musicplus/player/NowPlayingListFragment;)Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 104
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$1;->this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->access$000(Lcom/samsung/musicplus/player/NowPlayingListFragment;)Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;->startRequery()V

    .line 106
    :cond_11
    return-void
.end method
