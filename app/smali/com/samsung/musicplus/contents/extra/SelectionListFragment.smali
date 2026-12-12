.class public Lcom/samsung/musicplus/contents/extra/SelectionListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;
.source "SelectionListFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/util/UiUtils$Defs;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;
    }
.end annotation


# static fields
.field private static final MENU_CANCEL:I = 0x7f0a0111

.field private static final MENU_DONE:I = 0x7f0a0112

.field private static final PLAYLIST_ID:Ljava/lang/String; = "playlist_id"


# instance fields
.field private mAdditionalKeyWord:Ljava/lang/String;

.field private mCheckBox:Landroid/widget/CheckBox;

.field private mDoneItem:Landroid/view/MenuItem;

.field protected final mHeaderButtonClickListener:Landroid/view/View$OnClickListener;

.field private mHeaderMode:I

.field private mIsDoneEnabled:Z

.field private mKeyWord:Ljava/lang/String;

.field private mListMode:I

.field private mListType:I

.field private mPlaylistId:J

.field private mSelectedListId:[J


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 66
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;-><init>()V

    .line 90
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mIsDoneEnabled:Z

    .line 92
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mCheckBox:Landroid/widget/CheckBox;

    .line 359
    new-instance v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$3;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderButtonClickListener:Landroid/view/View$OnClickListener;

    .line 587
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->invalidateActionBarTitle()V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)Landroid/widget/CheckBox;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mCheckBox:Landroid/widget/CheckBox;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText2Idx:I

    return v0
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText3Idx:I

    return v0
.end method

.method static synthetic access$1200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText3Idx:I

    return v0
.end method

.method static synthetic access$1300(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mDurationIdx:I

    return v0
.end method

.method static synthetic access$1400(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mDurationIdx:I

    return v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    return v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)[J
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText2Idx:I

    return v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText3Idx:I

    return v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mDurationIdx:I

    return v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->isEnableSelect()Z

    move-result v0

    return v0
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    .prologue
    .line 66
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText2Idx:I

    return v0
.end method

.method private getAlignedSelectedItemIds()[J
    .registers 10

    .prologue
    const/4 v7, 0x0

    .line 465
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v4

    .line 466
    .local v4, "lv":Landroid/widget/AbsListView;
    if-nez v4, :cond_a

    .line 467
    new-array v3, v7, [J

    .line 486
    :cond_9
    :goto_9
    return-object v3

    .line 469
    :cond_a
    invoke-virtual {v4}, Landroid/widget/AbsListView;->getCheckedItemPositions()Landroid/util/SparseBooleanArray;

    move-result-object v6

    .line 470
    .local v6, "sp":Landroid/util/SparseBooleanArray;
    if-nez v6, :cond_13

    .line 471
    new-array v3, v7, [J

    goto :goto_9

    .line 473
    :cond_13
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 474
    .local v2, "idStates":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Long;>;"
    invoke-virtual {v6}, Landroid/util/SparseBooleanArray;->size()I

    move-result v5

    .line 475
    .local v5, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1d
    if-ge v1, v5, :cond_37

    .line 476
    invoke-virtual {v6, v1}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v7

    if-eqz v7, :cond_34

    .line 477
    invoke-virtual {v6, v1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/AdapterView;->getItemIdAtPosition(I)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 475
    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 480
    :cond_37
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 481
    .local v0, "count":I
    new-array v3, v0, [J

    .line 483
    .local v3, "ids":[J
    const/4 v1, 0x0

    :goto_3e
    if-ge v1, v0, :cond_9

    .line 484
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    aput-wide v7, v3, v1

    .line 483
    add-int/lit8 v1, v1, 0x1

    goto :goto_3e
.end method

.method public static getNewInstance(IIIJ)Landroid/app/Fragment;
    .registers 7
    .param p0, "list"    # I
    .param p1, "listMode"    # I
    .param p2, "headerMode"    # I
    .param p3, "playlistId"    # J

    .prologue
    .line 115
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 116
    .local v0, "data":Landroid/os/Bundle;
    const-string v1, "playlist_id"

    invoke-virtual {v0, v1, p3, p4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 117
    invoke-static {v0, p0, p1, p2}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setFragmentData(Landroid/os/Bundle;III)Landroid/app/Fragment;

    move-result-object v1

    return-object v1
.end method

.method public static getNewInstance(IIILjava/lang/String;J)Landroid/app/Fragment;
    .registers 8
    .param p0, "list"    # I
    .param p1, "listMode"    # I
    .param p2, "headerMode"    # I
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "playlistId"    # J

    .prologue
    .line 97
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 98
    .local v0, "data":Landroid/os/Bundle;
    const-string v1, "key"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v1, "playlist_id"

    invoke-virtual {v0, v1, p4, p5}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 100
    invoke-static {v0, p0, p1, p2}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setFragmentData(Landroid/os/Bundle;III)Landroid/app/Fragment;

    move-result-object v1

    return-object v1
.end method

.method public static getNewInstance(IIILjava/lang/String;[JLjava/lang/String;)Landroid/app/Fragment;
    .registers 8
    .param p0, "list"    # I
    .param p1, "listMode"    # I
    .param p2, "headerMode"    # I
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "selectedListId"    # [J
    .param p5, "additonalKey"    # Ljava/lang/String;

    .prologue
    .line 106
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 107
    .local v0, "data":Landroid/os/Bundle;
    const-string v1, "key"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    const-string v1, "selected_id"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V

    .line 109
    const-string v1, "addtional_keyword"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    invoke-static {v0, p0, p1, p2}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setFragmentData(Landroid/os/Bundle;III)Landroid/app/Fragment;

    move-result-object v1

    return-object v1
.end method

.method private handleMenuOk()V
    .registers 14

    .prologue
    .line 520
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->getAlignedSelectedItemIds()[J

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    .line 521
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    .line 522
    .local v1, "a":Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    .line 523
    .local v11, "context":Landroid/content/Context;
    iget v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    sparse-switch v0, :sswitch_data_c0

    .line 560
    :goto_13
    return-void

    .line 525
    :sswitch_14
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;

    iget-object v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    iget-wide v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mPlaylistId:J

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;-><init>(Landroid/app/Activity;[JJZ)V

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Void;

    invoke-virtual {v0, v5}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_13

    .line 528
    :sswitch_25
    new-instance v12, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-class v5, Lcom/samsung/musicplus/contents/extra/MusicSelectListActivity;

    invoke-direct {v12, v0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 529
    .local v12, "i":Landroid/content/Intent;
    const-string v0, "list_type"

    const v5, 0x10004

    invoke-virtual {v12, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 530
    const-string v0, "list_mode"

    const/4 v5, 0x2

    invoke-virtual {v12, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 532
    const-string v0, "header_mode"

    const/4 v5, 0x2

    invoke-virtual {v12, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 533
    const-string v0, "selected_id"

    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    invoke-virtual {v12, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    .line 534
    invoke-virtual {p0, v12}, Landroid/app/Fragment;->startActivity(Landroid/content/Intent;)V

    .line 535
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    goto :goto_13

    .line 538
    .end local v12    # "i":Landroid/content/Intent;
    :sswitch_52
    new-instance v0, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;

    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    iget v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getListSongCount(I)I

    move-result v6

    iget v7, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    const/4 v9, 0x1

    invoke-direct {v0, v5, v6, v7, v9}, Lcom/samsung/musicplus/dialog/DeleteDialogFragment;-><init>([JIIZ)V

    invoke-virtual {p0}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v5

    const-string v6, "deleteDialog"

    invoke-virtual {v0, v5, v6}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_13

    .line 542
    :sswitch_6c
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mKeyWord:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 543
    .local v2, "albumId":J
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getCheckedItemIds()[J

    move-result-object v4

    .line 544
    .local v4, "checkedItem":[J
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;

    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    const/4 v6, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;-><init>(Landroid/app/Activity;J[J[JZ)V

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Void;

    invoke-virtual {v0, v5}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_13

    .line 549
    .end local v2    # "albumId":J
    .end local v4    # "checkedItem":[J
    :sswitch_8d
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    invoke-static {v0, v5}, Lcom/samsung/musicplus/util/UiUtils;->checkFavorites(Landroid/content/Context;[J)[J

    move-result-object v8

    .line 551
    .local v8, "favoriteSelectionIds":[J
    new-instance v5, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v6

    iget-object v7, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    const/4 v9, 0x0

    const/4 v10, 0x1

    invoke-direct/range {v5 .. v10}, Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;-><init>(Landroid/app/Activity;[J[JZZ)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {v5, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_13

    .line 555
    .end local v8    # "favoriteSelectionIds":[J
    :sswitch_ac
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$AddToNowPlayingTask;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    const/4 v7, 0x1

    invoke-direct {v0, v5, v6, v7}, Lcom/samsung/musicplus/util/FileOperationTask$AddToNowPlayingTask;-><init>(Landroid/app/Activity;[JZ)V

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Void;

    invoke-virtual {v0, v5}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_13

    .line 523
    :sswitch_data_c0
    .sparse-switch
        0x1 -> :sswitch_25
        0x3 -> :sswitch_14
        0x4 -> :sswitch_52
        0x5 -> :sswitch_6c
        0x14 -> :sswitch_8d
        0x15 -> :sswitch_ac
    .end sparse-switch
.end method

.method private invalidateActionBarTitle()V
    .registers 10

    .prologue
    const/4 v6, 0x0

    .line 221
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 222
    .local v0, "a":Landroid/app/Activity;
    if-nez v0, :cond_8

    .line 253
    :cond_7
    :goto_7
    return-void

    .line 226
    :cond_8
    iget v7, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_12

    iget v7, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    const/4 v8, 0x6

    if-ne v7, v8, :cond_19

    .line 228
    :cond_12
    const v6, 0x7f0e000a

    invoke-virtual {v0, v6}, Landroid/app/Activity;->setTitle(I)V

    goto :goto_7

    .line 232
    :cond_19
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->isEnableSelect()Z

    move-result v7

    if-eqz v7, :cond_4f

    .line 233
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v3

    .line 234
    .local v3, "lv":Landroid/widget/AbsListView;
    if-eqz v3, :cond_7

    .line 235
    invoke-virtual {v3}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result v5

    .line 236
    .local v5, "selectedCount":I
    invoke-virtual {v3}, Landroid/widget/AdapterView;->getCount()I

    move-result v2

    .line 238
    .local v2, "count":I
    const/4 v4, 0x0

    .line 239
    .local v4, "selectedAll":Z
    if-lez v2, :cond_33

    if-ne v2, v5, :cond_33

    .line 240
    const/4 v4, 0x1

    .line 242
    :cond_33
    const v7, 0x7f0a0075

    invoke-virtual {v0, v7}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 243
    .local v1, "checkBox":Landroid/widget/CheckBox;
    invoke-virtual {v1, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 244
    invoke-direct {p0, v5}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setSelectedText(I)V

    .line 246
    iget-object v7, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mDoneItem:Landroid/view/MenuItem;

    if-eqz v7, :cond_7

    .line 247
    iget-object v7, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mDoneItem:Landroid/view/MenuItem;

    if-lez v5, :cond_4b

    const/4 v6, 0x1

    :cond_4b
    invoke-interface {v7, v6}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    goto :goto_7

    .line 251
    .end local v1    # "checkBox":Landroid/widget/CheckBox;
    .end local v2    # "count":I
    .end local v3    # "lv":Landroid/widget/AbsListView;
    .end local v4    # "selectedAll":Z
    .end local v5    # "selectedCount":I
    :cond_4f
    invoke-direct {p0, v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setSelectedText(I)V

    goto :goto_7
.end method

.method private isEnableSelect()Z
    .registers 4

    .prologue
    .line 568
    const/4 v0, 0x0

    .line 569
    .local v0, "result":Z
    iget v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_f

    .line 570
    iget v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 571
    const/4 v0, 0x1

    .line 578
    :cond_f
    :goto_f
    return v0

    .line 573
    :cond_10
    iget v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 574
    const/4 v0, 0x1

    goto :goto_f
.end method

.method private makeAddNowPlayinglistItem(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 9
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 267
    new-instance v3, Landroid/database/MatrixCursor;

    sget-object v4, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_PROJECTION:[Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 268
    .local v3, "playListCursor":Landroid/database/MatrixCursor;
    sget-object v4, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_PROJECTION:[Ljava/lang/String;

    array-length v2, v4

    .line 269
    .local v2, "length":I
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 275
    .local v1, "context":Landroid/content/Context;
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListItemCount()I

    move-result v4

    if-eqz v4, :cond_38

    .line 276
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 277
    .local v0, "addtoPlaylist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v4, -0x11

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 278
    const v4, 0x7f0e00e6

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 279
    const-string v4, "@"

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 280
    invoke-virtual {v3, v0}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    .line 283
    .end local v0    # "addtoPlaylist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :cond_38
    new-instance v4, Landroid/database/MergeCursor;

    const/4 v5, 0x2

    new-array v5, v5, [Landroid/database/Cursor;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    const/4 v6, 0x1

    aput-object p1, v5, v6

    invoke-direct {v4, v5}, Landroid/database/MergeCursor;-><init>([Landroid/database/Cursor;)V

    return-object v4
.end method

.method private static setFragmentData(Landroid/os/Bundle;III)Landroid/app/Fragment;
    .registers 6
    .param p0, "data"    # Landroid/os/Bundle;
    .param p1, "list"    # I
    .param p2, "listMode"    # I
    .param p3, "headerMode"    # I

    .prologue
    .line 121
    const-string v1, "list"

    invoke-virtual {p0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 122
    const-string v1, "mode"

    invoke-virtual {p0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 123
    const-string v1, "header"

    invoke-virtual {p0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 125
    new-instance v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-direct {v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;-><init>()V

    .line 126
    .local v0, "fg":Landroid/app/Fragment;
    invoke-virtual {v0, p0}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 127
    return-object v0
.end method

.method private setListSelectable(Z)V
    .registers 4
    .param p1, "isEnableSelect"    # Z

    .prologue
    .line 212
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 213
    .local v0, "lv":Landroid/widget/AbsListView;
    if-eqz p1, :cond_b

    .line 214
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    .line 218
    :goto_a
    return-void

    .line 216
    :cond_b
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    goto :goto_a
.end method

.method private setSelectedText(I)V
    .registers 10
    .param p1, "count"    # I

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 256
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 257
    .local v0, "a":Landroid/app/Activity;
    const v3, 0x7f0e00d6

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 259
    .local v2, "selectedCount":Ljava/lang/String;
    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/ActionBar;->getCustomView()Landroid/view/View;

    move-result-object v3

    const v4, 0x7f0a0076

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 260
    .local v1, "actionBarTitle":Landroid/widget/TextView;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0e00b3

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (%d)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    return-void
.end method


# virtual methods
.method protected addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 4
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 203
    iget v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    .line 204
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->makeAddNowPlayinglistItem(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v0

    .line 206
    :goto_d
    return-object v0

    :cond_e
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_d
.end method

.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 7

    .prologue
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 164
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 165
    .local v2, "a":Landroid/app/Activity;
    iget v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 166
    new-instance v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;

    const v3, 0x7f040015

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 168
    :goto_17
    return-object v0

    :cond_18
    new-instance v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;

    const v3, 0x7f04001d

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$SelectionListAdapter;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    goto :goto_17
.end method

.method protected initializeList()V
    .registers 2

    .prologue
    .line 173
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_9
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setViewType(I)V

    .line 174
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->initializeList()V

    .line 175
    return-void

    .line 173
    :cond_10
    const/4 v0, 0x0

    goto :goto_9
.end method

.method protected isEnableListShuffle(I)Z
    .registers 3
    .param p1, "list"    # I

    .prologue
    .line 584
    const/4 v0, 0x0

    return v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 138
    invoke-virtual {p0}, Landroid/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 139
    .local v0, "data":Landroid/os/Bundle;
    const-string v1, "list"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    .line 140
    const-string v1, "mode"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    .line 141
    const-string v1, "key"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mKeyWord:Ljava/lang/String;

    .line 142
    const-string v1, "header"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderMode:I

    .line 143
    const-string v1, "playlist_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mPlaylistId:J

    .line 144
    const-string v1, "selected_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    .line 145
    const-string v1, "addtional_keyword"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mAdditionalKeyWord:Ljava/lang/String;

    .line 146
    if-eqz p1, :cond_46

    .line 147
    const-string v1, "isDoneEnabled"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mIsDoneEnabled:Z

    .line 149
    :cond_46
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 150
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->isEnableSelect()Z

    move-result v1

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setListSelectable(Z)V

    .line 151
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->invalidateActionBarTitle()V

    .line 152
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 132
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonModeListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 133
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setHasOptionsMenu(Z)V

    .line 134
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
    .line 181
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mAdditionalKeyWord:Ljava/lang/String;

    if-eqz v0, :cond_23

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v2, v1, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " AND "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mAdditionalKeyWord:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    .line 184
    :cond_23
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreateLoader(ILandroid/os/Bundle;)Landroid/content/Loader;

    move-result-object v0

    return-object v0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .registers 5
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "inflater"    # Landroid/view/MenuInflater;

    .prologue
    .line 491
    iget v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2d

    .line 492
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f120000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 493
    const v0, 0x7f0a0112

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mDoneItem:Landroid/view/MenuItem;

    .line 494
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mDoneItem:Landroid/view/MenuItem;

    iget-boolean v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mIsDoneEnabled:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 496
    const v0, 0x7f0a0111

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 500
    :cond_2d
    return-void
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 20
    .param p1, "lv"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 428
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->isEnableSelect()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 429
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->invalidateActionBarTitle()V

    .line 457
    :cond_9
    :goto_9
    return-void

    .line 431
    :cond_a
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    .line 432
    move/from16 v0, p3

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getKeyWord(I)Ljava/lang/String;

    move-result-object v4

    .line 433
    .local v4, "key":Ljava/lang/String;
    iget v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_25

    iget v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    const/16 v3, 0x14

    if-eq v2, v3, :cond_25

    iget v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    const/16 v3, 0x15

    if-ne v2, v3, :cond_57

    .line 436
    :cond_25
    iget v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    invoke-static {v2}, Lcom/samsung/musicplus/util/ListUtils;->getSubTrackList(I)I

    move-result v1

    .line 437
    .local v1, "subList":I
    iget v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    iget v3, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderMode:I

    iget-wide v5, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mPlaylistId:J

    invoke-static/range {v1 .. v6}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->getNewInstance(IIILjava/lang/String;J)Landroid/app/Fragment;

    move-result-object v11

    .line 439
    .local v11, "fg":Landroid/app/Fragment;
    invoke-virtual {p0}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v12

    .line 440
    .local v12, "ft":Landroid/app/FragmentTransaction;
    const v2, 0x1020011

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v2, v11, v3}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 441
    const/16 v2, 0x1001

    invoke-virtual {v12, v2}, Landroid/app/FragmentTransaction;->setTransition(I)Landroid/app/FragmentTransaction;

    .line 442
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Landroid/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 443
    invoke-virtual {v12}, Landroid/app/FragmentTransaction;->commit()I

    goto :goto_9

    .line 444
    .end local v1    # "subList":I
    .end local v11    # "fg":Landroid/app/Fragment;
    .end local v12    # "ft":Landroid/app/FragmentTransaction;
    :cond_57
    iget v2, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListMode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_9

    .line 445
    const-wide/16 v2, -0x11

    cmp-long v2, p4, v2

    if-nez v2, :cond_75

    .line 446
    new-instance v2, Lcom/samsung/musicplus/util/FileOperationTask$AddToNowPlayingTask;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    const/4 v6, 0x1

    invoke-direct {v2, v3, v5, v6}, Lcom/samsung/musicplus/util/FileOperationTask$AddToNowPlayingTask;-><init>(Landroid/app/Activity;[JZ)V

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Void;

    invoke-virtual {v2, v3}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_9

    .line 448
    :cond_75
    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v13

    .line 449
    .local v13, "value":Ljava/lang/Long;
    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v5, 0x0

    cmp-long v2, v2, v5

    if-lez v2, :cond_9

    .line 450
    new-instance v5, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v6

    iget-object v7, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mSelectedListId:[J

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    const/4 v10, 0x1

    invoke-direct/range {v5 .. v10}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;-><init>(Landroid/app/Activity;[JJZ)V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v5, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 452
    move/from16 v0, p3

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->launchTrackActivity(I)V

    goto/16 :goto_9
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
    .line 189
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    .line 192
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$1;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 199
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 66
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 504
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_16

    .line 516
    :goto_7
    const/4 v0, 0x0

    return v0

    .line 506
    :pswitch_9
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->handleMenuOk()V

    goto :goto_7

    .line 509
    :pswitch_d
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto :goto_7

    .line 504
    nop

    :pswitch_data_16
    .packed-switch 0x7f0a0111
        :pswitch_d
        :pswitch_9
    .end packed-switch
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 156
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mDoneItem:Landroid/view/MenuItem;

    if-eqz v0, :cond_f

    .line 157
    const-string v0, "isDoneEnabled"

    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mDoneItem:Landroid/view/MenuItem;

    invoke-interface {v1}, Landroid/view/MenuItem;->isEnabled()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 159
    :cond_f
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 160
    return-void
.end method

.method public resetSelectedId()V
    .registers 2

    .prologue
    .line 421
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsPause:Z

    if-nez v0, :cond_8

    .line 422
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->setSelectAll(Z)V

    .line 424
    :cond_8
    return-void
.end method

.method protected setHeaderView()V
    .registers 14

    .prologue
    const/4 v12, 0x0

    const v11, 0x3f19999a    # 0.6f

    .line 293
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 295
    .local v0, "a":Landroid/app/Activity;
    iget v8, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderMode:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_7e

    .line 297
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v8

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v8

    const v9, 0x7f040018

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 299
    .local v3, "actionModeView":Landroid/view/View;
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    .line 302
    .local v1, "ab":Landroid/app/ActionBar;
    if-eqz v1, :cond_35

    .line 303
    const/16 v8, 0x10

    invoke-virtual {v1, v8}, Landroid/app/ActionBar;->setDisplayOptions(I)V

    .line 304
    invoke-virtual {v1, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;)V

    .line 306
    :cond_35
    const v8, 0x7f0a0073

    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 307
    .local v7, "selectAllLayout":Landroid/view/View;
    const v8, 0x7f0a0074

    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 308
    .local v6, "selectAll":Landroid/view/View;
    const v8, 0x7f0a0075

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/CheckBox;

    iput-object v8, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mCheckBox:Landroid/widget/CheckBox;

    .line 309
    invoke-virtual {v7, v12}, Landroid/view/View;->setVisibility(I)V

    .line 310
    iget v8, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mListType:I

    invoke-static {v8}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v8

    if-eqz v8, :cond_75

    .line 311
    invoke-virtual {v7, v12}, Landroid/view/View;->setEnabled(Z)V

    .line 312
    iget-object v8, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v8, v11}, Landroid/view/View;->setAlpha(F)V

    .line 313
    const v8, 0x7f0a0076

    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 314
    .local v2, "actionBarTitle":Landroid/widget/TextView;
    invoke-virtual {v2, v11}, Landroid/view/View;->setAlpha(F)V

    .line 331
    .end local v2    # "actionBarTitle":Landroid/widget/TextView;
    :goto_6d
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v8

    invoke-static {v8, v6}, Lcom/samsung/musicplus/util/UiUtils;->setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V

    .line 357
    .end local v1    # "ab":Landroid/app/ActionBar;
    .end local v3    # "actionModeView":Landroid/view/View;
    .end local v6    # "selectAll":Landroid/view/View;
    .end local v7    # "selectAllLayout":Landroid/view/View;
    :cond_74
    :goto_74
    return-void

    .line 316
    .restart local v1    # "ab":Landroid/app/ActionBar;
    .restart local v3    # "actionModeView":Landroid/view/View;
    .restart local v6    # "selectAll":Landroid/view/View;
    .restart local v7    # "selectAllLayout":Landroid/view/View;
    :cond_75
    new-instance v8, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;

    invoke-direct {v8, p0}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment$2;-><init>(Lcom/samsung/musicplus/contents/extra/SelectionListFragment;)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_6d

    .line 348
    .end local v1    # "ab":Landroid/app/ActionBar;
    .end local v3    # "actionModeView":Landroid/view/View;
    .end local v6    # "selectAll":Landroid/view/View;
    .end local v7    # "selectAllLayout":Landroid/view/View;
    :cond_7e
    iget v8, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderMode:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_74

    .line 349
    const v8, 0x7f0a005b

    invoke-virtual {v0, v8}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 350
    .local v5, "headerView":Landroid/view/View;
    instance-of v8, v5, Landroid/view/ViewStub;

    if-eqz v8, :cond_93

    .line 351
    check-cast v5, Landroid/view/ViewStub;

    .end local v5    # "headerView":Landroid/view/View;
    invoke-virtual {v5}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 353
    :cond_93
    const v8, 0x7f0a0064

    invoke-virtual {v0, v8}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 354
    .local v4, "create":Landroid/view/View;
    iget-object v8, p0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->mHeaderButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lcom/samsung/musicplus/util/UiUtils;->setReferenceListBackgroundWithHover(Landroid/content/Context;Landroid/view/View;)V

    goto :goto_74
.end method

.method public setSelectAll(Z)V
    .registers 5
    .param p1, "isSeletAll"    # Z

    .prologue
    .line 410
    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    if-lez v2, :cond_15

    .line 411
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v1

    .line 412
    .local v1, "list":Landroid/widget/AbsListView;
    if-eqz v1, :cond_15

    .line 413
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_b
    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    if-ge v0, v2, :cond_15

    .line 414
    invoke-virtual {v1, v0, p1}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    .line 413
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 418
    .end local v0    # "i":I
    .end local v1    # "list":Landroid/widget/AbsListView;
    :cond_15
    return-void
.end method
