.class Lcom/samsung/musicplus/util/FileOperationTask$1;
.super Ljava/lang/Object;
.source "FileOperationTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/util/FileOperationTask;->hideLoadingDelayed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/util/FileOperationTask;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/util/FileOperationTask;)V
    .registers 2

    .prologue
    .line 113
    iput-object p1, p0, Lcom/samsung/musicplus/util/FileOperationTask$1;->this$0:Lcom/samsung/musicplus/util/FileOperationTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 116
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask$1;->this$0:Lcom/samsung/musicplus/util/FileOperationTask;

    invoke-virtual {v0}, Lcom/samsung/musicplus/util/FileOperationTask;->hideLoading()V

    .line 117
    return-void
.end method
