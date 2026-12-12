.class Lcom/samsung/musicplus/widget/fragment/CommonListFragment$1;
.super Ljava/lang/Object;
.source "CommonListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setListToTop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/fragment/CommonListFragment;

.field final synthetic val$lv:Landroid/widget/AbsListView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/fragment/CommonListFragment;Landroid/widget/AbsListView;)V
    .registers 3

    .prologue
    .line 533
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment$1;->this$0:Lcom/samsung/musicplus/widget/fragment/CommonListFragment;

    iput-object p2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment$1;->val$lv:Landroid/widget/AbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 537
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment$1;->val$lv:Landroid/widget/AbsListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 538
    return-void
.end method
