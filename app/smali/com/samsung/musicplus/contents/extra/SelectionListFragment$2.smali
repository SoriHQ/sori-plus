.class Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;
.super Ljava/lang/Object;
.source "SelectionListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setHeaderView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V
    .registers 2

    .prologue
    .line 316
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 319
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$100(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 320
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setSelectAll(Z)V

    .line 321
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$100(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 326
    :goto_1c
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$000(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V

    .line 327
    const v0, 0x8000

    invoke-virtual {p1, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    .line 328
    return-void

    .line 323
    :cond_28
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setSelectAll(Z)V

    .line 324
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$100(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_1c
.end method
