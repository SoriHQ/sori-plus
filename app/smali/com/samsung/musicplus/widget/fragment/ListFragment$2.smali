.class Lcom/samsung/musicplus/widget/fragment/ListFragment$2;
.super Ljava/lang/Object;
.source "ListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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
    .line 58
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment$2;->this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 12
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 61
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment$2;->this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;

    move-object v1, p1

    check-cast v1, Landroid/widget/AbsListView;

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V

    .line 62
    return-void
.end method
