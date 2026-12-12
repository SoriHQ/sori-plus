.class Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;
.super Ljava/lang/Object;
.source "SelectionListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/extra/SelectionListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final MSG_TIMER_EXPIRED:I

.field private mIsHeaderButtonClicked:Z

.field private mTimerHandler:Landroid/os/Handler;

.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V
    .registers 3

    .prologue
    .line 359
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 360
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->MSG_TIMER_EXPIRED:I

    .line 362
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->mIsHeaderButtonClicked:Z

    .line 394
    new-instance v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3$1;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;)V

    iput-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->mTimerHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$402(Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;
    .param p1, "x1"    # Z

    .prologue
    .line 359
    iput-boolean p1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->mIsHeaderButtonClicked:Z

    return p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 9
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v4, 0x1

    .line 366
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    .line 367
    .local v2, "id":I
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-virtual {v3}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 368
    .local v0, "a":Landroid/app/Activity;
    sparse-switch v2, :sswitch_data_60

    .line 392
    :cond_e
    :goto_e
    return-void

    .line 371
    :sswitch_f
    const v3, 0x7f0a0075

    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 373
    .local v1, "checkBox":Landroid/widget/CheckBox;
    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_30

    .line 374
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setSelectAll(Z)V

    .line 378
    :goto_24
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v3}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$000(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V

    .line 379
    const v3, 0x8000

    invoke-virtual {p1, v3}, Landroid/view/View;->sendAccessibilityEvent(I)V

    goto :goto_e

    .line 376
    :cond_30
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setSelectAll(Z)V

    goto :goto_24

    .line 382
    .end local v1    # "checkBox":Landroid/widget/CheckBox;
    :sswitch_36
    iget-boolean v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->mIsHeaderButtonClicked:Z

    if-nez v3, :cond_e

    .line 383
    iput-boolean v4, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->mIsHeaderButtonClicked:Z

    .line 384
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->mTimerHandler:Landroid/os/Handler;

    const/16 v4, 0x3e8

    const-wide/16 v5, 0x12c

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 385
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v4}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I

    move-result v4

    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-virtual {v5}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;->this$0:Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-static {v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->access$300(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)[J

    move-result-object v6

    invoke-static {v3, v4, v5, v6}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->makePlaylist(Landroid/content/Context;ILandroid/app/FragmentManager;[J)V

    goto :goto_e

    .line 368
    nop

    :sswitch_data_60
    .sparse-switch
        0x7f0a0064 -> :sswitch_36
        0x7f0a0074 -> :sswitch_f
    .end sparse-switch
.end method
