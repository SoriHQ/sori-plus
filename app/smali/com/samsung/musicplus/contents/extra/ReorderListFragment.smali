.class public Lcom/samsung/musicplus/contents/extra/ReorderListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;
.source "ReorderListFragment.java"


# static fields
.field private static final PLAYLIST_ID:Ljava/lang/String; = "playlist_id"

.field public static final SAVED_INSTANCE_REORDER_CHANGED:Ljava/lang/String; = "saved_reorder_changed"


# instance fields
.field private mIsReorderChanged:Z

.field private mPlaylistId:J

.field private mReorderKey:Ljava/lang/String;

.field private mReorderList:I

.field private mWaitingReorder:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 26
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;-><init>()V

    .line 34
    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mWaitingReorder:Z

    .line 36
    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mIsReorderChanged:Z

    return-void
.end method

.method static synthetic access$002(Lcom/samsung/musicplus/contents/extra/ReorderListFragment;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/ReorderListFragment;
    .param p1, "x1"    # Z

    .prologue
    .line 26
    iput-boolean p1, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mWaitingReorder:Z

    return p1
.end method

.method static synthetic access$102(Lcom/samsung/musicplus/contents/extra/ReorderListFragment;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/ReorderListFragment;
    .param p1, "x1"    # Z

    .prologue
    .line 26
    iput-boolean p1, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mIsReorderChanged:Z

    return p1
.end method

.method public static getNewInstance(IILjava/lang/String;JZ)Landroid/app/Fragment;
    .registers 9
    .param p0, "list"    # I
    .param p1, "mode"    # I
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "playlistId"    # J
    .param p5, "isReorderChanged"    # Z

    .prologue
    .line 45
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 46
    .local v0, "data":Landroid/os/Bundle;
    const-string v2, "list"

    invoke-virtual {v0, v2, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 47
    const-string v2, "mode"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 48
    const-string v2, "key"

    invoke-virtual {v0, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const-string v2, "playlist_id"

    invoke-virtual {v0, v2, p3, p4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 50
    const-string v2, "saved_reorder_changed"

    invoke-virtual {v0, v2, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 51
    new-instance v1, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;

    invoke-direct {v1}, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;-><init>()V

    .line 52
    .local v1, "fg":Landroid/app/Fragment;
    invoke-virtual {v1, v0}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 53
    return-object v1
.end method


# virtual methods
.method protected addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 2
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 136
    return-object p1
.end method

.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 6

    .prologue
    .line 125
    new-instance v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f040029

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    return-object v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 85
    invoke-virtual {p0}, Landroid/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 86
    .local v0, "data":Landroid/os/Bundle;
    const-string v2, "list"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mReorderList:I

    .line 87
    const-string v2, "key"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mReorderKey:Ljava/lang/String;

    .line 88
    const-string v2, "playlist_id"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mPlaylistId:J

    .line 89
    const-string v2, "saved_reorder_changed"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mIsReorderChanged:Z

    .line 91
    if-eqz p1, :cond_2f

    .line 92
    const-string v2, "saved_reorder_changed"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mIsReorderChanged:Z

    .line 96
    :cond_2f
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getListView()Landroid/widget/ListView;

    move-result-object v1

    .line 97
    .local v1, "lv":Landroid/widget/ListView;
    instance-of v2, v1, Lcom/samsung/musicplus/widget/list/ReorderListView;

    if-eqz v2, :cond_42

    move-object v2, v1

    .line 98
    check-cast v2, Lcom/samsung/musicplus/widget/list/ReorderListView;

    new-instance v3, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;

    invoke-direct {v3, p0, v1}, Lcom/samsung/musicplus/contents/extra/ReorderListFragment$1;-><init>(Lcom/samsung/musicplus/contents/extra/ReorderListFragment;Landroid/widget/ListView;)V

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/widget/list/ReorderListView;->setDropListener(Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;)V

    .line 114
    :cond_42
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 115
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 79
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 80
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setHasOptionsMenu(Z)V

    .line 81
    return-void
.end method

.method public onCreateLoader(ILandroid/os/Bundle;)Landroid/content/Loader;
    .registers 6
    .param p1, "id"    # I
    .param p2, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;"
        }
    .end annotation

    .prologue
    .line 58
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreateLoader(ILandroid/os/Bundle;)Landroid/content/Loader;

    move-result-object v0

    check-cast v0, Landroid/content/CursorLoader;

    .line 59
    .local v0, "cl":Landroid/content/CursorLoader;
    if-eqz v0, :cond_d

    .line 60
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/AsyncTaskLoader;->setUpdateThrottle(J)V

    .line 62
    :cond_d
    return-object v0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .registers 3
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "inflater"    # Landroid/view/MenuInflater;

    .prologue
    .line 147
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 7
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 130
    const v0, 0x7f040010

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 6
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 141
    return-void
.end method

.method public onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
    .registers 5
    .param p2, "data"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;",
            "Landroid/database/Cursor;",
            ")V"
        }
    .end annotation

    .prologue
    .line 67
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    .line 68
    iget-boolean v1, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mWaitingReorder:Z

    if-eqz v1, :cond_17

    .line 69
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 70
    .local v0, "lv":Landroid/widget/ListView;
    instance-of v1, v0, Lcom/samsung/musicplus/widget/list/ReorderListView;

    if-eqz v1, :cond_17

    .line 71
    check-cast v0, Lcom/samsung/musicplus/widget/list/ReorderListView;

    .end local v0    # "lv":Landroid/widget/ListView;
    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->removeDragView()V

    .line 72
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mWaitingReorder:Z

    .line 75
    :cond_17
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 26
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 119
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 120
    const-string v0, "saved_reorder_changed"

    iget-boolean v1, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mIsReorderChanged:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 121
    return-void
.end method

.method public saveListOrder()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    .line 150
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mIsReorderChanged:Z

    if-eqz v0, :cond_1b

    .line 151
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$ReorderTask;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x1

    iget-wide v3, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mPlaylistId:J

    iget v5, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mReorderList:I

    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/ReorderListFragment;->mReorderKey:Ljava/lang/String;

    invoke-direct/range {v0 .. v7}, Lcom/samsung/musicplus/util/FileOperationTask$ReorderTask;-><init>(Landroid/app/Activity;ZJILjava/lang/String;Z)V

    new-array v1, v7, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 156
    :goto_1a
    return-void

    .line 154
    :cond_1b
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto :goto_1a
.end method
