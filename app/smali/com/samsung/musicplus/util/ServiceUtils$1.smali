.class final Lcom/samsung/musicplus/util/ServiceUtils$1;
.super Ljava/lang/Thread;
.source "ServiceUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/util/ServiceUtils;->openList(Landroid/content/Context;ILjava/lang/String;[JI)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$keyWord:Ljava/lang/String;

.field final synthetic val$list:[J

.field final synthetic val$listType:I

.field final synthetic val$position:I


# direct methods
.method constructor <init>(ILjava/lang/String;[JI)V
    .registers 5

    .prologue
    .line 140
    iput p1, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$listType:I

    iput-object p2, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$keyWord:Ljava/lang/String;

    iput-object p3, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$list:[J

    iput p4, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    .line 142
    sget-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v0, :cond_5

    .line 150
    :goto_4
    return-void

    .line 146
    :cond_5
    :try_start_5
    sget-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    iget v1, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$listType:I

    iget-object v2, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$keyWord:Ljava/lang/String;

    iget-object v3, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$list:[J

    iget v4, p0, Lcom/samsung/musicplus/util/ServiceUtils$1;->val$position:I

    const/4 v5, 0x1

    invoke-interface/range {v0 .. v5}, Lcom/samsung/musicplus/service/IPlayerService;->openList(ILjava/lang/String;[JIZ)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_13} :catch_14

    goto :goto_4

    .line 147
    :catch_14
    move-exception v6

    .line 148
    .local v6, "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method
