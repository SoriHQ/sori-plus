.class Lcom/samsung/musicplus/widget/tab/AbsTabController$1;
.super Ljava/lang/Object;
.source "AbsTabController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/tab/AbsTabController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/tab/AbsTabController;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/tab/AbsTabController;)V
    .registers 2

    .prologue
    .line 51
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController$1;->this$0:Lcom/samsung/musicplus/widget/tab/AbsTabController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 54
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController$1;->this$0:Lcom/samsung/musicplus/widget/tab/AbsTabController;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->access$100(Lcom/samsung/musicplus/widget/tab/AbsTabController;)Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController$1;->this$0:Lcom/samsung/musicplus/widget/tab/AbsTabController;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->access$000(Lcom/samsung/musicplus/widget/tab/AbsTabController;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;->onPageSelected(I)V

    .line 55
    return-void
.end method
