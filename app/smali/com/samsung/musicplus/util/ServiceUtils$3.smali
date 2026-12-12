.class final Lcom/samsung/musicplus/util/ServiceUtils$3;
.super Ljava/lang/Thread;
.source "ServiceUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/util/ServiceUtils;->playPrev(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$force:Z


# direct methods
.method constructor <init>(Z)V
    .registers 2

    .prologue
    .line 399
    iput-boolean p1, p0, Lcom/samsung/musicplus/util/ServiceUtils$3;->val$force:Z

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 402
    :try_start_0
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 409
    :goto_4
    return-void

    .line 405
    :cond_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    iget-boolean v2, p0, Lcom/samsung/musicplus/util/ServiceUtils$3;->val$force:Z

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/service/IPlayerService;->prev(Z)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_4

    .line 406
    :catch_d
    move-exception v0

    .line 407
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method
