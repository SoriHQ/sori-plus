.class public Lcom/samsung/musicplus/contents/normal/ArtistListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;
.source "ArtistListFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/normal/ArtistListFragment$1;,
        Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;,
        Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;
    }
.end annotation


# static fields
.field private static sSavedAlbumIndex:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sSavedSongNumber:Landroid/util/SparseIntArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 81
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedAlbumIndex:Landroid/util/SparseArray;

    .line 83
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedSongNumber:Landroid/util/SparseIntArray;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 45
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;-><init>()V

    .line 258
    return-void
.end method

.method static synthetic access$200()Landroid/util/SparseIntArray;
    .registers 1

    .prologue
    .line 45
    sget-object v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedSongNumber:Landroid/util/SparseIntArray;

    return-object v0
.end method

.method static synthetic access$300()Landroid/util/SparseArray;
    .registers 1

    .prologue
    .line 45
    sget-object v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedAlbumIndex:Landroid/util/SparseArray;

    return-object v0
.end method

.method private saveAlbumIndex(Landroid/database/Cursor;)V
    .registers 7
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 92
    if-eqz p1, :cond_8

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_9

    .line 117
    :cond_8
    :goto_8
    return-void

    .line 95
    :cond_9
    sget-object v4, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedAlbumIndex:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->clear()V

    .line 96
    sget-object v4, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedSongNumber:Landroid/util/SparseIntArray;

    invoke-virtual {v4}, Landroid/util/SparseIntArray;->clear()V

    .line 97
    const/4 v2, -0x1

    .line 98
    .local v2, "position":I
    const/4 v0, 0x0

    .line 99
    .local v0, "album":Ljava/lang/String;
    const/4 v3, 0x0

    .line 100
    .local v3, "savedAlbum":Ljava/lang/String;
    const/4 v1, 0x1

    .line 101
    .local v1, "count":I
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 105
    :cond_1d
    const-string v4, "album_id"

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-interface {p1}, Landroid/database/Cursor;->getPosition()I

    move-result v2

    .line 107
    if-eqz v0, :cond_41

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 108
    add-int/lit8 v1, v1, 0x1

    .line 114
    :goto_35
    sget-object v4, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedSongNumber:Landroid/util/SparseIntArray;

    invoke-virtual {v4, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 115
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-nez v4, :cond_1d

    goto :goto_8

    .line 110
    :cond_41
    sget-object v4, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->sSavedAlbumIndex:Landroid/util/SparseArray;

    invoke-virtual {v4, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 111
    move-object v3, v0

    .line 112
    const/4 v1, 0x1

    goto :goto_35
.end method


# virtual methods
.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 6

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 70
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 71
    .local v0, "a":Landroid/app/Activity;
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 72
    new-instance v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;

    const v2, 0x7f04001b

    invoke-direct {v1, v0, v2, v4, v3}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 74
    :goto_16
    return-object v1

    :cond_17
    new-instance v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;

    const v2, 0x7f040028

    invoke-direct {v1, v0, v2, v4, v3}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    goto :goto_16
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 54
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 55
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 49
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 50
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
    .line 59
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 61
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v0}, Landroid/widget/CursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->saveAlbumIndex(Landroid/database/Cursor;)V

    .line 62
    if-eqz p2, :cond_1c

    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_23

    .line 63
    :cond_1c
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 66
    :cond_23
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 45
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method
