.class Lcom/samsung/musicplus/widget/fragment/ListFragment$3;
.super Ljava/lang/Object;
.source "ListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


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
    .line 65
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment$3;->this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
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
            "IJ)Z"
        }
    .end annotation

    .prologue
    .line 69
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment$3;->this$0:Lcom/samsung/musicplus/widget/fragment/ListFragment;

    move-object v1, p1

    check-cast v1, Landroid/widget/AbsListView;

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onListItemLongClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)Z

    move-result v0

    return v0
.end method
