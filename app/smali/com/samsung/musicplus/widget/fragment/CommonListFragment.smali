.class public Lcom/samsung/musicplus/widget/fragment/CommonListFragment;
.super Lcom/samsung/musicplus/widget/fragment/ListFragment;
.source "CommonListFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;
.implements Landroid/app/LoaderManager$LoaderCallbacks;
.implements Lcom/samsung/musicplus/util/UiUtils$Defs;
.implements Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/samsung/musicplus/widget/fragment/ListFragment;",
        "Lcom/samsung/musicplus/settings/PlayerSettingPreference;",
        "Landroid/app/LoaderManager$LoaderCallbacks",
        "<",
        "Landroid/database/Cursor;",
        ">;",
        "Lcom/samsung/musicplus/util/UiUtils$Defs;",
        "Lcom/samsung/musicplus/contents/menu/CommonListMenuHandler;"
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEBUG_LOADER:Z = false

.field public static final EXTRA_ADDITIONAL_KEYWORD:Ljava/lang/String; = "addtional_keyword"

.field public static final EXTRA_HEADER_MODE:Ljava/lang/String; = "header_mode"

.field public static final EXTRA_KEY_WORD:Ljava/lang/String; = "keyword"

.field public static final EXTRA_LIST:Ljava/lang/String; = "list"

.field public static final EXTRA_LIST_MODE:Ljava/lang/String; = "list_mode"

.field public static final EXTRA_LIST_POSITION:Ljava/lang/String; = "list_position"

.field public static final EXTRA_LIST_TYPE:Ljava/lang/String; = "list_type"

.field public static final EXTRA_NOW_PLAYING:Ljava/lang/String; = "is_nowplaying"

.field public static final EXTRA_PLAYLIST_ID:Ljava/lang/String; = "playlist_id"

.field public static final EXTRA_SELECTED_ID:Ljava/lang/String; = "selected_id"

.field public static final EXTRA_TRACK_TITLE:Ljava/lang/String; = "track_title"

.field public static final KEY:Ljava/lang/String; = "key"

.field public static final LIST:Ljava/lang/String; = "list"

.field public static final LISTSELECTEDKEYWORD:Ljava/lang/String; = "listselectedkeyword"

.field public static final SPLITSUBFRAGMENT:Ljava/lang/String; = "splitsubfragment"

.field public static final TABCONTENT_SPLIT_SUB_TAG:Ljava/lang/String; = "tabcontent_split_sub"

.field protected static final TAG:Ljava/lang/String; = "MusicUiList"


# instance fields
.field protected mAdapter:Landroid/widget/CursorAdapter;

.field private mAdapterLayout:I

.field protected mAlbumArtLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

.field protected mAlbumIdIdx:I

.field protected mAudioIdIdx:I

.field protected mBitDepthIdx:I

.field protected mCountOfData:I

.field protected mDurationIdx:I

.field protected mIndexIdx:I

.field private mInfo:Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

.field protected mIsPause:Z

.field protected mIsStop:Z

.field protected mKey:Ljava/lang/String;

.field protected mKeyWordIdx:I

.field protected mList:I

.field private mListPosition:I

.field protected mNoItemTextId:I

.field protected mNumberTextId:I

.field private mNumberView:Landroid/widget/TextView;

.field private mPlayByForce:Z

.field protected mPreferences:Landroid/content/SharedPreferences;

.field protected mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

.field protected mSamplingRateIdx:I

.field protected mSelectedPosionKeyword:Ljava/lang/String;

.field protected mSplitSubFragment:Landroid/app/Fragment;

.field protected mText1Idx:I

.field protected mText2Idx:I

.field protected mText3Idx:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;-><init>()V

    .line 137
    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSelectedPosionKeyword:Ljava/lang/String;

    .line 139
    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    .line 171
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsPause:Z

    .line 173
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsStop:Z

    .line 177
    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapterLayout:I

    .line 792
    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPlayByForce:Z

    return-void
.end method

.method private doShuffle()V
    .registers 5

    .prologue
    .line 757
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getViewCount()I

    move-result v1

    if-gtz v1, :cond_14

    .line 758
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNoItemTextId:I

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    .line 763
    :goto_13
    return-void

    .line 760
    :cond_14
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v1}, Landroid/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J

    move-result-object v0

    .line 761
    .local v0, "list":[J
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    invoke-static {v1, v2, v3, v0}, Lcom/samsung/musicplus/util/ServiceUtils;->doShuffle(Landroid/content/Context;ILjava/lang/String;[J)V

    goto :goto_13
.end method

.method private playSongs(I)V
    .registers 11
    .param p1, "position"    # I

    .prologue
    .line 808
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getAudioId(I)J

    move-result-wide v0

    .line 809
    .local v0, "audioId":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-gez v4, :cond_2d

    .line 810
    const-string v4, "MusicUiList"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onItemClick position"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \'s audio id : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    :cond_2c
    :goto_2c
    return-void

    .line 814
    :cond_2d
    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPlayByForce:Z

    if-nez v4, :cond_43

    iget v4, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v4, v0, v1}, Lcom/samsung/musicplus/util/ServiceUtils;->isSameSong(IJ)Z

    move-result v4

    if-eqz v4, :cond_43

    .line 815
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v4

    if-nez v4, :cond_2c

    .line 818
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->play()V

    goto :goto_2c

    .line 821
    :cond_43
    iget-object v4, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v4}, Landroid/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v2

    .line 822
    .local v2, "c":Landroid/database/Cursor;
    invoke-static {v2, v0, v1, p1}, Lcom/samsung/musicplus/util/ListUtils;->getListIdForCursor(Landroid/database/Cursor;JI)Lcom/samsung/musicplus/util/ListUtils$SongList;

    move-result-object v3

    .line 823
    .local v3, "song":Lcom/samsung/musicplus/util/ListUtils$SongList;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget v5, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    iget-object v6, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    iget-object v7, v3, Lcom/samsung/musicplus/util/ListUtils$SongList;->list:[J

    iget v8, v3, Lcom/samsung/musicplus/util/ListUtils$SongList;->position:I

    invoke-static {v4, v5, v6, v7, v8}, Lcom/samsung/musicplus/util/ServiceUtils;->openList(Landroid/content/Context;ILjava/lang/String;[JI)Z

    goto :goto_2c
.end method

.method private setListToTop()V
    .registers 3

    .prologue
    .line 531
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mListPosition:I

    if-lez v1, :cond_10

    .line 532
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 533
    .local v0, "lv":Landroid/widget/AbsListView;
    new-instance v1, Lcom/samsung/musicplus/widget/fragment/CommonListFragment$1;

    invoke-direct {v1, p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment$1;-><init>(Lcom/samsung/musicplus/widget/fragment/CommonListFragment;Landroid/widget/AbsListView;)V

    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->post(Ljava/lang/Runnable;)Z

    .line 541
    .end local v0    # "lv":Landroid/widget/AbsListView;
    :cond_10
    return-void
.end method

.method private setNumberView(Landroid/widget/TextView;)V
    .registers 2
    .param p1, "v"    # Landroid/widget/TextView;

    .prologue
    .line 416
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNumberView:Landroid/widget/TextView;

    .line 417
    return-void
.end method

.method private showToast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "text"    # Ljava/lang/String;

    .prologue
    .line 880
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 881
    return-void
.end method


# virtual methods
.method protected addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 7
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 263
    if-nez p1, :cond_3

    .line 289
    .end local p1    # "c":Landroid/database/Cursor;
    :cond_2
    :goto_2
    return-object p1

    .line 267
    .restart local p1    # "c":Landroid/database/Cursor;
    :cond_3
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    .line 268
    .local v0, "count":I
    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    .line 269
    if-eqz v0, :cond_2

    .line 278
    new-instance v2, Lcom/samsung/musicplus/widget/database/MusicCursor;

    invoke-direct {v2, p1}, Lcom/samsung/musicplus/widget/database/MusicCursor;-><init>(Landroid/database/Cursor;)V

    .line 279
    .local v2, "music":Lcom/samsung/musicplus/widget/database/MusicCursor;
    const/4 v1, 0x0

    .line 281
    .local v1, "hasHeaderView":Z
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->isEnableListShuffle(I)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 282
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/widget/database/MusicCursor;->setShuffleView(Z)V

    .line 283
    const/4 v1, 0x1

    .line 284
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    instance-of v3, v3, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    if-eqz v3, :cond_2c

    .line 285
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    check-cast v3, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setShufflePosition(I)V

    :cond_2c
    move-object p1, v2

    .line 289
    goto :goto_2
.end method

.method public clearListSelectedPosition()V
    .registers 2

    .prologue
    .line 745
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSelectedPosionKeyword:Ljava/lang/String;

    .line 746
    return-void
.end method

.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 6

    .prologue
    .line 513
    new-instance v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapterLayout:I

    if-nez v0, :cond_13

    const v0, 0x7f04001d

    :goto_d
    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    return-object v1

    :cond_13
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapterLayout:I

    goto :goto_d
.end method

.method protected createMusicMenuHandler()Lcom/samsung/musicplus/common/menu/MusicMenuHandler;
    .registers 1

    .prologue
    .line 908
    return-object p0
.end method

.method protected createMusicMenus()Lcom/samsung/musicplus/common/menu/AbstractMusicMenus;
    .registers 2

    .prologue
    .line 188
    new-instance v0, Lcom/samsung/musicplus/contents/menu/CommonListMenus;

    invoke-direct {v0}, Lcom/samsung/musicplus/contents/menu/CommonListMenus;-><init>()V

    return-object v0
.end method

.method protected dispatchReCreateLoader()V
    .registers 4

    .prologue
    .line 887
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getLoaderManager()Landroid/app/LoaderManager;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {v0, v1}, Landroid/app/LoaderManager;->destroyLoader(I)V

    .line 888
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getLoaderManager()Landroid/app/LoaderManager;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/app/LoaderManager$LoaderCallbacks;)Landroid/content/Loader;

    .line 889
    return-void
.end method

.method public getAudioId(I)J
    .registers 7
    .param p1, "position"    # I

    .prologue
    .line 829
    const-wide/16 v0, -0x1

    .line 830
    .local v0, "audioId":J
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    invoke-interface {v3, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/database/Cursor;

    .line 831
    .local v2, "c":Landroid/database/Cursor;
    if-eqz v2, :cond_19

    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAudioIdIdx:I

    const/4 v4, -0x1

    if-le v3, v4, :cond_19

    .line 832
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAudioIdIdx:I

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 834
    :cond_19
    return-wide v0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .prologue
    .line 893
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method public getContextSelectedId(Landroid/view/ContextMenu$ContextMenuInfo;)J
    .registers 5
    .param p1, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .prologue
    .line 676
    move-object v0, p1

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 677
    .local v0, "mi":Landroid/widget/AdapterView$AdapterContextMenuInfo;
    iget-wide v1, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->id:J

    return-wide v1
.end method

.method public getFragment()Landroid/app/Fragment;
    .registers 1

    .prologue
    .line 918
    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .prologue
    .line 913
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    return-object v0
.end method

.method public getKeyWord(I)Ljava/lang/String;
    .registers 7
    .param p1, "position"    # I

    .prologue
    .line 853
    const-string v2, ""

    .line 854
    .local v2, "keyWord":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    invoke-interface {v3, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 855
    .local v0, "c":Landroid/database/Cursor;
    if-eqz v0, :cond_21

    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKeyWordIdx:I

    const/4 v4, -0x1

    if-le v3, v4, :cond_21

    .line 856
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKeyWordIdx:I

    invoke-interface {v0}, Landroid/database/Cursor;->getColumnCount()I

    move-result v4

    if-ge v3, v4, :cond_21

    .line 858
    :try_start_1b
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKeyWordIdx:I

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_20
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1b .. :try_end_20} :catch_22

    move-result-object v2

    .line 864
    :cond_21
    :goto_21
    return-object v2

    .line 859
    :catch_22
    move-exception v1

    .line 860
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v1}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    goto :goto_21
.end method

.method public getList()I
    .registers 2

    .prologue
    .line 898
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    return v0
.end method

.method public getListItemCount()I
    .registers 3

    .prologue
    .line 776
    const/4 v0, 0x0

    .line 777
    .local v0, "count":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v1

    .line 778
    .local v1, "lv":Landroid/widget/AbsListView;
    if-eqz v1, :cond_b

    .line 779
    invoke-virtual {v1}, Landroid/widget/AbsListView;->getCount()I

    move-result v0

    .line 781
    :cond_b
    return v0
.end method

.method protected getListSongCount(I)I
    .registers 4
    .param p1, "listType"    # I

    .prologue
    .line 785
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getListItemCount()I

    move-result v0

    .line 786
    .local v0, "count":I
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->isEnableListShuffle(I)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 787
    add-int/lit8 v0, v0, -0x1

    .line 789
    :cond_c
    return v0
.end method

.method protected getNumberOfItmes()I
    .registers 2

    .prologue
    .line 771
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getListItemCount()I

    move-result v0

    return v0
.end method

.method protected getPreferences()Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 662
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_11

    .line 663
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "music_player_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPreferences:Landroid/content/SharedPreferences;

    .line 666
    :cond_11
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPreferences:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method public getQueryArgs()Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    .registers 2

    .prologue
    .line 903
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    return-object v0
.end method

.method public getSongList(II)[J
    .registers 14
    .param p1, "listType"    # I
    .param p2, "position"    # I

    .prologue
    .line 682
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getKeyWord(I)Ljava/lang/String;

    move-result-object v9

    .line 683
    .local v9, "keyWord":Ljava/lang/String;
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->getSubTrackList(I)I

    move-result v0

    invoke-static {v0, v9}, Lcom/samsung/musicplus/util/ListUtils;->getMusicListInfo(ILjava/lang/String;)Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    move-result-object v10

    .line 684
    .local v10, "li":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    iget-object v6, v10, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 685
    .local v6, "args":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    iget-object v3, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v4, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    iget-object v5, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 689
    .local v7, "c":Landroid/database/Cursor;
    invoke-static {v7}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J

    move-result-object v8

    .line 690
    .local v8, "id":[J
    if-eqz v7, :cond_39

    .line 691
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 693
    :cond_39
    return-object v8
.end method

.method public getTitleString(I)Ljava/lang/String;
    .registers 7
    .param p1, "position"    # I

    .prologue
    .line 838
    const-string v2, ""

    .line 839
    .local v2, "title":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    invoke-interface {v3, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 840
    .local v0, "c":Landroid/database/Cursor;
    if-eqz v0, :cond_21

    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText1Idx:I

    const/4 v4, -0x1

    if-le v3, v4, :cond_21

    .line 841
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText1Idx:I

    invoke-interface {v0}, Landroid/database/Cursor;->getColumnCount()I

    move-result v4

    if-ge v3, v4, :cond_21

    .line 843
    :try_start_1b
    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText1Idx:I

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_20
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1b .. :try_end_20} :catch_22

    move-result-object v2

    .line 849
    :cond_21
    :goto_21
    return-object v2

    .line 844
    :catch_22
    move-exception v1

    .line 845
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v1}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    goto :goto_21
.end method

.method public handlePrepareContextMenu(Landroid/view/Menu;JI)V
    .registers 5
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "itemId"    # J
    .param p4, "position"    # I

    .prologue
    .line 928
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->prepareContextMenu(Landroid/view/Menu;JI)V

    .line 929
    return-void
.end method

.method public handlePrepareOptionMenu(Landroid/view/Menu;)V
    .registers 2
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 923
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->prepareOptionMenu(Landroid/view/Menu;)V

    .line 924
    return-void
.end method

.method protected initLoader()V
    .registers 5

    .prologue
    .line 507
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getLoaderManager()Landroid/app/LoaderManager;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, p0}, Landroid/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroid/app/LoaderManager$LoaderCallbacks;)Landroid/content/Loader;

    move-result-object v0

    .line 508
    .local v0, "l":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    const-string v2, "MusicUiList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initLoader : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " loader : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " l.isReset() : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v0, :cond_3c

    const-string v1, " Loader is null"

    :goto_30
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    return-void

    .line 508
    :cond_3c
    invoke-virtual {v0}, Landroid/content/Loader;->isReset()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_30
.end method

.method protected initializeList()V
    .registers 4

    .prologue
    .line 471
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->createAdapter()Landroid/widget/CursorAdapter;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    .line 472
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 473
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setListShown(Z)V

    .line 475
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->getListContentType(I)I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_23

    .line 476
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 478
    .local v0, "context":Landroid/content/Context;
    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    .line 482
    .end local v0    # "context":Landroid/content/Context;
    :cond_23
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->updateListInfo()Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mInfo:Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    .line 485
    :try_start_29
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getLoaderManager()Landroid/app/LoaderManager;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {v1, v2}, Landroid/app/LoaderManager;->destroyLoader(I)V
    :try_end_32
    .catch Ljava/lang/IllegalStateException; {:try_start_29 .. :try_end_32} :catch_39

    .line 490
    :goto_32
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->initLoader()V

    .line 491
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setListToTop()V

    .line 496
    return-void

    .line 486
    :catch_39
    move-exception v1

    goto :goto_32
.end method

.method protected isEnableListShuffle(I)Z
    .registers 3
    .param p1, "list"    # I

    .prologue
    .line 299
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    return v0
.end method

.method protected isShowNumberView(I)Z
    .registers 6
    .param p1, "count"    # I

    .prologue
    const/4 v1, 0x0

    .line 438
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getView()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0a0062

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 439
    .local v0, "view":Landroid/view/View;
    if-eqz v0, :cond_15

    .line 440
    if-nez p1, :cond_16

    .line 441
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 447
    :cond_15
    :goto_15
    return v1

    .line 443
    :cond_16
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 444
    const/4 v1, 0x1

    goto :goto_15
.end method

.method protected launchTrackActivity(I)V
    .registers 8
    .param p1, "position"    # I

    .prologue
    .line 731
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getKeyWord(I)Ljava/lang/String;

    move-result-object v2

    .line 732
    .local v2, "keyWord":Ljava/lang/String;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getTitleString(I)Ljava/lang/String;

    move-result-object v3

    .line 734
    .local v3, "title":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 735
    .local v0, "a":Landroid/app/Activity;
    new-instance v1, Landroid/content/Intent;

    const-class v5, Lcom/samsung/musicplus/contents/TrackActivity;

    invoke-direct {v1, v0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 737
    .local v1, "i":Landroid/content/Intent;
    iget v5, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v5}, Lcom/samsung/musicplus/util/ListUtils;->getSubTrackList(I)I

    move-result v4

    .line 738
    .local v4, "trackList":I
    const-string v5, "list_type"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 739
    const-string v5, "keyword"

    invoke-virtual {v1, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 740
    const-string v5, "track_title"

    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 741
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 742
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 384
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setHeaderView()V

    .line 385
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->initializeList()V

    .line 387
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 388
    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .registers 2
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 339
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onAttach(Landroid/app/Activity;)V

    .line 340
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 350
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAlbumArtLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    .line 351
    if-eqz p1, :cond_1c

    .line 352
    const-string v1, "list"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    .line 353
    const-string v1, "key"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    .line 360
    :goto_18
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 361
    return-void

    .line 355
    :cond_1c
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 356
    .local v0, "data":Landroid/os/Bundle;
    const-string v1, "list"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    .line 357
    const-string v1, "key"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    goto :goto_18
.end method

.method public onCreateLoader(ILandroid/os/Bundle;)Landroid/content/Loader;
    .registers 10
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
    .line 193
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    if-nez v1, :cond_d

    .line 194
    const-string v1, "MusicUiList"

    const-string v2, "mQueryArgs is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    const/4 v0, 0x0

    .line 211
    :goto_c
    return-object v0

    .line 198
    :cond_d
    const-string v1, "MusicUiList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "onCreateLoader : selection - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v3, v3, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    new-instance v0, Landroid/content/CursorLoader;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v2, v2, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v3, v3, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->projection:[Ljava/lang/String;

    iget-object v4, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v4, v4, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v5, v5, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    iget-object v6, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v6, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/sori/shim/S;->MediaStore_fixProjection(Landroid/net/Uri;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct/range {v0 .. v6}, Landroid/content/CursorLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    .local v0, "cl":Landroid/content/CursorLoader;
    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, v1, v2}, Landroid/content/CursorLoader;->setUpdateThrottle(J)V

    .line 208
    const-string v1, "MusicUiList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCreateLoader : loader "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 368
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onDestroy()V
    .registers 1

    .prologue
    .line 603
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onDestroy()V

    .line 604
    return-void
.end method

.method public onDestroyView()V
    .registers 1

    .prologue
    .line 595
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onDestroyView()V

    .line 596
    return-void
.end method

.method public onDetach()V
    .registers 1

    .prologue
    .line 611
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onDetach()V

    .line 612
    return-void
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 10
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 698
    const-string v1, "MusicUiList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onListItemClick "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " position : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Fragment isPause : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsPause:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 700
    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsPause:Z

    if-eqz v1, :cond_3d

    .line 728
    :cond_3c
    :goto_3c
    return-void

    .line 704
    :cond_3d
    const-wide/16 v1, -0x64

    cmp-long v1, p4, v1

    if-nez v1, :cond_4e

    .line 705
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->doShuffle()V

    .line 706
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/musicplus/util/UiUtils;->launchPlayerActivity(Landroid/app/Activity;)V

    goto :goto_3c

    .line 710
    :cond_4e
    const-wide/16 v1, -0xf

    cmp-long v1, p4, v1

    if-eqz v1, :cond_3c

    .line 714
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->clearListSelectedPosition()V

    .line 716
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->getListType(I)I

    move-result v1

    sparse-switch v1, :sswitch_data_78

    goto :goto_3c

    .line 722
    :sswitch_61
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 723
    .local v0, "context":Landroid/content/Context;
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->launchTrackActivity(I)V

    goto :goto_3c

    .line 718
    .end local v0    # "context":Landroid/content/Context;
    :sswitch_6d
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/musicplus/util/UiUtils;->launchPlayerActivity(Landroid/app/Activity;)V

    .line 719
    invoke-direct {p0, p3}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->playSongs(I)V

    goto :goto_3c

    .line 716
    :sswitch_data_78
    .sparse-switch
        0x10000 -> :sswitch_61
        0x20000 -> :sswitch_6d
    .end sparse-switch
.end method

.method public onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
    .registers 6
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
    .line 220
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    const-string v1, "MusicUiList"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "onLoadFinished : loader "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " data size : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p2, :cond_62

    const-string v0, "Cursor is null"

    :goto_1f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {p1}, Landroid/content/Loader;->getId()I

    move-result v1

    if-ne v0, v1, :cond_4f

    .line 225
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setColumnIndicesAndSetIndex(Landroid/database/Cursor;)V

    .line 226
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CursorAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 227
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setListShown(Z)V

    .line 229
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v0}, Landroid/widget/CursorAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_4f

    .line 230
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNoItemTextId:I

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setEmptyView(I)V

    .line 233
    :cond_4f
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 234
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->updateNumberView()V

    .line 248
    :cond_5a
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->invalidateOptionsMenu()V

    .line 249
    return-void

    .line 220
    :cond_62
    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1f
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 75
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onLoaderReset(Landroid/content/Loader;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 253
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    const-string v0, "MusicUiList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "onLoaderReset : loader "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CursorAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 260
    return-void
.end method

.method public onPause()V
    .registers 3

    .prologue
    .line 572
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsPause:Z

    .line 573
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mListPosition:I

    .line 575
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    if-eqz v0, :cond_17

    .line 576
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Fragment;->setHasOptionsMenu(Z)V

    .line 578
    :cond_17
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onPause()V

    .line 579
    return-void
.end method

.method public onResume()V
    .registers 3

    .prologue
    .line 559
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onResume()V

    .line 560
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsPause:Z

    .line 562
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    if-eqz v0, :cond_10

    .line 563
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Fragment;->setHasOptionsMenu(Z)V

    .line 565
    :cond_10
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 548
    const-string v0, "list"

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 549
    const-string v0, "key"

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 552
    return-void
.end method

.method public onServiceConnected()V
    .registers 1

    .prologue
    .line 934
    return-void
.end method

.method public onStart()V
    .registers 2

    .prologue
    .line 520
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsStop:Z

    .line 524
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onStart()V

    .line 525
    return-void
.end method

.method public onStop()V
    .registers 2

    .prologue
    .line 583
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsStop:Z

    .line 587
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onStop()V

    .line 588
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 376
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 377
    return-void
.end method

.method protected prepareContextMenu(Landroid/view/Menu;JI)V
    .registers 6
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "itemId"    # J
    .param p4, "position"    # I

    .prologue
    .line 654
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 659
    :cond_8
    return-void
.end method

.method protected prepareOptionMenu(Landroid/view/Menu;)V
    .registers 3
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 636
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 637
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->prepareViewOption(Landroid/view/Menu;)V

    .line 641
    :cond_b
    return-void
.end method

.method protected prepareViewOption(Landroid/view/Menu;)V
    .registers 2
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 626
    return-void
.end method

.method public receivePlayerState(Ljava/lang/String;)V
    .registers 3
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 750
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    if-eqz v0, :cond_11

    .line 751
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSplitSubFragment:Landroid/app/Fragment;

    check-cast v0, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;->receivePlayerState(Ljava/lang/String;)V

    .line 753
    :cond_11
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->receivePlayerState(Ljava/lang/String;)V

    .line 754
    return-void
.end method

.method protected setAdapterLayout(I)V
    .registers 2
    .param p1, "layout"    # I

    .prologue
    .line 621
    iput p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapterLayout:I

    .line 622
    return-void
.end method

.method protected setColumnIndicesAndSetIndex(Landroid/database/Cursor;)V
    .registers 11
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 308
    if-eqz p1, :cond_ac

    .line 309
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->audioIdCol:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAudioIdIdx:I

    .line 310
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->keyWord:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKeyWordIdx:I

    .line 311
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->albumIdCol:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAlbumIdIdx:I

    .line 312
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text1Col:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText1Idx:I

    .line 313
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text2Col:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText2Idx:I

    .line 314
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->text3Col:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText3Idx:I

    .line 315
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->samplingRateCol:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSamplingRateIdx:I

    .line 316
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->durationCol:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mDurationIdx:I

    .line 317
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->bitDepthCol:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mBitDepthIdx:I

    .line 319
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->indexBy:Ljava/lang/String;

    if-eqz v0, :cond_6c

    .line 320
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->indexBy:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIndexIdx:I

    .line 322
    :cond_6c
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    if-eqz v0, :cond_94

    .line 323
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    check-cast v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAudioIdIdx:I

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText1Idx:I

    iget v3, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText2Idx:I

    iget v4, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mText3Idx:I

    iget v5, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAlbumIdIdx:I

    iget v6, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKeyWordIdx:I

    iget v7, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mSamplingRateIdx:I

    iget v8, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mBitDepthIdx:I

    invoke-virtual/range {v0 .. v8}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->setIndex(IIIIIIII)V

    .line 325
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    check-cast v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getViewType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->setViewType(I)V

    .line 327
    :cond_94
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    if-eqz v0, :cond_ac

    .line 328
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNumberTextId:I

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setNumberString(I)V

    .line 329
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mDurationIdx:I

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setDurationIndex(I)V

    .line 332
    :cond_ac
    return-void
.end method

.method protected setHeaderView()V
    .registers 4

    .prologue
    .line 399
    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v2}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 408
    :goto_8
    return-void

    .line 402
    :cond_9
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getView()Landroid/view/View;

    move-result-object v1

    .line 403
    .local v1, "rootView":Landroid/view/View;
    const v2, 0x7f0a0059

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 404
    .local v0, "headerView":Landroid/view/View;
    instance-of v2, v0, Landroid/view/ViewStub;

    if-eqz v2, :cond_1d

    .line 405
    check-cast v0, Landroid/view/ViewStub;

    .end local v0    # "headerView":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 407
    :cond_1d
    const v2, 0x7f0a0063

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setNumberView(Landroid/widget/TextView;)V

    goto :goto_8
.end method

.method protected setNumberOfTextView(Landroid/widget/TextView;Landroid/content/Context;I)V
    .registers 10
    .param p1, "text"    # Landroid/widget/TextView;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "count"    # I

    .prologue
    .line 875
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNumberTextId:I

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, p3, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 876
    .local v0, "number":Ljava/lang/String;
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 877
    return-void
.end method

.method protected final setPlayListByForce(Z)V
    .registers 2
    .param p1, "force"    # Z

    .prologue
    .line 801
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPlayByForce:Z

    .line 802
    return-void
.end method

.method protected updateListInfo()Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    .registers 4

    .prologue
    .line 456
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ListUtils;->getMusicListInfo(ILjava/lang/String;)Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    move-result-object v0

    .line 457
    .local v0, "info":Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
    iget-object v1, v0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mQueryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 458
    iget v1, v0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->numberOfTextId:I

    iput v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNumberTextId:I

    .line 459
    iget v1, v0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->noItemTextId:I

    iput v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNoItemTextId:I

    .line 461
    return-object v0
.end method

.method protected updateNumberView()V
    .registers 4

    .prologue
    .line 423
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getNumberOfItmes()I

    move-result v0

    .line 424
    .local v0, "count":I
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->isShowNumberView(I)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 425
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNumberView:Landroid/widget/TextView;

    if-eqz v1, :cond_1b

    .line 426
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNumberView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setNumberOfTextView(Landroid/widget/TextView;Landroid/content/Context;I)V

    .line 429
    :cond_1b
    return-void
.end method
