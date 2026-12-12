.class Lcom/samsung/musicplus/widget/tab/MusicTabManager$3;
.super Ljava/lang/Object;
.source "MusicTabManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/tab/MusicTabManager;->onTabChanged(Ljava/lang/String;)V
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
    .line 485
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$3;->this$0:Lcom/samsung/musicplus/widget/tab/MusicTabManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 489
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$3;->this$0:Lcom/samsung/musicplus/widget/tab/MusicTabManager;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->access$100(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabContentView()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/View;->requestFocus(I)Z

    .line 490
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$3;->this$0:Lcom/samsung/musicplus/widget/tab/MusicTabManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->access$200(Lcom/samsung/musicplus/widget/tab/MusicTabManager;Z)V

    .line 491
    return-void
.end method
