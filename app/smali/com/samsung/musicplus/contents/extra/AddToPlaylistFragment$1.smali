.class Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$1;
.super Landroid/os/Handler;
.source "AddToPlaylistFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;)V
    .registers 2

    .prologue
    .line 112
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 116
    :try_start_0
    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;->setListShown(Z)V
    :try_end_6
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_6} :catch_7

    .line 122
    :goto_6
    return-void

    .line 117
    :catch_7
    move-exception v0

    .line 118
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "add_to_playlist"

    const-string v2, "Maybe this case is that the view is not prepared, so try again"

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;->access$100(Lcom/samsung/musicplus/contents/extra/AddToPlaylistFragment;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x12c

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_6
.end method
