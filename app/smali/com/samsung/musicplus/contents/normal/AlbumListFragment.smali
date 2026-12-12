.class public Lcom/samsung/musicplus/contents/normal/AlbumListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;
.source "AlbumListFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;,
        Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumTabAdapter;
    }
.end annotation


# static fields
.field private static final PREF_KEY_ALBUM_VIEW_TYPE:Ljava/lang/String; = "album_view_type"


# instance fields
.field private mCoverImage:Landroid/widget/ImageView;

.field private mCoverText1:Landroid/widget/TextView;

.field private mCoverText2:Landroid/widget/TextView;

.field private mCoverText3:Landroid/widget/TextView;

.field private mIsSingleArtist:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;-><init>()V

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mIsSingleArtist:Z

    .line 176
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    .prologue
    .line 42
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mIsSingleArtist:Z

    return v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/AlbumListFragment;

    .prologue
    .line 42
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    return v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;I)Z
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/AlbumListFragment;
    .param p1, "x1"    # I

    .prologue
    .line 42
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->isEnableListShuffle(I)Z

    move-result v0

    return v0
.end method

.method private initializeCoverView(Landroid/view/View;)V
    .registers 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 114
    if-eqz p1, :cond_2e

    .line 115
    const v0, 0x7f0a0069

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverImage:Landroid/widget/ImageView;

    .line 116
    const v0, 0x7f0a006a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText1:Landroid/widget/TextView;

    .line 117
    const v0, 0x7f0a006b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText2:Landroid/widget/TextView;

    .line 118
    const v0, 0x7f0a006c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText3:Landroid/widget/TextView;

    .line 120
    :cond_2e
    return-void
.end method

.method private updateCoverView(Landroid/database/Cursor;)V
    .registers 9
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 123
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 124
    .local v3, "context":Landroid/content/Context;
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0c002f

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    .line 125
    .local v4, "size":I
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_78

    .line 126
    const-string v5, "album_id"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    int-to-long v0, v5

    .line 127
    .local v0, "albumId":J
    invoke-static {v3, v0, v1, v4, v4}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkQuick(Landroid/content/Context;JII)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 128
    .local v2, "bm":Landroid/graphics/Bitmap;
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverImage:Landroid/widget/ImageView;

    if-eqz v5, :cond_33

    if-eqz v2, :cond_33

    .line 129
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverImage:Landroid/widget/ImageView;

    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 132
    :cond_33
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText1:Landroid/widget/TextView;

    if-eqz v5, :cond_46

    .line 133
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText1:Landroid/widget/TextView;

    const-string v6, "album"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    :cond_46
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText2:Landroid/widget/TextView;

    if-eqz v5, :cond_61

    .line 137
    iget-boolean v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mIsSingleArtist:Z

    if-eqz v5, :cond_79

    .line 138
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText2:Landroid/widget/TextView;

    const-string v6, "artist"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    :cond_61
    :goto_61
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText3:Landroid/widget/TextView;

    if-eqz v5, :cond_78

    .line 145
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText3:Landroid/widget/TextView;

    const-string v6, "year_name"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    .end local v0    # "albumId":J
    .end local v2    # "bm":Landroid/graphics/Bitmap;
    :cond_78
    return-void

    .line 141
    .restart local v0    # "albumId":J
    .restart local v2    # "bm":Landroid/graphics/Bitmap;
    :cond_79
    iget-object v5, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mCoverText2:Landroid/widget/TextView;

    const v6, 0x7f0e00ca

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_61
.end method


# virtual methods
.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 7

    .prologue
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 89
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 90
    .local v2, "a":Landroid/app/Activity;
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 91
    new-instance v0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumTabAdapter;

    const v3, 0x7f040015

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumTabAdapter;-><init>(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 96
    :goto_17
    return-object v0

    .line 93
    :cond_18
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 94
    new-instance v0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumTabAdapter;

    const v3, 0x7f04001d

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumTabAdapter;-><init>(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    goto :goto_17

    .line 96
    :cond_2a
    new-instance v0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;

    const v3, 0x7f04002a

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment$AlbumListTrackAdapter;-><init>(Lcom/samsung/musicplus/contents/normal/AlbumListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    goto :goto_17
.end method

.method protected getPrefKey()Ljava/lang/String;
    .registers 2

    .prologue
    .line 153
    const-string v0, "album_view_type"

    return-object v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 78
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 81
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 82
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020103

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 85
    :cond_21
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 61
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 62
    const v0, 0x7f04000c

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 64
    :goto_10
    return-object v0

    :cond_11
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object v0

    goto :goto_10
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
    .line 101
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    .line 102
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 103
    invoke-static {p2}, Lcom/samsung/musicplus/util/UiUtils;->isSingleArtistAlbum(Landroid/database/Cursor;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->mIsSingleArtist:Z

    .line 104
    if-eqz p2, :cond_23

    .line 105
    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_20

    .line 106
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 108
    :cond_20
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->updateCoverView(Landroid/database/Cursor;)V

    .line 111
    :cond_23
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 42
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 4
    .param p1, "view"    # Landroid/view/View;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 69
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 71
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 72
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/AlbumListFragment;->initializeCoverView(Landroid/view/View;)V

    .line 74
    :cond_e
    return-void
.end method
