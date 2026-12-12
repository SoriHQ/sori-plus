.class Lcom/samsung/musicplus/service/PlayerListManager$1;
.super Ljava/lang/Object;
.source "PlayerListManager.java"

# interfaces
.implements Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver$OnContentChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/service/PlayerListManager;->startContentObserving(Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerListManager;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerListManager;)V
    .registers 2

    .prologue
    .line 168
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerListManager$1;->this$0:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .registers 7

    .prologue
    .line 171
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager$1;->this$0:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-static {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->access$000(Lcom/samsung/musicplus/service/PlayerListManager;)Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;

    move-result-object v4

    if-eqz v4, :cond_29

    .line 172
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager$1;->this$0:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurAudioId()J

    move-result-wide v1

    .line 175
    .local v1, "prev":J
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager$1;->this$0:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->doOrganizeQueue()Z

    move-result v3

    .line 177
    .local v3, "queueChanged":Z
    const/4 v0, 0x0

    .line 178
    .local v0, "currentSongChanged":Z
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager$1;->this$0:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurAudioId()J

    move-result-wide v4

    cmp-long v4, v1, v4

    if-eqz v4, :cond_20

    .line 179
    const/4 v0, 0x1

    .line 181
    :cond_20
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager$1;->this$0:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-static {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->access$000(Lcom/samsung/musicplus/service/PlayerListManager;)Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;

    move-result-object v4

    invoke-interface {v4, v0, v3}, Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;->onChanged(ZZ)V

    .line 183
    .end local v0    # "currentSongChanged":Z
    .end local v1    # "prev":J
    .end local v3    # "queueChanged":Z
    :cond_29
    return-void
.end method
