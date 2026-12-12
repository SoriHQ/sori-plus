.class Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;
.super Lcom/samsung/musicplus/contents/TrackListNumberAdapter;
.source "ArtistListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/normal/ArtistListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ArtistListTrackAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;
    }
.end annotation


# static fields
.field private static final NUMBER_DOT:Ljava/lang/String; = "."


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .param p3, "c"    # Landroid/database/Cursor;
    .param p4, "flags"    # I

    .prologue
    .line 263
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/contents/TrackListNumberAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 264
    return-void
.end method


# virtual methods
.method protected bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 11
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 315
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 316
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;

    .line 317
    .local v3, "vh":Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;
    iget-object v4, v3, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    if-nez v4, :cond_e

    .line 342
    :goto_d
    return-void

    .line 321
    :cond_e
    const/4 v2, 0x0

    .line 322
    .local v2, "savedAlbum":Ljava/lang/String;
    invoke-static {}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->access$300()Landroid/util/SparseArray;

    move-result-object v4

    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 323
    .local v1, "index":Ljava/lang/Object;
    instance-of v4, v1, Ljava/lang/String;

    if-eqz v4, :cond_22

    move-object v2, v1

    .line 325
    check-cast v2, Ljava/lang/String;

    .line 330
    :cond_22
    const-string v4, "album_id"

    invoke-interface {p3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {p3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 334
    .local v0, "album":Ljava/lang/String;
    if-eqz v2, :cond_56

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_56

    .line 335
    iget-object v4, v3, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 336
    iget-object v4, v3, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleText:Landroid/widget/TextView;

    const-string v5, "album"

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    iget-object v4, v3, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleImage:Landroid/widget/ImageView;

    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v5

    const v6, 0x7f02002a

    invoke-virtual {p0, p2, v4, v5, v6}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->setArtWorkView(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)Z

    goto :goto_d

    .line 340
    :cond_56
    iget-object v4, v3, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d
.end method

.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 9
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 305
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 306
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;

    .line 307
    .local v1, "vh":Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    iget v3, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText1Index:I

    invoke-interface {p3, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    invoke-static {}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment;->access$200()Landroid/util/SparseIntArray;

    move-result-object v2

    invoke-interface {p3}, Landroid/database/Cursor;->getPosition()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 310
    .local v0, "count":I
    iget-object v2, v1, Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;->number:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    return-void
.end method

.method protected getArtworkInBackground(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "iv"    # Landroid/widget/ImageView;
    .param p3, "artKey"    # Ljava/lang/Object;
    .param p4, "resId"    # I

    .prologue
    .line 347
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v0

    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    iget v5, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumArtSize:I

    move-object v1, p1

    move-object v3, p3

    move-object v4, p2

    move v6, p4

    invoke-interface/range {v0 .. v6}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadArtworkWithoutAnimation(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;Landroid/widget/ImageView;II)V

    .line 349
    return-void
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 3

    .prologue
    .line 300
    new-instance v0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;-><init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;Lcom/samsung/musicplus/contents/normal/ArtistListFragment$1;)V

    return-object v0
.end method

.method protected newOtherView(Landroid/view/View;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 277
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->newOtherView(Landroid/view/View;)V

    .line 278
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;

    .line 279
    .local v1, "vh":Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;
    const v2, 0x7f0a008b

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    .line 280
    iget-object v2, v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    new-instance v3, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$1;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$1;-><init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 287
    iget-object v2, v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    const v3, 0x7f0a008d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleText:Landroid/widget/TextView;

    .line 289
    iget-object v2, v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    const v3, 0x7f0a008c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 290
    .local v0, "titleImage":Landroid/view/View;
    instance-of v2, v0, Landroid/view/ViewStub;

    if-eqz v2, :cond_3b

    .line 291
    check-cast v0, Landroid/view/ViewStub;

    .end local v0    # "titleImage":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 294
    :cond_3b
    iget-object v2, v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleLayout:Landroid/view/View;

    const v3, 0x7f0a008e

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v1, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$ArtistTrackViewHolder;->titleImage:Landroid/widget/ImageView;

    .line 295
    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 296
    return-void
.end method
