.class public Lcom/samsung/musicplus/widget/list/TrackListAdapter;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter;
.source "TrackListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MusicUiList"


# instance fields
.field private mAnim:Landroid/graphics/drawable/AnimationDrawable;

.field private mDefaultTextColor:I

.field protected mDurationIndex:I

.field private mNumberStringResource:I

.field private mPlayingAnimation:I

.field protected mPlayingId:J

.field private mPlayingTextColor:I

.field private mShufflePosition:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .param p3, "c"    # Landroid/database/Cursor;
    .param p4, "flags"    # I

    .prologue
    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 79
    const v0, 0x7f050004

    iput v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingAnimation:I

    .line 112
    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mShufflePosition:I

    .line 41
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setPlayingId(J)V

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0015

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setPlayingTextColor(I)V

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0013

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setDefaultColor(I)V

    .line 44
    return-void
.end method

.method private markNowPlayingView(Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 4
    .param p1, "animation"    # Landroid/widget/ImageView;
    .param p2, "text1"    # Landroid/widget/TextView;

    .prologue
    .line 298
    if-eqz p1, :cond_11

    .line 299
    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isTalkBackEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 300
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 307
    :cond_11
    :goto_11
    iget v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingTextColor:I

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 308
    return-void

    .line 302
    :cond_17
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 303
    iget v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingAnimation:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 304
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->updatePlayingAnimation(Landroid/widget/ImageView;)V

    goto :goto_11
.end method

.method private setShuffleOfTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 14
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    const v9, 0x7f0a0078

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 377
    const v3, 0x7f0a0077

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 378
    .local v2, "text":Landroid/widget/TextView;
    const/4 v0, 0x0

    .line 381
    .local v0, "countOfItems":I
    instance-of v3, p3, Lcom/samsung/musicplus/widget/database/MusicCursor;

    if-eqz v3, :cond_19

    .line 382
    check-cast p3, Lcom/samsung/musicplus/widget/database/MusicCursor;

    .end local p3    # "c":Landroid/database/Cursor;
    invoke-virtual {p3}, Lcom/samsung/musicplus/widget/database/MusicCursor;->getRealCursorCount()I

    move-result v0

    .line 384
    :cond_19
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mNumberStringResource:I

    new-array v5, v8, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v0, v5}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 386
    .local v1, "number":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f0e0015

    invoke-virtual {p2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mIsActionMode:Z

    if-eqz v3, :cond_77

    .line 389
    invoke-virtual {p1, v8}, Landroid/view/View;->setClickable(Z)V

    .line 390
    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {p1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 391
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b001d

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 392
    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/view/View;->setEnabled(Z)V

    .line 400
    :goto_6f
    const-string v3, "MusicUiList"

    const-string v4, "bindView shuffle End"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    return-void

    .line 394
    :cond_77
    invoke-virtual {p1, v7}, Landroid/view/View;->setClickable(Z)V

    .line 395
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 396
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b0053

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 397
    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_6f
.end method

.method private setUhqTag(Landroid/widget/ImageView;Landroid/database/Cursor;)V
    .registers 6
    .param p1, "uhqTag"    # Landroid/widget/ImageView;
    .param p2, "c"    # Landroid/database/Cursor;

    .prologue
    .line 336
    if-nez p1, :cond_3

    .line 352
    :goto_2
    return-void

    .line 340
    :cond_3
    const/4 v1, 0x0

    .line 341
    .local v1, "samplingRate":I
    const/4 v0, 0x0

    .line 342
    .local v0, "bitDepth":I
    iget v2, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mSamplingRateIndex:I

    if-ltz v2, :cond_19

    iget v2, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mBitDepthIndex:I

    if-ltz v2, :cond_19

    .line 343
    iget v2, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mSamplingRateIndex:I

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 344
    iget v2, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mBitDepthIndex:I

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 347
    :cond_19
    invoke-static {}, Lcom/samsung/musicplus/util/UiUtils;->isSupportUhqa()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-static {v1, v0}, Lcom/samsung/musicplus/util/UiUtils;->isUhqa(II)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 348
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2

    .line 350
    :cond_2a
    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_2
.end method

.method private unmarkNowPlayingView(Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 4
    .param p1, "animation"    # Landroid/widget/ImageView;
    .param p2, "text1"    # Landroid/widget/TextView;

    .prologue
    .line 284
    if-eqz p1, :cond_b

    .line 285
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 286
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 288
    :cond_b
    iget v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mDefaultTextColor:I

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 289
    return-void
.end method

.method private updatePlayingAnimation(Landroid/widget/ImageView;)V
    .registers 3
    .param p1, "animView"    # Landroid/widget/ImageView;

    .prologue
    .line 317
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAnim:Landroid/graphics/drawable/AnimationDrawable;

    .line 318
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 319
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->isPreparing()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 320
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 333
    :cond_19
    :goto_19
    return-void

    .line 322
    :cond_1a
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 323
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAnim:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_19

    .line 324
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAnim:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    goto :goto_19

    .line 329
    :cond_28
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAnim:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_19

    .line 330
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAnim:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    goto :goto_19
.end method


# virtual methods
.method protected bindNowPlayingView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 9
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 251
    iget v1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAudioIndex:I

    if-gez v1, :cond_c

    .line 252
    const-string v1, "MusicUiList"

    const-string v2, "Your track trying to bindNowplayingView, but it can\'t update because the audio column index is under 0. Please check your codes"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    :goto_b
    return-void

    .line 255
    :cond_c
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;

    .line 256
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->animation:Landroid/widget/ImageView;

    iget-object v2, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->text1:Landroid/widget/TextView;

    iget v3, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAudioIndex:I

    invoke-interface {p3, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->updateNowPlayingView(Landroid/widget/ImageView;Landroid/widget/TextView;J)V

    goto :goto_b
.end method

.method protected bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 237
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;

    .line 238
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->uhqTag:Landroid/widget/ImageView;

    invoke-direct {p0, v1, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setUhqTag(Landroid/widget/ImageView;Landroid/database/Cursor;)V

    .line 239
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindOtherView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 240
    return-void
.end method

.method protected bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 7
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 227
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;

    .line 228
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    if-eqz v1, :cond_1f

    iget v1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mDurationIndex:I

    if-ltz v1, :cond_1f

    .line 229
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 230
    iget-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    iget v2, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mDurationIndex:I

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {p0, p2, v1, v2}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setDuration(Landroid/content/Context;Landroid/widget/TextView;I)V

    .line 232
    :cond_1f
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 233
    return-void
.end method

.method public bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "c"    # Landroid/database/Cursor;

    .prologue
    .line 216
    const/4 v2, 0x0

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 217
    .local v0, "id":J
    const-wide/16 v2, -0x64

    cmp-long v2, v2, v0

    if-nez v2, :cond_f

    .line 218
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->setShuffleOfTextView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 223
    :goto_e
    return-void

    .line 221
    :cond_f
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->bindNowPlayingView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    .line 222
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->bindView(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;)V

    goto :goto_e
.end method

.method protected getDefaultTextColor()I
    .registers 2

    .prologue
    .line 65
    iget v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mDefaultTextColor:I

    return v0
.end method

.method protected getPlayingTextColor()I
    .registers 2

    .prologue
    .line 69
    iget v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingTextColor:I

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 5
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 138
    iget v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mShufflePosition:I

    if-ne p1, v0, :cond_5

    .line 139
    const/4 p2, 0x0

    .line 141
    :cond_5
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected getViewHolder()Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
    .registers 2

    .prologue
    .line 190
    new-instance v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/TrackListAdapter;)V

    return-object v0
.end method

.method protected newAnimationView(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 172
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;

    .line 173
    .local v1, "vh":Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
    const v2, 0x7f0a0084

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 174
    .local v0, "animation":Landroid/view/View;
    instance-of v2, v0, Landroid/view/ViewStub;

    if-eqz v2, :cond_16

    .line 175
    check-cast v0, Landroid/view/ViewStub;

    .end local v0    # "animation":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 177
    :cond_16
    const v2, 0x7f0a008a

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v1, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->animation:Landroid/widget/ImageView;

    .line 178
    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 179
    return-void
.end method

.method protected newOtherView(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 183
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;

    .line 184
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
    const v1, 0x7f0a0088

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->uhqTag:Landroid/widget/ImageView;

    .line 185
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 186
    return-void
.end method

.method protected newTextView(Landroid/view/View;)V
    .registers 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 160
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;

    .line 161
    .local v0, "vh":Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
    const v1, 0x7f0a0090

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->duration:Landroid/widget/TextView;

    .line 162
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->newTextView(Landroid/view/View;)V

    .line 163
    return-void
.end method

.method public newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v6, 0x0

    .line 146
    invoke-interface {p2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 147
    .local v0, "id":J
    const-wide/16 v4, -0x64

    cmp-long v4, v4, v0

    if-nez v4, :cond_1b

    .line 148
    const-string v4, "layout_inflater"

    invoke-virtual {p1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/LayoutInflater;

    .line 150
    .local v2, "li":Landroid/view/LayoutInflater;
    const v4, 0x7f040019

    invoke-virtual {v2, v4, p3, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 155
    .end local v2    # "li":Landroid/view/LayoutInflater;
    :goto_1a
    return-object v3

    .line 153
    :cond_1b
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/CommonListAdapter;->newView(Landroid/content/Context;Landroid/database/Cursor;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 154
    .local v3, "v":Landroid/view/View;
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->newAnimationView(Landroid/view/View;)V

    goto :goto_1a
.end method

.method protected final setDefaultColor(I)V
    .registers 2
    .param p1, "color"    # I

    .prologue
    .line 52
    iput p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mDefaultTextColor:I

    .line 53
    return-void
.end method

.method protected setDuration(Landroid/content/Context;Landroid/widget/TextView;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "duration"    # Landroid/widget/TextView;
    .param p3, "milisec"    # I

    .prologue
    .line 363
    if-nez p3, :cond_8

    .line 369
    const-string v1, ""

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    :goto_7
    return-void

    .line 371
    :cond_8
    div-int/lit16 v0, p3, 0x3e8

    .line 372
    .local v0, "secs":I
    int-to-long v1, v0

    invoke-static {p1, v1, v2}, Lcom/samsung/musicplus/util/UiUtils;->makeTimeString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7
.end method

.method public setDurationIndex(I)V
    .registers 2
    .param p1, "duration"    # I

    .prologue
    .line 109
    iput p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mDurationIndex:I

    .line 110
    return-void
.end method

.method public setNumberString(I)V
    .registers 2
    .param p1, "stringResource"    # I

    .prologue
    .line 132
    iput p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mNumberStringResource:I

    .line 133
    return-void
.end method

.method public setPlayingId(J)V
    .registers 3
    .param p1, "id"    # J

    .prologue
    .line 98
    iput-wide p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingId:J

    .line 99
    return-void
.end method

.method protected final setPlayingTextColor(I)V
    .registers 2
    .param p1, "color"    # I

    .prologue
    .line 61
    iput p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingTextColor:I

    .line 62
    return-void
.end method

.method protected final setPlayingViewAnimation(I)V
    .registers 2
    .param p1, "resId"    # I

    .prologue
    .line 211
    iput p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingAnimation:I

    .line 212
    return-void
.end method

.method public setShufflePosition(I)V
    .registers 2
    .param p1, "position"    # I

    .prologue
    .line 121
    iput p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mShufflePosition:I

    .line 122
    return-void
.end method

.method public stopUpdateView()V
    .registers 2

    .prologue
    .line 200
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAnim:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_9

    .line 201
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mAnim:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    .line 203
    :cond_9
    return-void
.end method

.method protected updateNowPlayingView(Landroid/widget/ImageView;Landroid/widget/TextView;J)V
    .registers 7
    .param p1, "animation"    # Landroid/widget/ImageView;
    .param p2, "text1"    # Landroid/widget/TextView;
    .param p3, "currentId"    # J

    .prologue
    .line 270
    iget-wide v0, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->mPlayingId:J

    cmp-long v0, v0, p3

    if-nez v0, :cond_a

    .line 271
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->markNowPlayingView(Landroid/widget/ImageView;Landroid/widget/TextView;)V

    .line 275
    :goto_9
    return-void

    .line 273
    :cond_a
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->unmarkNowPlayingView(Landroid/widget/ImageView;Landroid/widget/TextView;)V

    goto :goto_9
.end method
