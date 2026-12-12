.class Lcom/samsung/musicplus/player/NowPlayingListFragment$3;
.super Landroid/os/Handler;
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
    .line 357
    iput-object p1, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$3;->this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 359
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$3;->this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->access$200(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V

    .line 360
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment$3;->this$0:Lcom/samsung/musicplus/player/NowPlayingListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->access$300(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V

    .line 361
    return-void
.end method
