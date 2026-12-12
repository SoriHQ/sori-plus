.class Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter;
.source "ArtistListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/ArtistListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ArtistListTabAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;
    }
.end annotation


# instance fields
.field private mAblumCount:I

.field private mNumberOfAlbums:I

.field private mNumberOfTracks:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .param p3, "c"    # Landroid/database/Cursor;
    .param p4, "flags"    # I

    .prologue
    const/4 v0, -0x1

    .line 133
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 128
    iput v0, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfAlbums:I

    .line 130
    iput v0, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfTracks:I

    .line 134
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0d0002

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mAblumCount:I

    .line 135
    return-void
.end method

.method private bindArtistThumbnailsView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 7
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 217
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;

    .line 218
    .local v0, "vh":Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;
    iget v1, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfAlbums:I

    iget v2, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mAblumCount:I

    if-le v1, v2, :cond_20

    .line 219
    iget-object v1, v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->dummy:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 223
    :goto_12
    const-string v1, "_id"

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p2, v0, v1}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->setArtistAlbumView(Landroid/content/Context;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;Ljava/lang/String;)V

    .line 225
    return-void

    .line 221
    :cond_20
    iget-object v1, v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->dummy:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_12
.end method

.method private initAlbumNumber(Landroid/database/Cursor;)V
    .registers 5
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 228
    const-string v2, "number_of_albums"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 229
    .local v0, "albumNumberIdx":I
    const-string v2, "number_of_tracks"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 230
    .local v1, "trackNumberIdx":I
    if-lez v0, :cond_1c

    if-lez v1, :cond_1c

    .line 231
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfAlbums:I

    .line 232
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfTracks:I

    .line 234
    :cond_1c
    return-void
.end method

.method private prepareImageViews(Landroid/view/View;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;
    .param p2, "vh"    # Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;

    .prologue
    .line 164
    iget v2, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mAblumCount:I

    new-array v2, v2, [Landroid/widget/ImageView;

    iput-object v2, p2, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->thumbnails:[Landroid/widget/ImageView;

    .line 167
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_7
    iget v2, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mAblumCount:I

    if-ge v0, v2, :cond_e

    .line 170
    packed-switch v0, :pswitch_data_52

    .line 197
    :cond_e
    return-void

    .line 172
    :pswitch_f
    const v2, 0x7f0a0070

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 195
    .local v1, "iv":Landroid/widget/ImageView;
    :goto_18
    iget-object v2, p2, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->thumbnails:[Landroid/widget/ImageView;

    aput-object v1, v2, v0

    .line 167
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 175
    .end local v1    # "iv":Landroid/widget/ImageView;
    :pswitch_1f
    const v2, 0x7f0a007c

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 176
    .restart local v1    # "iv":Landroid/widget/ImageView;
    goto :goto_18

    .line 178
    .end local v1    # "iv":Landroid/widget/ImageView;
    :pswitch_29
    const v2, 0x7f0a007d

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 179
    .restart local v1    # "iv":Landroid/widget/ImageView;
    goto :goto_18

    .line 181
    .end local v1    # "iv":Landroid/widget/ImageView;
    :pswitch_33
    const v2, 0x7f0a007e

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 182
    .restart local v1    # "iv":Landroid/widget/ImageView;
    goto :goto_18

    .line 184
    .end local v1    # "iv":Landroid/widget/ImageView;
    :pswitch_3d
    const v2, 0x7f0a007f

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 185
    .restart local v1    # "iv":Landroid/widget/ImageView;
    goto :goto_18

    .line 187
    .end local v1    # "iv":Landroid/widget/ImageView;
    :pswitch_47
    const v2, 0x7f0a0080

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 188
    .restart local v1    # "iv":Landroid/widget/ImageView;
    goto :goto_18

    .line 170
    nop

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_f
        :pswitch_1f
        :pswitch_29
        :pswitch_33
        :pswitch_3d
        :pswitch_47
    .end packed-switch
.end method

.method private setArtistAlbumView(Landroid/content/Context;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;Ljava/lang/String;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "vh"    # Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;
    .param p3, "artistId"    # Ljava/lang/String;

    .prologue
    .line 237
    iget v0, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfAlbums:I

    new-array v4, v0, [Landroid/widget/ImageView;

    .line 238
    .local v4, "iv":[Landroid/widget/ImageView;
    invoke-static {p3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 239
    .local v3, "artTag":Ljava/lang/Long;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_d
    iget v0, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mAblumCount:I

    if-ge v7, v0, :cond_37

    .line 240
    iget v0, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfAlbums:I

    if-le v0, v7, :cond_2d

    .line 241
    iget-object v0, p2, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->thumbnails:[Landroid/widget/ImageView;

    aget-object v0, v0, v7

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 245
    iget-object v0, p2, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->thumbnails:[Landroid/widget/ImageView;

    aget-object v0, v0, v7

    aput-object v0, v4, v7

    .line 249
    :goto_23
    iget-object v0, p2, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->thumbnails:[Landroid/widget/ImageView;

    aget-object v0, v0, v7

    invoke-virtual {v0, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 239
    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    .line 247
    :cond_2d
    iget-object v0, p2, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->thumbnails:[Landroid/widget/ImageView;

    aget-object v0, v0, v7

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_23

    .line 252
    :cond_37
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v0

    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    iget v5, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumArtSize:I

    const v6, 0x7f020026

    move-object v1, p1

    invoke-interface/range {v0 .. v6}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadArtistGroupArtwork(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;[Landroid/widget/ImageView;II)V

    .line 255
    return-void
.end method


# virtual methods
.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 9
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const/4 v4, 0x0

    .line 208
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;

    .line 209
    .local v1, "vh":Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    iget v3, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText1Index:I

    invoke-interface {p3, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 211
    iget v2, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfAlbums:I

    iget v3, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->mNumberOfTracks:I

    invoke-static {p2, v2, v3, v4}, Lcom/samsung/musicplus/util/UiUtils;->makeAlbumsSongsLabel(Landroid/content/Context;IIZ)Ljava/lang/String;

    move-result-object v0

    .line 213
    .local v0, "number":Ljava/lang/String;
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    return-void
.end method

.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 201
    invoke-direct {p0, p3}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->initAlbumNumber(Landroid/database/Cursor;)V

    .line 202
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 203
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->bindArtistThumbnailsView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 204
    return-void
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 3

    .prologue
    .line 160
    new-instance v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;-><init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$1;)V

    return-object v0
.end method

.method protected newTextView(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 147
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;

    .line 148
    .local v0, "vh":Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;
    const v1, 0x7f0a006a

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    .line 149
    const v1, 0x7f0a006b

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    .line 150
    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText2Index:I

    if-ltz v1, :cond_2a

    .line 151
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 155
    :goto_26
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 156
    return-void

    .line 153
    :cond_2a
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_26
.end method

.method protected newThumbnailView(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 139
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;

    .line 140
    .local v0, "vh":Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;
    const v1, 0x7f0a007a

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;->dummy:Landroid/widget/ImageView;

    .line 141
    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter;->prepareImageViews(Landroid/view/View;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTabAdapter$ArtistTabViewHolder;)V

    .line 142
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 143
    return-void
.end method
