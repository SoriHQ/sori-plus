.class public abstract Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;
.source "CommonToggleViewListFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment$ViewTypeChangeListener;


# instance fields
.field private mPause:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;-><init>()V

    .line 21
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->mPause:Z

    return-void
.end method

.method private changeViewType(I)V
    .registers 5
    .param p1, "viewType"    # I

    .prologue
    const/high16 v2, 0x40000

    .line 94
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->finishActionMode()V

    .line 95
    if-nez p1, :cond_13

    .line 96
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    xor-int/2addr v0, v2

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    .line 102
    :goto_c
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->initializeList()V

    .line 103
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->saveListType()V

    .line 104
    return-void

    .line 98
    :cond_13
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "GRID"

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/logging/FeatureLogger;->insertLog(Landroid/content/Context;Ljava/lang/String;)V

    .line 100
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    or-int/2addr v0, v2

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    goto :goto_c
.end method

.method private restoreListType()V
    .registers 5

    .prologue
    .line 117
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->getPrefKey()Ljava/lang/String;

    move-result-object v0

    .line 118
    .local v0, "key":Ljava/lang/String;
    if-eqz v0, :cond_16

    .line 119
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 120
    .local v1, "preferences":Landroid/content/SharedPreferences;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->getPrefKey()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    .line 122
    .end local v1    # "preferences":Landroid/content/SharedPreferences;
    :cond_16
    return-void
.end method

.method private saveListType()V
    .registers 5

    .prologue
    .line 107
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->getPrefKey()Ljava/lang/String;

    move-result-object v1

    .line 108
    .local v1, "key":Ljava/lang/String;
    if-eqz v1, :cond_16

    .line 109
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 110
    .local v2, "preferences":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 111
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 112
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 114
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v2    # "preferences":Landroid/content/SharedPreferences;
    :cond_16
    return-void
.end method


# virtual methods
.method protected abstract getPrefKey()Ljava/lang/String;
.end method

.method protected initializeList()V
    .registers 2

    .prologue
    .line 79
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_9
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setViewType(I)V

    .line 80
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->initializeList()V

    .line 81
    return-void

    .line 79
    :cond_10
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public onChangeViewType(I)V
    .registers 3
    .param p1, "type"    # I

    .prologue
    .line 87
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->mPause:Z

    if-nez v0, :cond_7

    .line 88
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->changeViewType(I)V

    .line 90
    :cond_7
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 25
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 26
    if-nez p1, :cond_10

    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 27
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->restoreListType()V

    .line 29
    :cond_10
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 5
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 59
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    packed-switch v1, :pswitch_data_26

    .line 74
    :cond_7
    :goto_7
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v1

    return v1

    .line 63
    :pswitch_c
    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->mPause:Z

    if-nez v1, :cond_7

    .line 66
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getViewType()I

    move-result v1

    invoke-static {v1}, Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment;->getInstance(I)Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment;

    move-result-object v0

    .line 67
    .local v0, "dialog":Lcom/samsung/musicplus/dialog/ViewTypeDialogFragment;
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/Fragment;->setTargetFragment(Landroid/app/Fragment;I)V

    .line 68
    invoke-virtual {p0}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v2, "view_by"

    invoke-virtual {v0, v1, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_7

    .line 59
    :pswitch_data_26
    .packed-switch 0x7f0a0126
        :pswitch_c
    .end packed-switch
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 39
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->mPause:Z

    .line 40
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onPause()V

    .line 41
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 45
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    .line 46
    const v1, 0x7f0a0126

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 47
    .local v0, "viewAs":Landroid/view/MenuItem;
    if-nez v0, :cond_d

    .line 55
    :goto_c
    return-void

    .line 50
    :cond_d
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 51
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_c

    .line 53
    :cond_1a
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_c
.end method

.method public onResume()V
    .registers 2

    .prologue
    .line 33
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onResume()V

    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->mPause:Z

    .line 35
    return-void
.end method
