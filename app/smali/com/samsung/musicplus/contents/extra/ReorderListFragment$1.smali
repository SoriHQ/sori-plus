.class Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;
.super Ljava/lang/Object;
.source "ReorderListFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/ReorderListFragment;

.field final synthetic val$lv:Landroid/widget/ListView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/extra/ReorderListFragment;Landroid/widget/ListView;)V
    .registers 3

    .prologue
    .line 98
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/ReorderListFragment;

    iput-object p2, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;->val$lv:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public drop(II)V
    .registers 9
    .param p1, "from"    # I
    .param p2, "to"    # I

    .prologue
    const/4 v4, 0x1

    .line 102
    const/4 v0, -0x1

    if-le p1, v0, :cond_30

    if-eq p1, p2, :cond_30

    sget-wide v0, Lcom/samsung/musicplus/util/FileOperationTask;->sReorderPlayListId:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-lez v0, :cond_30

    .line 103
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/ReorderListFragment;

    invoke-static {v0, v4}, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->access$002(Lcom/samsung/musicplus/contents/extra/ReorderListFragment;Z)Z

    .line 104
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/ReorderListFragment;

    invoke-static {v0, v4}, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->access$102(Lcom/samsung/musicplus/contents/extra/ReorderListFragment;Z)Z

    .line 105
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/ReorderListFragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;->this$0:Lcom/samsung/musicplus/contents/extra/ReorderListFragment;

    invoke-virtual {v1}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-wide v2, Lcom/samsung/musicplus/util/FileOperationTask;->sReorderPlayListId:J

    move v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/samsung/musicplus/util/FileOperationTask;->moveItem(Landroid/content/Context;Landroid/content/ContentResolver;JII)V

    .line 111
    :goto_2f
    return-void

    .line 109
    :cond_30
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;->val$lv:Landroid/widget/ListView;

    check-cast v0, Lcom/samsung/musicplus/widget/list/ReorderListView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->removeDragView()V

    goto :goto_2f
.end method
