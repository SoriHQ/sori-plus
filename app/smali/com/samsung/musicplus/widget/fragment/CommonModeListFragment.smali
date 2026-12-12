.class public Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonListFragment;
.source "CommonModeListFragment.java"


# static fields
.field public static final CLOSE_LOADING_POPUP:I = 0x1

.field public static final HEADER:Ljava/lang/String; = "header"

.field public static final MODE:Ljava/lang/String; = "mode"

.field public static final SHOW_DELETING_POPUP:I = 0x2

.field public static final SHOW_LOADING_POPUP:I


# instance fields
.field private mActivity:Landroid/app/Activity;

.field private mLoadingProgress:Landroid/app/ProgressDialog;

.field private final mLoadingProgressBarHandler:Landroid/os/Handler;

.field protected mMode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 14
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;-><init>()V

    .line 48
    new-instance v0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment$1;-><init>(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgressBarHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/ProgressDialog;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    .prologue
    .line 14
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgress:Landroid/app/ProgressDialog;

    return-object v0
.end method

.method static synthetic access$002(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;
    .param p1, "x1"    # Landroid/app/ProgressDialog;

    .prologue
    .line 14
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgress:Landroid/app/ProgressDialog;

    return-object p1
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;)Landroid/app/Activity;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;

    .prologue
    .line 14
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mActivity:Landroid/app/Activity;

    return-object v0
.end method


# virtual methods
.method public hideLoading()V
    .registers 3

    .prologue
    .line 41
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgressBarHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 42
    return-void
.end method

.method public hideLoading(I)V
    .registers 6
    .param p1, "delay"    # I

    .prologue
    .line 45
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgressBarHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 46
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 100
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 102
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->unregisterForContextMenu(Landroid/view/View;)V

    .line 103
    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .registers 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 87
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mActivity:Landroid/app/Activity;

    .line 88
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onAttach(Landroid/app/Activity;)V

    .line 89
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 93
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 94
    .local v0, "data":Landroid/os/Bundle;
    const-string v1, "mode"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mMode:I

    .line 95
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 96
    return-void
.end method

.method public onDestroy()V
    .registers 5

    .prologue
    .line 107
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgressBarHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 108
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgress:Landroid/app/ProgressDialog;

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 110
    :try_start_12
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_17} :catch_1b

    .line 119
    :cond_17
    :goto_17
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onDestroy()V

    .line 120
    return-void

    .line 111
    :catch_1b
    move-exception v0

    .line 115
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v1, "MusicUiList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "mLoadingProgressBarHandler "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_17
.end method

.method public showDeleting()V
    .registers 3

    .prologue
    .line 37
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgressBarHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 38
    return-void
.end method

.method public showLoading()V
    .registers 3

    .prologue
    .line 33
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->mLoadingProgressBarHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 34
    return-void
.end method
