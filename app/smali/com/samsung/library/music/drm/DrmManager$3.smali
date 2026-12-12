.class Lcom/samsung/library/music/drm/DrmManager$3;
.super Ljava/lang/Object;
.source "DrmManager.java"

# interfaces
.implements Landroid/drm/DrmManagerClient$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/library/music/drm/DrmManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/library/music/drm/DrmManager;


# direct methods
.method constructor <init>(Lcom/samsung/library/music/drm/DrmManager;)V
    .registers 2

    .prologue
    .line 2220
    iput-object p1, p0, Lcom/samsung/library/music/drm/DrmManager$3;->this$0:Lcom/samsung/library/music/drm/DrmManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/drm/DrmManagerClient;Landroid/drm/DrmErrorEvent;)V
    .registers 6
    .param p1, "client"    # Landroid/drm/DrmManagerClient;
    .param p2, "event"    # Landroid/drm/DrmErrorEvent;

    .prologue
    .line 2225
    const-string v0, "MusicDrm"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DrmManagerClient onError event.getType(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/drm/DrmEvent;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2227
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager$3;->this$0:Lcom/samsung/library/music/drm/DrmManager;

    invoke-static {v0}, Lcom/samsung/library/music/drm/DrmManager;->access$500(Lcom/samsung/library/music/drm/DrmManager;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_36

    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager$3;->this$0:Lcom/samsung/library/music/drm/DrmManager;

    invoke-static {v0}, Lcom/samsung/library/music/drm/DrmManager;->access$100(Lcom/samsung/library/music/drm/DrmManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 2233
    new-instance v0, Lcom/samsung/library/music/drm/DrmManager$3$1;

    invoke-direct {v0, p0}, Lcom/samsung/library/music/drm/DrmManager$3$1;-><init>(Lcom/samsung/library/music/drm/DrmManager$3;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2256
    :cond_35
    :goto_35
    return-void

    .line 2246
    :cond_36
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager$3;->this$0:Lcom/samsung/library/music/drm/DrmManager;

    invoke-static {v0}, Lcom/samsung/library/music/drm/DrmManager;->access$400(Lcom/samsung/library/music/drm/DrmManager;)Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 2248
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager$3;->this$0:Lcom/samsung/library/music/drm/DrmManager;

    invoke-static {v0}, Lcom/samsung/library/music/drm/DrmManager;->access$400(Lcom/samsung/library/music/drm/DrmManager;)Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager$3;->this$0:Lcom/samsung/library/music/drm/DrmManager;

    invoke-static {v1}, Lcom/samsung/library/music/drm/DrmManager;->access$100(Lcom/samsung/library/music/drm/DrmManager;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-interface {v0, v1, v2}, Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;->onAcquireStatus(Ljava/lang/String;I)V

    goto :goto_35
.end method
