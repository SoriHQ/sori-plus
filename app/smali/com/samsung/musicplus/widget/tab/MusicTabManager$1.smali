.class Lcom/samsung/musicplus/widget/tab/MusicTabManager$1;
.super Ljava/lang/Object;
.source "MusicTabManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/tab/MusicTabManager;->addTabs([IILandroid/os/Bundle;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/tab/MusicTabManager;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)V
    .registers 2

    .prologue
    .line 203
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$1;->this$0:Lcom/samsung/musicplus/widget/tab/MusicTabManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 207
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$1;->this$0:Lcom/samsung/musicplus/widget/tab/MusicTabManager;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->access$000(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)V

    .line 208
    return-void
.end method
