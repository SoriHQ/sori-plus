.class Lcom/samsung/musicplus/widget/fragment/ListFragment$1;
.super Ljava/lang/Object;
.source "ListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/fragment/ListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/fragment/ListFragment;)V
    .registers 2

    .prologue
    .line 51
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 54
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/ListFragment;)Landroid/widget/AbsListView;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->access$000(Lcom/samsung/musicplus/widget/fragment/ListFragment;)Landroid/widget/AbsListView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->focusableViewAvailable(Landroid/view/View;)V

    .line 55
    return-void
.end method
