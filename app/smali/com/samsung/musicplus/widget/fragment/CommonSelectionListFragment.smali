.class public Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonListFragment;
.source "CommonSelectionListFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;
.implements Lcom/samsung/musicplus/widget/tab/OnTabListener;


# instance fields
.field private mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

.field private mAddToFavorites:Landroid/view/MenuItem;

.field private mAddToPlayList:Landroid/view/MenuItem;

.field private mDelete:Landroid/view/MenuItem;

.field private mDetails:Landroid/view/MenuItem;

.field private mDone:Landroid/view/MenuItem;

.field private mFavoriteSelectionIds:[J

.field private mHasSelectableItem:Z

.field private mInternalLoadFinished:Z

.field private mIsActionMode:Z

.field private mIsDeleteMode:Z

.field private mIsRestoreMode:Z

.field private mListCount:I

.field private mRemoveFromFavorites:Landroid/view/MenuItem;

.field private mSelectedPositions:[I

.field private mSetAs:Landroid/view/MenuItem;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 58
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;-><init>()V

    .line 63
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsRestoreMode:Z

    .line 65
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    .line 67
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    .line 69
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mInternalLoadFinished:Z

    .line 71
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mHasSelectableItem:Z

    return-void
.end method

.method private addToFavorites([J)V
    .registers 8
    .param p1, "selectedItemIds"    # [J

    .prologue
    const/4 v5, 0x0

    .line 586
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mFavoriteSelectionIds:[J

    const/4 v4, 0x1

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;-><init>(Landroid/app/Activity;[J[JZZ)V

    new-array v1, v5, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 588
    return-void
.end method

.method private addtoPlaylist([J[I)V
    .registers 7
    .param p1, "selectedItemIds"    # [J
    .param p2, "selectedPositions"    # [I

    .prologue
    const/4 v3, 0x2

    .line 545
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/samsung/musicplus/contents/extra/MusicSelectListActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 546
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "list_type"

    const v2, 0x10004

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 547
    const-string v1, "list_mode"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 548
    const-string v1, "header_mode"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 550
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 551
    const-string v1, "selected_id"

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-direct {p0, v2, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getSongList(I[I)[J

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    .line 555
    :goto_31
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActivity(Landroid/content/Intent;)V

    .line 556
    return-void

    .line 553
    :cond_35
    const-string v1, "selected_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    goto :goto_31
.end method

.method private deleteItem([J[I)V
    .registers 7
    .param p1, "selectedItemIds"    # [J
    .param p2, "selectedPositions"    # [I

    .prologue
    .line 559
    array-length v0, p1

    .line 561
    .local v0, "selectedItemCounts":I
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v1

    if-eqz v1, :cond_17

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v1

    if-nez v1, :cond_17

    .line 562
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-direct {p0, v1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getSongList(I[I)[J

    move-result-object p1

    .line 564
    :cond_17
    new-instance v1, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    const/4 v3, 0x0

    invoke-direct {v1, p1, v0, v2, v3}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;-><init>([JIIZ)V

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    const-string v3, "deleteDialog"

    invoke-virtual {v1, v2, v3}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 566
    return-void
.end method

.method private getSongList(I[I)[J
    .registers 14
    .param p1, "list"    # I
    .param p2, "positions"    # [I

    .prologue
    const/4 v0, 0x0

    .line 178
    if-nez p2, :cond_6

    .line 179
    new-array v0, v0, [J

    .line 226
    :cond_5
    :goto_5
    return-object v0

    .line 182
    :cond_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 183
    .local v8, "keywords":Ljava/lang/StringBuilder;
    array-length v9, p2

    .line 184
    .local v9, "length":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_d
    if-ge v7, v9, :cond_2e

    .line 185
    const-string v0, "\'"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    aget v0, p2, v7

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getKeyWord(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    const-string v0, "\'"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    add-int/lit8 v0, v9, -0x1

    if-ge v7, v0, :cond_2b

    .line 189
    const-string v0, ","

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    :cond_2b
    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    .line 193
    :cond_2e
    const/4 v10, 0x0

    .line 194
    .local v10, "selectionGroup":Ljava/lang/String;
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v0

    packed-switch v0, :pswitch_data_a2

    .line 215
    :goto_36
    :pswitch_36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " IN ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "is_music"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 217
    .local v3, "selction":Ljava/lang/String;
    const/4 v6, 0x0

    .line 219
    .local v6, "c":Landroid/database/Cursor;
    :try_start_64
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "_id"

    aput-object v5, v2, v4

    const/4 v4, 0x0

    const-string v5, "track"

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 223
    invoke-static {v6}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J
    :try_end_84
    .catchall {:try_start_64 .. :try_end_84} :catchall_9b

    move-result-object v0

    .line 225
    if-eqz v6, :cond_5

    .line 226
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto/16 :goto_5

    .line 196
    .end local v3    # "selction":Ljava/lang/String;
    .end local v6    # "c":Landroid/database/Cursor;
    :pswitch_8c
    const-string v10, "album_id"

    .line 198
    goto :goto_36

    .line 200
    :pswitch_8f
    const-string v10, "artist_id"

    .line 202
    goto :goto_36

    .line 204
    :pswitch_92
    const-string v10, "genre_name"

    .line 205
    goto :goto_36

    .line 207
    :pswitch_95
    const-string v10, "bucket_id"

    .line 208
    goto :goto_36

    .line 210
    :pswitch_98
    const-string v10, "composer"

    goto :goto_36

    .line 225
    .restart local v3    # "selction":Ljava/lang/String;
    .restart local v6    # "c":Landroid/database/Cursor;
    :catchall_9b
    move-exception v0

    if-eqz v6, :cond_a1

    .line 226
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_a1
    throw v0

    .line 194
    :pswitch_data_a2
    .packed-switch 0x10002
        :pswitch_8c
        :pswitch_8f
        :pswitch_36
        :pswitch_36
        :pswitch_92
        :pswitch_95
        :pswitch_98
    .end packed-switch
.end method

.method private hasSelectableItem()Z
    .registers 9

    .prologue
    const/4 v3, 0x0

    .line 237
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v2

    .line 238
    .local v2, "lv":Landroid/widget/AbsListView;
    if-nez v2, :cond_f

    .line 239
    const-string v4, "MusicUiList"

    const-string v5, "Called getSelectableItemCount() but listView is null yet."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    :cond_e
    :goto_e
    return v3

    .line 243
    :cond_f
    invoke-virtual {v2}, Landroid/widget/AbsListView;->getCount()I

    move-result v0

    .line 244
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    if-ge v1, v0, :cond_e

    .line 245
    invoke-virtual {v2, v1}, Landroid/widget/AbsListView;->getItemIdAtPosition(I)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_22

    .line 246
    const/4 v3, 0x1

    goto :goto_e

    .line 244
    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_14
.end method

.method private launchSetAs(J)V
    .registers 7
    .param p1, "selectedItemId"    # J

    .prologue
    .line 570
    sget-boolean v2, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    if-eqz v2, :cond_1e

    .line 571
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 576
    .local v0, "i":Landroid/content/Intent;
    :goto_f
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-static {v2, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1

    .line 580
    .local v1, "uri":Landroid/net/Uri;
    const-string v2, "extra_uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 581
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActivity(Landroid/content/Intent;)V

    .line 582
    return-void

    .line 573
    .end local v0    # "i":Landroid/content/Intent;
    .end local v1    # "uri":Landroid/net/Uri;
    :cond_1e
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.sec.android.music.intent.action.LAUNCH_SET_AS"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .restart local v0    # "i":Landroid/content/Intent;
    goto :goto_f
.end method

.method private setActionMode(Z)V
    .registers 4
    .param p1, "isActionMode"    # Z

    .prologue
    .line 159
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    .line 160
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    instance-of v1, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    if-eqz v1, :cond_f

    .line 161
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    check-cast v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    invoke-virtual {v1, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->setActionMode(Z)V

    .line 163
    :cond_f
    if-nez p1, :cond_14

    .line 164
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    .line 167
    :cond_14
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 168
    .local v0, "a":Landroid/app/Activity;
    instance-of v1, v0, Lcom/samsung/musicplus/base/list/IActionMode;

    if-eqz v1, :cond_21

    .line 169
    check-cast v0, Lcom/samsung/musicplus/base/list/IActionMode;

    .end local v0    # "a":Landroid/app/Activity;
    invoke-interface {v0, p1}, Lcom/samsung/musicplus/base/list/IActionMode;->setActionModeEnabled(Z)V

    .line 171
    :cond_21
    return-void
.end method

.method private startActionMode(Landroid/widget/AbsListView;[I)V
    .registers 9
    .param p1, "lv"    # Landroid/widget/AbsListView;
    .param p2, "positions"    # [I

    .prologue
    const/4 v5, 0x1

    .line 326
    if-nez p1, :cond_4

    .line 351
    :goto_3
    return-void

    .line 330
    :cond_4
    invoke-direct {p0, v5}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->setActionMode(Z)V

    .line 332
    iput-boolean v5, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mInternalLoadFinished:Z

    .line 335
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->initLoader()V

    .line 339
    new-instance v2, Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getView()Landroid/view/View;

    move-result-object v4

    invoke-direct {v2, v3, v4, p1, p0}, Lcom/samsung/musicplus/widget/ActionModeCallback;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/AbsListView;Lcom/samsung/musicplus/widget/ActionModeCallback$OnActionModeListener;)V

    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    .line 340
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    .line 341
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    .line 342
    invoke-virtual {p1}, Landroid/widget/AbsListView;->clearChoices()V

    .line 343
    if-eqz p2, :cond_39

    .line 344
    array-length v1, p2

    .line 345
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2f
    if-ge v0, v1, :cond_39

    .line 346
    aget v2, p2, v0

    invoke-virtual {p1, v2, v5}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 345
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 349
    .end local v0    # "i":I
    .end local v1    # "length":I
    :cond_39
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->invalidateActionMode()V

    .line 350
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->unregisterForContextMenu(Landroid/view/View;)V

    goto :goto_3
.end method


# virtual methods
.method public finishActionMode()V
    .registers 2

    .prologue
    .line 366
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    if-eqz v0, :cond_9

    .line 367
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->finish()V

    .line 369
    :cond_9
    return-void
.end method

.method protected getAudioIds([J[I)[J
    .registers 3
    .param p1, "selectedItemIds"    # [J
    .param p2, "positions"    # [I

    .prologue
    .line 388
    return-object p1
.end method

.method protected hasSelectedItem(Landroid/widget/AbsListView;)Z
    .registers 3
    .param p1, "lv"    # Landroid/widget/AbsListView;

    .prologue
    .line 372
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result v0

    if-lez v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method protected invalidateActionMode()V
    .registers 2

    .prologue
    .line 357
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    if-eqz v0, :cond_9

    .line 358
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/ActionModeCallback;->invalidateActionMode()V

    .line 360
    :cond_9
    return-void
.end method

.method public isActionMode()Z
    .registers 2

    .prologue
    .line 174
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    return v0
.end method

.method protected isDeleteMode()Z
    .registers 2

    .prologue
    .line 314
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    return v0
.end method

.method protected isEnableListShuffle(I)Z
    .registers 3
    .param p1, "list"    # I

    .prologue
    .line 286
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->isEnableListShuffle(I)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    if-eqz v0, :cond_a

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method protected isSelectedOneItem(Landroid/widget/AbsListView;)Z
    .registers 4
    .param p1, "lv"    # Landroid/widget/AbsListView;

    .prologue
    const/4 v0, 0x1

    .line 376
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result v1

    if-ne v1, v0, :cond_8

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method protected launchDetails(J)V
    .registers 8
    .param p1, "selectedItemId"    # J

    .prologue
    .line 597
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-static {v3}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v1

    .line 598
    .local v1, "listType":I
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    const-class v4, Lcom/samsung/musicplus/mediainfo/MediaInfoActivity;

    invoke-direct {v0, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 599
    .local v0, "i":Landroid/content/Intent;
    sget-object v3, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-static {v3, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v2

    .line 603
    .local v2, "uri":Landroid/net/Uri;
    if-eqz v2, :cond_22

    .line 604
    const-string v3, "uri"

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 606
    :cond_22
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActivity(Landroid/content/Intent;)V

    .line 607
    return-void
.end method

.method public onActionItemClicked(Landroid/view/MenuItem;[J[I)V
    .registers 6
    .param p1, "item"    # Landroid/view/MenuItem;
    .param p2, "selectedItemIds"    # [J
    .param p3, "selectedPositions"    # [I

    .prologue
    const/4 v1, 0x0

    .line 507
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_28

    .line 531
    :goto_8
    :pswitch_8
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->finishActionMode()V

    .line 532
    return-void

    .line 509
    :pswitch_c
    invoke-direct {p0, p2, p3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->addtoPlaylist([J[I)V

    goto :goto_8

    .line 513
    :pswitch_10
    invoke-direct {p0, p2, p3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->deleteItem([J[I)V

    goto :goto_8

    .line 516
    :pswitch_14
    aget-wide v0, p2, v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->launchSetAs(J)V

    goto :goto_8

    .line 519
    :pswitch_1a
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->addToFavorites([J)V

    goto :goto_8

    .line 522
    :pswitch_1e
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->removeFavorites([J)V

    goto :goto_8

    .line 525
    :pswitch_22
    aget-wide v0, p2, v1

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->launchDetails(J)V

    goto :goto_8

    .line 507
    :pswitch_data_28
    .packed-switch 0x7f0a0112
        :pswitch_10
        :pswitch_8
        :pswitch_8
        :pswitch_c
        :pswitch_8
        :pswitch_8
        :pswitch_10
        :pswitch_8
        :pswitch_14
        :pswitch_1a
        :pswitch_1e
        :pswitch_22
    .end packed-switch
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 81
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 82
    if-eqz p1, :cond_2d

    .line 83
    const-string v0, "restore_mode"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsRestoreMode:Z

    .line 84
    const-string v0, "action_mode"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    .line 85
    const-string v0, "delete_mode"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    .line 86
    const-string v0, "count"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mListCount:I

    .line 87
    const-string v0, "positions"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mSelectedPositions:[I

    .line 90
    :cond_2d
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->unregisterForContextMenu(Landroid/view/View;)V

    .line 91
    return-void
.end method

.method public onDestroyActionMode()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 480
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->setActionMode(Z)V

    .line 481
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    .line 483
    iput-boolean v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mInternalLoadFinished:Z

    .line 486
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->initLoader()V

    .line 487
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->toggleHeaderAndShuffle(Z)V

    .line 489
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 490
    .local v0, "lv":Landroid/widget/AbsListView;
    if-nez v0, :cond_17

    .line 503
    :goto_16
    return-void

    .line 495
    :cond_17
    invoke-virtual {v0}, Landroid/widget/AbsListView;->clearChoices()V

    .line 496
    new-instance v1, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment$2;

    invoke-direct {v1, p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment$2;-><init>(Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;Landroid/widget/AbsListView;)V

    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->post(Ljava/lang/Runnable;)Z

    .line 502
    invoke-virtual {v0}, Landroid/widget/AbsListView;->invalidateViews()V

    goto :goto_16
.end method

.method public onInflateOptionsMenu(Landroid/view/Menu;)V
    .registers 5
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 408
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 409
    .local v0, "inflater":Landroid/view/MenuInflater;
    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    if-eqz v1, :cond_26

    .line 410
    const/high16 v1, 0x7f120000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 411
    const v1, 0x7f0a0111

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 412
    const v1, 0x7f0a0112

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mDone:Landroid/view/MenuItem;

    .line 423
    :goto_25
    return-void

    .line 415
    :cond_26
    const v1, 0x7f120002

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 416
    const v1, 0x7f0a0115

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mAddToPlayList:Landroid/view/MenuItem;

    .line 417
    const v1, 0x7f0a0118

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mDelete:Landroid/view/MenuItem;

    .line 418
    const v1, 0x7f0a011a

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mSetAs:Landroid/view/MenuItem;

    .line 419
    const v1, 0x7f0a011b

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mAddToFavorites:Landroid/view/MenuItem;

    .line 420
    const v1, 0x7f0a011c

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mRemoveFromFavorites:Landroid/view/MenuItem;

    .line 421
    const v1, 0x7f0a011d

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mDetails:Landroid/view/MenuItem;

    goto :goto_25
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 8
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 254
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    if-eqz v0, :cond_e

    .line 255
    const-wide/16 v0, 0x0

    cmp-long v0, p4, v0

    if-ltz v0, :cond_d

    .line 256
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->invalidateActionMode()V

    .line 264
    :cond_d
    :goto_d
    return-void

    .line 260
    :cond_e
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    if-eqz v0, :cond_18

    const-wide/16 v0, -0x64

    cmp-long v0, p4, v0

    if-eqz v0, :cond_d

    .line 263
    :cond_18
    invoke-super/range {p0 .. p5}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V

    goto :goto_d
.end method

.method public onListItemLongClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)Z
    .registers 11
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 268
    const-string v2, "MusicUiList"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " onListItemLongClick "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " position : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    iget-boolean v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    if-nez v2, :cond_40

    const-wide/16 v2, 0x0

    cmp-long v2, p4, v2

    if-ltz v2, :cond_40

    .line 276
    new-array v2, v0, [I

    aput p3, v2, v1

    invoke-direct {p0, p1, v2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActionMode(Landroid/widget/AbsListView;[I)V

    .line 281
    :goto_3f
    return v0

    :cond_40
    move v0, v1

    goto :goto_3f
.end method

.method public onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
    .registers 7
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
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    const/4 v3, 0x0

    .line 125
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    .line 126
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->hasSelectableItem()Z

    move-result v1

    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mHasSelectableItem:Z

    .line 128
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 129
    .local v0, "lv":Landroid/widget/AbsListView;
    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsRestoreMode:Z

    if-eqz v1, :cond_2b

    .line 130
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsRestoreMode:Z

    .line 137
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mListCount:I

    if-lez v1, :cond_23

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mListCount:I

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getCount()I

    move-result v2

    if-eq v1, v2, :cond_23

    .line 138
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    .line 156
    :goto_22
    return-void

    .line 141
    :cond_23
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mSelectedPositions:[I

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActionMode(Landroid/widget/AbsListView;[I)V

    .line 155
    :cond_28
    :goto_28
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mInternalLoadFinished:Z

    goto :goto_22

    .line 142
    :cond_2b
    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mInternalLoadFinished:Z

    if-nez v1, :cond_28

    .line 147
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment$1;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment$1;-><init>(Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_28
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 58
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 117
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f0a0121

    if-ne v0, v1, :cond_11

    .line 118
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActionMode(Landroid/widget/AbsListView;[I)V

    .line 120
    :cond_11
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method public onPrepareActionMode(Landroid/view/Menu;)V
    .registers 11
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 427
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v3

    .line 428
    .local v3, "lv":Landroid/widget/AbsListView;
    if-nez v3, :cond_10

    .line 429
    const-string v5, "MusicUiList"

    const-string v6, "Called onPrepareActionMode() but listView is null yet."

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    :goto_f
    return-void

    .line 433
    :cond_10
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    if-nez v7, :cond_1c

    .line 434
    const-string v5, "MusicUiList"

    const-string v6, "Called onPrepareActionMode() but mActionModeCallBack is null."

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f

    .line 438
    :cond_1c
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->hasSelectedItem(Landroid/widget/AbsListView;)Z

    move-result v0

    .line 439
    .local v0, "hasSelectedItem":Z
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->isSelectedOneItem(Landroid/widget/AbsListView;)Z

    move-result v2

    .line 441
    .local v2, "isSelectedOne":Z
    iget-boolean v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    if-eqz v7, :cond_2e

    .line 442
    iget-object v5, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mDone:Landroid/view/MenuItem;

    invoke-interface {v5, v0}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    goto :goto_f

    .line 445
    :cond_2e
    iget v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-static {v7}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v7

    if-nez v7, :cond_3e

    iget v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-static {v7}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v7

    if-nez v7, :cond_43

    .line 446
    :cond_3e
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mAddToPlayList:Landroid/view/MenuItem;

    invoke-interface {v7, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 448
    :cond_43
    iget v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    const v8, 0x20004

    if-eq v7, v8, :cond_4f

    .line 449
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mDelete:Landroid/view/MenuItem;

    invoke-interface {v7, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 454
    :cond_4f
    iget v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mList:I

    invoke-static {v7}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v7

    if-eqz v7, :cond_aa

    .line 455
    invoke-virtual {v3}, Landroid/widget/AbsListView;->getCheckedItemIds()[J

    move-result-object v7

    iget-object v8, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {v8}, Lcom/samsung/musicplus/widget/ActionModeCallback;->getSelectedPositions()[I

    move-result-object v8

    invoke-virtual {p0, v7, v8}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAudioIds([J[I)[J

    move-result-object v4

    .line 458
    .local v4, "selectedIds":[J
    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isKnoxModeOn()Z

    move-result v7

    if-eqz v7, :cond_9e

    .line 459
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mSetAs:Landroid/view/MenuItem;

    invoke-interface {v7, v6}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 463
    :goto_70
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mDetails:Landroid/view/MenuItem;

    invoke-interface {v7, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 464
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mAddToPlayList:Landroid/view/MenuItem;

    invoke-interface {v7, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 467
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Lcom/samsung/musicplus/util/UiUtils;->checkFavorites(Landroid/content/Context;[J)[J

    move-result-object v7

    iput-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mFavoriteSelectionIds:[J

    .line 469
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mFavoriteSelectionIds:[J

    if-nez v7, :cond_a4

    move v1, v5

    .line 470
    .local v1, "isAllFavorites":Z
    :goto_89
    iget-object v8, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mAddToFavorites:Landroid/view/MenuItem;

    if-eqz v0, :cond_a6

    if-nez v1, :cond_a6

    move v7, v5

    :goto_90
    invoke-interface {v8, v7}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 471
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mRemoveFromFavorites:Landroid/view/MenuItem;

    if-eqz v0, :cond_a8

    if-eqz v1, :cond_a8

    :goto_99
    invoke-interface {v7, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto/16 :goto_f

    .line 461
    .end local v1    # "isAllFavorites":Z
    :cond_9e
    iget-object v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mSetAs:Landroid/view/MenuItem;

    invoke-interface {v7, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_70

    :cond_a4
    move v1, v6

    .line 469
    goto :goto_89

    .restart local v1    # "isAllFavorites":Z
    :cond_a6
    move v7, v6

    .line 470
    goto :goto_90

    :cond_a8
    move v5, v6

    .line 471
    goto :goto_99

    .line 473
    .end local v1    # "isAllFavorites":Z
    .end local v4    # "selectedIds":[J
    :cond_aa
    const v5, 0x7f0a0119

    invoke-interface {p1, v5, v6}, Landroid/view/Menu;->setGroupVisible(IZ)V

    goto/16 :goto_f
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 111
    const v0, 0x7f0a0121

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mHasSelectableItem:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 112
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    .line 113
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 97
    const-string v0, "restore_mode"

    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 98
    const-string v0, "action_mode"

    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsActionMode:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 99
    const-string v0, "delete_mode"

    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 101
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    if-eqz v0, :cond_2f

    .line 102
    const-string v0, "count"

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/ActionModeCallback;->getListCount()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 103
    const-string v0, "positions"

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mActionModeCallBack:Lcom/samsung/musicplus/widget/ActionModeCallback;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/ActionModeCallback;->getSelectedPositions()[I

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 106
    :cond_2f
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 107
    return-void
.end method

.method public onTabSelected()V
    .registers 1

    .prologue
    .line 537
    return-void
.end method

.method public onTabUnselected()V
    .registers 1

    .prologue
    .line 541
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->finishActionMode()V

    .line 542
    return-void
.end method

.method protected removeFavorites([J)V
    .registers 8
    .param p1, "selectedItemIds"    # [J

    .prologue
    const/4 v5, 0x0

    .line 592
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mFavoriteSelectionIds:[J

    const/4 v4, 0x1

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;-><init>(Landroid/app/Activity;[J[JZZ)V

    new-array v1, v5, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 594
    return-void
.end method

.method public startActionMode()V
    .registers 3

    .prologue
    .line 321
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->mIsDeleteMode:Z

    .line 322
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->startActionMode(Landroid/widget/AbsListView;[I)V

    .line 323
    return-void
.end method

.method protected toggleHeaderAndShuffle(Z)V
    .registers 5
    .param p1, "visible"    # Z

    .prologue
    .line 296
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_7

    .line 303
    :cond_6
    :goto_6
    return-void

    .line 299
    :cond_7
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a0062

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 300
    .local v0, "view":Landroid/view/View;
    if-eqz v0, :cond_6

    .line 301
    if-eqz p1, :cond_1b

    const/4 v1, 0x0

    :goto_17
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    :cond_1b
    const/16 v1, 0x8

    goto :goto_17
.end method

.method protected updateNumberView()V
    .registers 1

    .prologue
    .line 309
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->updateNumberView()V

    .line 311
    return-void
.end method
