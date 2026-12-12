.class public Lcom/samsung/musicplus/widget/list/CommonListAdapter;
.super Landroid/widget/ResourceCursorAdapter;
.source "CommonListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "MusicUiList"


# instance fields
.field protected mActionModeHistory:Z

.field protected mAlbumArtSize:I

.field protected mAlbumIdIndex:I

.field private mAlbumLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

.field protected mAudioIndex:I

.field protected mBitDepthIndex:I

.field protected mContext:Landroid/content/Context;

.field protected mIsActionMode:Z

.field protected mKeyIndex:I

.field protected mSamplingRateIndex:I

.field private mScrollState:I

.field private mSelectedKeyword:Ljava/lang/String;

.field protected mText1Index:I

.field protected mText2Index:I

.field protected mText3Index:I

.field private mViewType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .param p3, "c"    # Landroid/database/Cursor;
    .param p4, "flags"    # I

    .prologue
    const/4 v1, 0x0

    .line 104
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ResourceCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 75
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mIsActionMode:Z

    .line 77
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mActionModeHistory:Z

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mSelectedKeyword:Ljava/lang/String;

    .line 428
    iput v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mScrollState:I

    .line 105
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mContext:Landroid/content/Context;

    .line 106
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0c0013

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumArtSize:I

    .line 108
    return-void
.end method

.method private getAlbumArtId(Landroid/database/Cursor;)J
    .registers 5
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 405
    const-wide/16 v0, -0x1

    .line 406
    .local v0, "albumId":J
    iget v2, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumIdIndex:I

    if-ltz v2, :cond_c

    .line 407
    iget v2, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumIdIndex:I

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 409
    :cond_c
    return-wide v0
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .registers 2

    .prologue
    .line 426
    const/4 v0, 0x0

    return v0
.end method

.method protected bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 286
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    .line 287
    .local v1, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    iget-boolean v2, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mIsActionMode:Z

    if-eqz v2, :cond_3d

    .line 288
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    if-nez v2, :cond_29

    .line 289
    const v2, 0x7f0a0071

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 290
    .local v0, "checkBox":Landroid/view/View;
    instance-of v2, v0, Landroid/view/ViewStub;

    if-eqz v2, :cond_1e

    .line 291
    check-cast v0, Landroid/view/ViewStub;

    .end local v0    # "checkBox":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 293
    :cond_1e
    const v2, 0x7f0a0048

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    .line 295
    :cond_29
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setAlpha(F)V

    .line 296
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setTranslationX(F)V

    .line 297
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 303
    :cond_3c
    :goto_3c
    return-void

    .line 299
    :cond_3d
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    if-eqz v2, :cond_3c

    .line 300
    iget-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_3c
.end method

.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 9
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 265
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    .line 266
    .local v2, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    iget-object v3, v2, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    iget v4, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText1Index:I

    invoke-interface {p3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget-object v3, v2, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    if-eqz v3, :cond_2c

    iget v3, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText2Index:I

    if-ltz v3, :cond_2c

    .line 268
    iget v3, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText2Index:I

    invoke-interface {p3, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 269
    .local v0, "text2":Ljava/lang/String;
    iget-object v3, v2, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 271
    .end local v0    # "text2":Ljava/lang/String;
    :cond_2c
    iget-object v3, v2, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    if-eqz v3, :cond_43

    iget v3, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText3Index:I

    if-ltz v3, :cond_43

    .line 272
    iget v3, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText3Index:I

    invoke-interface {p3, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 273
    .local v1, "text3":Ljava/lang/String;
    iget-object v3, v2, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 275
    .end local v1    # "text3":Ljava/lang/String;
    :cond_43
    return-void
.end method

.method protected bindThumbnailView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 246
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    .line 247
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mViewType:I

    if-nez v1, :cond_17

    .line 248
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f02002a

    invoke-virtual {p0, p2, v1, v2, v3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->setArtWorkView(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)Z

    .line 254
    :goto_16
    return-void

    .line 251
    :cond_17
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f020029

    invoke-virtual {p0, p2, v1, v2, v3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->setGridArtWorkView(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)Z

    goto :goto_16
.end method

.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 217
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    .line 218
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    if-eqz v1, :cond_d

    .line 219
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindThumbnailView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 221
    :cond_d
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 222
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 226
    return-void
.end method

.method protected getArtKey(Landroid/database/Cursor;)Ljava/lang/Object;
    .registers 4
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 394
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getAlbumArtId(Landroid/database/Cursor;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method protected getArtworkInBackground(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "iv"    # Landroid/widget/ImageView;
    .param p3, "artKey"    # Ljava/lang/Object;
    .param p4, "resId"    # I

    .prologue
    .line 358
    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 359
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    if-nez v0, :cond_d

    .line 360
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    .line 362
    :cond_d
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    iget v5, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumArtSize:I

    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mScrollState:I

    if-eqz v1, :cond_20

    const/4 v7, 0x1

    :goto_18
    move-object v1, p1

    move-object v3, p3

    move-object v4, p2

    move v6, p4

    invoke-interface/range {v0 .. v7}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadArtwork(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;Landroid/widget/ImageView;IIZ)V

    .line 364
    return-void

    .line 362
    :cond_20
    const/4 v7, 0x0

    goto :goto_18
.end method

.method protected getCachedArtwork(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .registers 4
    .param p1, "artKey"    # Ljava/lang/Object;

    .prologue
    .line 421
    check-cast p1, Ljava/lang/Long;

    .end local p1    # "artKey":Ljava/lang/Object;
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getCachedArtwork(J)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method protected getGridArtworkInBackground(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "iv"    # Landroid/widget/ImageView;
    .param p3, "artKey"    # Ljava/lang/Object;
    .param p4, "resId"    # I

    .prologue
    .line 376
    const v0, 0x7f020029

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 377
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    if-nez v0, :cond_10

    .line 378
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    .line 380
    :cond_10
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0c0015

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumArtSize:I

    .line 382
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumLoader:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    sget-object v2, Lcom/samsung/musicplus/util/AlbumArtUtils;->DEFAULT_ARTWORK_URI_STRING:Ljava/lang/String;

    iget v5, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumArtSize:I

    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mScrollState:I

    if-eqz v1, :cond_30

    const/4 v7, 0x1

    :goto_28
    move-object v1, p1

    move-object v3, p3

    move-object v4, p2

    move v6, p4

    invoke-interface/range {v0 .. v7}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadGridArtwork(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;Landroid/widget/ImageView;IIZ)V

    .line 384
    return-void

    .line 382
    :cond_30
    const/4 v7, 0x0

    goto :goto_28
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 5
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 124
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    .line 128
    const/4 p2, 0x0

    .line 130
    :cond_9
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ResourceCursorAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 2

    .prologue
    .line 209
    new-instance v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/CommonListAdapter;)V

    return-object v0
.end method

.method protected newOtherView(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 192
    iget-boolean v2, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mActionModeHistory:Z

    if-eqz v2, :cond_25

    .line 193
    const v2, 0x7f0a0071

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 194
    .local v0, "checkBox":Landroid/view/View;
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    .line 195
    .local v1, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    instance-of v2, v0, Landroid/view/ViewStub;

    if-eqz v2, :cond_1a

    .line 196
    check-cast v0, Landroid/view/ViewStub;

    .end local v0    # "checkBox":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 198
    :cond_1a
    const v2, 0x7f0a0048

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, v1, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->checkbox:Landroid/widget/CheckBox;

    .line 200
    .end local v1    # "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    :cond_25
    return-void
.end method

.method protected newTextView(Landroid/view/View;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 164
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    .line 165
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    const v1, 0x7f0a006b

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    .line 166
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    if-eqz v1, :cond_21

    .line 167
    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText2Index:I

    if-ltz v1, :cond_48

    .line 168
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 173
    :cond_21
    :goto_21
    const v1, 0x7f0a006c

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    .line 174
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    if-eqz v1, :cond_39

    .line 175
    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText3Index:I

    if-ltz v1, :cond_4e

    .line 176
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 181
    :cond_39
    :goto_39
    const v1, 0x7f0a006a

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text1:Landroid/widget/TextView;

    .line 182
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 183
    return-void

    .line 170
    :cond_48
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text2:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_21

    .line 178
    :cond_4e
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->text3:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_39
.end method

.method protected newThumbnailView(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 152
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    .line 153
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    const v1, 0x7f0a0070

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 154
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 155
    return-void
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 135
    const-string v2, "MusicUiList"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " newView"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->v(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ResourceCursorAdapter;->newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 137
    .local v0, "v":Landroid/view/View;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;

    move-result-object v1

    .line 138
    .local v1, "vh":Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 139
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->newThumbnailView(Landroid/view/View;)V

    .line 140
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->newTextView(Landroid/view/View;)V

    .line 141
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->newOtherView(Landroid/view/View;)V

    .line 142
    return-object v0
.end method

.method public setActionMode(Z)V
    .registers 3
    .param p1, "isActionMode"    # Z

    .prologue
    .line 111
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mIsActionMode:Z

    .line 112
    if-eqz p1, :cond_7

    .line 114
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mActionModeHistory:Z

    .line 116
    :cond_7
    return-void
.end method

.method protected setArtWorkView(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)Z
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "iv"    # Landroid/widget/ImageView;
    .param p3, "artKey"    # Ljava/lang/Object;
    .param p4, "resId"    # I

    .prologue
    .line 316
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 318
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getCachedArtwork(Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 319
    .local v0, "d":Landroid/graphics/drawable/Drawable;
    if-nez v0, :cond_10

    .line 320
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getArtworkInBackground(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)V

    .line 324
    :goto_c
    if-eqz v0, :cond_14

    const/4 v1, 0x1

    :goto_f
    return v1

    .line 322
    :cond_10
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_c

    .line 324
    :cond_14
    const/4 v1, 0x0

    goto :goto_f
.end method

.method protected setGridArtWorkView(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)Z
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "iv"    # Landroid/widget/ImageView;
    .param p3, "artKey"    # Ljava/lang/Object;
    .param p4, "resId"    # I

    .prologue
    .line 338
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    move-object v1, p3

    .line 340
    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getGridCachedArtwork(J)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 341
    .local v0, "d":Landroid/graphics/drawable/Drawable;
    if-nez v0, :cond_17

    .line 342
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getGridArtworkInBackground(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/Object;I)V

    .line 346
    :goto_13
    if-eqz v0, :cond_1b

    const/4 v1, 0x1

    :goto_16
    return v1

    .line 344
    :cond_17
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_13

    .line 346
    :cond_1b
    const/4 v1, 0x0

    goto :goto_16
.end method

.method public setIndex(IIIIIIII)V
    .registers 9
    .param p1, "audioId"    # I
    .param p2, "text1"    # I
    .param p3, "text2"    # I
    .param p4, "text3"    # I
    .param p5, "albumId"    # I
    .param p6, "keyWord"    # I
    .param p7, "samplingRate"    # I
    .param p8, "bitDepth"    # I

    .prologue
    .line 81
    iput p1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAudioIndex:I

    .line 82
    iput p2, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText1Index:I

    .line 83
    iput p3, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText2Index:I

    .line 84
    iput p4, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mText3Index:I

    .line 85
    iput p5, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mAlbumIdIndex:I

    .line 86
    iput p6, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mKeyIndex:I

    .line 87
    iput p7, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mSamplingRateIndex:I

    .line 88
    iput p8, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mBitDepthIndex:I

    .line 89
    return-void
.end method

.method public setScrollSate(I)V
    .registers 2
    .param p1, "scrollState"    # I

    .prologue
    .line 431
    iput p1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mScrollState:I

    .line 432
    return-void
.end method

.method public setSelectedKeyword(Ljava/lang/String;)V
    .registers 2
    .param p1, "keyword"    # Ljava/lang/String;

    .prologue
    .line 100
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mSelectedKeyword:Ljava/lang/String;

    .line 101
    return-void
.end method

.method protected setSelectedPositionBackground(Landroid/view/View;Landroid/database/Cursor;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;
    .param p2, "c"    # Landroid/database/Cursor;

    .prologue
    .line 229
    if-eqz p2, :cond_2a

    iget v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mKeyIndex:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_2a

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mSelectedKeyword:Ljava/lang/String;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mSelectedKeyword:Ljava/lang/String;

    iget v1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mKeyIndex:I

    invoke-interface {p2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 231
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0018

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 235
    :goto_29
    return-void

    .line 233
    :cond_2a
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_29
.end method

.method public setViewType(I)V
    .registers 2
    .param p1, "viewType"    # I

    .prologue
    .line 94
    iput p1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->mViewType:I

    .line 95
    return-void
.end method
