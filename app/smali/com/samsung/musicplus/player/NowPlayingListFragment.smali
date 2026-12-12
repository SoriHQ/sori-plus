.class public Lcom/samsung/musicplus/player/NowPlayingListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonListFragment;
.source "NowPlayingListFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/player/NowPlayingCursorLoader$OnQueryCompleteListener;
.implements Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;


# static fields
.field private static final DEBUG:Z = false

.field private static final ENABLE_REORDER:Z = false

.field public static final FRAGMENT_TAG:Ljava/lang/String; = "now_playing_list"

.field private static final LIST_ANIMATION_DURATION:I = 0x64

.field private static final USE_SERVICE_LIST:Z = true


# instance fields
.field private mCountView:Landroid/widget/TextView;

.field private mListUpdateHandler:Landroid/os/Handler;

.field private mListUpdater:Landroid/os/Handler;

.field private mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

.field private mMoveToCurrentSong:Z

.field private final mQueueReceiver:Landroid/content/BroadcastReceiver;

.field private mTotalView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 59
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;-><init>()V

    .line 85
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mMoveToCurrentSong:Z

    .line 99
    new-instance v0, Lcom/samsung/musicplus/player/NowPlayingListFragment$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment$1;-><init>(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mQueueReceiver:Landroid/content/BroadcastReceiver;

    .line 263
    new-instance v0, Lcom/samsung/musicplus/player/NowPlayingListFragment$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment$2;-><init>(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mListUpdater:Landroid/os/Handler;

    .line 357
    new-instance v0, Lcom/samsung/musicplus/player/NowPlayingListFragment$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment$3;-><init>(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mListUpdateHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/player/NowPlayingListFragment;)Lcom/samsung/musicplus/player/NowPlayingCursorLoader;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/player/NowPlayingListFragment;

    .prologue
    .line 59
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/NowPlayingListFragment;

    .prologue
    .line 59
    invoke-direct {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->updateListWhenQueryComplete()V

    return-void
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/NowPlayingListFragment;

    .prologue
    .line 59
    invoke-direct {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->updateTotalCount()V

    return-void
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/player/NowPlayingListFragment;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/player/NowPlayingListFragment;

    .prologue
    .line 59
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->invalidateAllViews()V

    return-void
.end method

.method private disableDeleteOption(Landroid/view/Menu;)V
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 320
    const v1, 0x7f0a0118

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 321
    .local v0, "delete":Landroid/view/MenuItem;
    if-eqz v0, :cond_d

    .line 322
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 324
    :cond_d
    return-void
.end method

.method private disableRemoveOption(Landroid/view/Menu;)V
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 327
    const v1, 0x7f0a0117

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 328
    .local v0, "remove":Landroid/view/MenuItem;
    if-eqz v0, :cond_d

    .line 329
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 331
    :cond_d
    return-void
.end method

.method private ensureHeaderView(Landroid/app/Activity;)V
    .registers 3
    .param p1, "a"    # Landroid/app/Activity;

    .prologue
    .line 297
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mTotalView:Landroid/widget/TextView;

    if-nez v0, :cond_f

    .line 298
    const v0, 0x7f0a0051

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mTotalView:Landroid/widget/TextView;

    .line 300
    :cond_f
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mCountView:Landroid/widget/TextView;

    if-nez v0, :cond_1e

    .line 301
    const v0, 0x7f0a0052

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mCountView:Landroid/widget/TextView;

    .line 303
    :cond_1e
    return-void
.end method

.method public static getInstance(ILjava/lang/String;)Landroid/app/Fragment;
    .registers 6
    .param p0, "listType"    # I
    .param p1, "keyword"    # Ljava/lang/String;

    .prologue
    .line 110
    new-instance v1, Lcom/samsung/musicplus/player/NowPlayingListFragment;

    invoke-direct {v1}, Lcom/samsung/musicplus/player/NowPlayingListFragment;-><init>()V

    .line 111
    .local v1, "fg":Landroid/app/Fragment;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 112
    .local v0, "data":Landroid/os/Bundle;
    const-string v2, "list"

    const/4 v3, -0x1

    if-eq p0, v3, :cond_1b

    .end local p0    # "listType":I
    :goto_f
    invoke-virtual {v0, v2, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 114
    const-string v2, "key"

    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v1, v0}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 116
    return-object v1

    .line 112
    .restart local p0    # "listType":I
    :cond_1b
    const p0, 0x20001

    goto :goto_f
.end method

.method private setCurrentPosition()V
    .registers 4

    .prologue
    .line 405
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getListView()Landroid/widget/ListView;

    move-result-object v1

    .line 406
    .local v1, "lv":Landroid/widget/ListView;
    if-eqz v1, :cond_14

    .line 407
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListPosition()I

    move-result v0

    .line 408
    .local v0, "current":I
    if-ltz v0, :cond_14

    .line 409
    new-instance v2, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;

    invoke-direct {v2, p0, v1, v0}, Lcom/samsung/musicplus/player/NowPlayingListFragment$4;-><init>(Lcom/samsung/musicplus/player/NowPlayingListFragment;Landroid/widget/ListView;I)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    .line 420
    .end local v0    # "current":I
    :cond_14
    return-void
.end method

.method private updateListWhenQueryComplete()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 275
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->isDetached()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 276
    const-string v0, "MusicUiList"

    const-string v1, "Already detached so ignore it"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    :cond_e
    :goto_e
    return-void

    .line 280
    :cond_f
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 281
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->setListShown(Z)V

    .line 286
    :goto_18
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v0}, Landroid/widget/CursorAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_2a

    .line 287
    iget v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mNoItemTextId:I

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->setEmptyView(I)V

    goto :goto_e

    .line 283
    :cond_26
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->setListShownNoAnimation(Z)V

    goto :goto_18

    .line 289
    :cond_2a
    iget-boolean v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mMoveToCurrentSong:Z

    if-eqz v0, :cond_e

    .line 290
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mMoveToCurrentSong:Z

    .line 291
    invoke-direct {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->setCurrentPosition()V

    goto :goto_e
.end method

.method private updateTotalCount()V
    .registers 12

    .prologue
    const/4 v8, 0x1

    const/4 v10, 0x0

    .line 368
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 369
    .local v0, "a":Landroid/app/Activity;
    if-nez v0, :cond_9

    .line 399
    :cond_8
    :goto_8
    return-void

    .line 375
    :cond_9
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->ensureHeaderView(Landroid/app/Activity;)V

    .line 376
    iget-object v5, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mTotalView:Landroid/widget/TextView;

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mCountView:Landroid/widget/TextView;

    if-eqz v5, :cond_8

    .line 383
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListItemCount()I

    move-result v4

    .line 384
    .local v4, "songCount":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 388
    .local v3, "sb":Ljava/lang/StringBuilder;
    if-eqz v4, :cond_4c

    .line 389
    const-string v5, "%d"

    new-array v6, v8, [Ljava/lang/Object;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListPosition()I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v10

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 390
    .local v1, "front":Ljava/lang/String;
    const-string v5, "%d"

    new-array v6, v8, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v10

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 391
    .local v2, "rear":Ljava/lang/String;
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    const-string v5, " / "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 396
    .end local v1    # "front":Ljava/lang/String;
    .end local v2    # "rear":Ljava/lang/String;
    :cond_4c
    iget-object v5, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mTotalView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0f0008

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v10

    invoke-virtual {v6, v7, v4, v8}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 398
    iget-object v5, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mCountView:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8
.end method


# virtual methods
.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 8

    .prologue
    .line 203
    new-instance v0, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f040023

    const v3, 0x7f050005

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/widget/list/NowPlayingListAdapter;-><init>(Landroid/content/Context;IILandroid/database/Cursor;IZ)V

    return-object v0
.end method

.method public drop(II)V
    .registers 6
    .param p1, "from"    # I
    .param p2, "to"    # I

    .prologue
    .line 134
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getListView()Landroid/widget/ListView;

    move-result-object v1

    .line 136
    .local v1, "lv":Landroid/widget/ListView;
    instance-of v2, v1, Lcom/samsung/musicplus/widget/list/ReorderListView;

    if-eqz v2, :cond_29

    .line 137
    const/4 v2, -0x1

    if-le p1, v2, :cond_2a

    if-eq p1, p2, :cond_2a

    .line 140
    iget-object v2, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v2}, Landroid/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/player/NowPlayingCursor;

    .line 141
    .local v0, "c":Lcom/samsung/musicplus/player/NowPlayingCursor;
    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/player/NowPlayingCursor;->moveItem(II)V

    .line 142
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->notifyDataSetChanged()V

    .line 143
    invoke-virtual {v1}, Landroid/widget/ListView;->invalidateViews()V

    .line 147
    check-cast v1, Lcom/samsung/musicplus/widget/list/ReorderListView;

    .end local v1    # "lv":Landroid/widget/ListView;
    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/list/ReorderListView;->removeDragView()V

    .line 152
    .end local v0    # "c":Lcom/samsung/musicplus/player/NowPlayingCursor;
    :cond_29
    :goto_29
    return-void

    .line 149
    .restart local v1    # "lv":Landroid/widget/ListView;
    :cond_2a
    check-cast v1, Lcom/samsung/musicplus/widget/list/ReorderListView;

    .end local v1    # "lv":Landroid/widget/ListView;
    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/list/ReorderListView;->removeDragView()V

    goto :goto_29
.end method

.method protected initLoader()V
    .registers 4

    .prologue
    .line 209
    invoke-static {}, Lcom/samsung/musicplus/player/NowPlayingCursor;->getNowPlayingArgs()Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 210
    new-instance v0, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-direct {v0, v1, v2, p0}, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;-><init>(Landroid/content/ContentResolver;Lcom/samsung/musicplus/service/IPlayerService;Lcom/samsung/musicplus/player/NowPlayingCursorLoader$OnQueryCompleteListener;)V

    iput-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    .line 215
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 121
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 130
    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .registers 4
    .param p1, "menu"    # Landroid/view/ContextMenu;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .prologue
    .line 307
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 308
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 7
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 156
    const v0, 0x7f040010

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onDestroy()V
    .registers 3

    .prologue
    .line 194
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    if-eqz v0, :cond_f

    .line 195
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    invoke-virtual {v0}, Lcom/samsung/musicplus/player/NowPlayingCursorLoader;->release()V

    .line 196
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 198
    :cond_f
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onDestroy()V

    .line 199
    return-void
.end method

.method public onDestroyView()V
    .registers 3

    .prologue
    .line 188
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mListUpdater:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 189
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onDestroyView()V

    .line 190
    return-void
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 7
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 219
    const/4 v0, 0x1

    invoke-static {p3, v0}, Lcom/samsung/musicplus/util/ServiceUtils;->setQueuePosition(IZ)V

    .line 220
    return-void
.end method

.method public onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
    .registers 4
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
    .line 227
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    invoke-direct {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->updateTotalCount()V

    .line 228
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->setColumnIndicesAndSetIndex(Landroid/database/Cursor;)V

    .line 229
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v0, p2}, Landroid/widget/CursorAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 231
    invoke-direct {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->updateListWhenQueryComplete()V

    .line 234
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text1Col:Ljava/lang/String;

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mText1Idx:I

    .line 235
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 59
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onNowPlayingQueryComplete(Lcom/samsung/musicplus/player/NowPlayingCursor;)V
    .registers 6
    .param p1, "c"    # Lcom/samsung/musicplus/player/NowPlayingCursor;

    .prologue
    .line 247
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_a

    .line 250
    invoke-virtual {p1}, Lcom/samsung/musicplus/player/NowPlayingCursor;->close()V

    .line 261
    :goto_9
    return-void

    .line 253
    :cond_a
    invoke-direct {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->updateTotalCount()V

    .line 254
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->setColumnIndicesAndSetIndex(Landroid/database/Cursor;)V

    .line 255
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v0, p1}, Landroid/widget/CursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 260
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mListUpdater:Landroid/os/Handler;

    const/4 v1, 0x0

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_9
.end method

.method public onStart()V
    .registers 4

    .prologue
    .line 169
    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    if-eqz v1, :cond_1c

    .line 170
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 171
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 172
    const-string v1, "com.samsung.musicplus.action.META_EDITED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mQueueReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 175
    .end local v0    # "f":Landroid/content/IntentFilter;
    :cond_1c
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onStart()V

    .line 176
    return-void
.end method

.method public onStop()V
    .registers 3

    .prologue
    .line 180
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mLoader:Lcom/samsung/musicplus/player/NowPlayingCursorLoader;

    if-eqz v0, :cond_d

    .line 181
    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mQueueReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 183
    :cond_d
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onStop()V

    .line 184
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 6
    .param p1, "view"    # Landroid/view/View;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 161
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 163
    const v0, 0x7f0a0067

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b0003

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 165
    return-void
.end method

.method protected prepareContextMenu(Landroid/view/Menu;JI)V
    .registers 5
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "itemId"    # J
    .param p4, "position"    # I

    .prologue
    .line 315
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->disableDeleteOption(Landroid/view/Menu;)V

    .line 317
    return-void
.end method

.method public updateNowPlayingTitle(Landroid/content/Intent;)V
    .registers 6
    .param p1, "i"    # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x0

    .line 341
    const-string v0, "com.android.music.playstatechanged"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Lcom/samsung/musicplus/player/NowPlayingListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isTalkBackEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 347
    :cond_17
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mListUpdateHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 348
    iget-object v0, p0, Lcom/samsung/musicplus/player/NowPlayingListFragment;->mListUpdateHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x64

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 350
    :cond_23
    return-void
.end method
