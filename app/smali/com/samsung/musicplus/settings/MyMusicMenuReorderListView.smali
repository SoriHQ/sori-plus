.class public Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;
.super Lcom/samsung/musicplus/widget/list/MusicListView;
.source "MyMusicMenuReorderListView.java"

# interfaces
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;,
        Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;,
        Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;,
        Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;,
        Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MenuReorder"


# instance fields
.field private mActionBarHeight:I

.field protected mAdapter:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

.field private mContext:Landroid/content/Context;

.field private mDragBitmap:Landroid/graphics/Bitmap;

.field private mDragListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;

.field private mDragPointY:I

.field private mDragPos:I

.field private mDragView:Landroid/widget/ImageView;

.field protected mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

.field private mHeight:I

.field private mItemHeightExpanded:I

.field private mItemHeightHalf:I

.field private mItemHeightNormal:I

.field private mLowerBound:I

.field private final mOnClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private mPreference:Landroid/content/SharedPreferences;

.field protected mRemoveListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;

.field private mSrcDragPos:I

.field private mTabMenuReorder:Z

.field private mTempRect:Landroid/graphics/Rect;

.field private mTouchSlop:I

.field private mTrashcan:Landroid/graphics/drawable/Drawable;

.field private mUpperBound:I

.field private mWindowManager:Landroid/view/WindowManager;

.field private mWindowParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "enableTabMenu"    # Z

    .prologue
    .line 104
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/MusicListView;-><init>(Landroid/content/Context;)V

    .line 99
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    .line 541
    new-instance v0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$1;-><init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;

    .line 548
    new-instance v0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$2;-><init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    .line 566
    new-instance v0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$3;-><init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mRemoveListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;

    .line 833
    new-instance v0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$4;-><init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mOnClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 105
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->initialize(Landroid/content/Context;Z)V

    .line 106
    return-void
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Landroid/content/Context;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    .prologue
    .line 53
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    .prologue
    .line 53
    iget-boolean v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    return v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)Landroid/content/SharedPreferences;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    .prologue
    .line 53
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mPreference:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;Ljava/lang/String;Z)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Z

    .prologue
    .line 53
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->savePreference(Ljava/lang/String;Z)V

    return-void
.end method

.method private adjustScrollBounds(I)V
    .registers 3
    .param p1, "y"    # I

    .prologue
    .line 298
    iget v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    div-int/lit8 v0, v0, 0x5

    if-lt p1, v0, :cond_c

    .line 299
    iget v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    div-int/lit8 v0, v0, 0x5

    iput v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mUpperBound:I

    .line 301
    :cond_c
    iget v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    mul-int/lit8 v0, v0, 0x4

    div-int/lit8 v0, v0, 0x5

    if-gt p1, v0, :cond_1c

    .line 302
    iget v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    mul-int/lit8 v0, v0, 0x4

    div-int/lit8 v0, v0, 0x5

    iput v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mLowerBound:I

    .line 304
    :cond_1c
    return-void
.end method

.method private checkActiveMenu(I)Z
    .registers 8
    .param p1, "pos"    # I

    .prologue
    .line 200
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    invoke-virtual {v3}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->getArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 203
    .local v0, "arrayList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;>;"
    iget-boolean v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    if-eqz v3, :cond_44

    .line 204
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget v3, v3, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    invoke-static {v3}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabPrefValue(I)Ljava/lang/String;

    move-result-object v2

    .line 208
    .local v2, "type":Ljava/lang/String;
    :goto_1a
    iget-object v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mPreference:Landroid/content/SharedPreferences;

    const/4 v4, 0x1

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 210
    .local v1, "pref":Z
    const-string v3, "MenuReorder"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mList : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", pref value : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    return v1

    .line 206
    .end local v1    # "pref":Z
    .end local v2    # "type":Ljava/lang/String;
    :cond_44
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget v3, v3, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    int-to-long v3, v3

    invoke-static {v3, v4}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlayListPrefValue(J)Ljava/lang/String;

    move-result-object v2

    .restart local v2    # "type":Ljava/lang/String;
    goto :goto_1a
.end method

.method private doExpansion()V
    .registers 12

    .prologue
    .line 346
    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v9

    sub-int v0, v8, v9

    .line 347
    .local v0, "childnum":I
    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    iget v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mSrcDragPos:I

    if-le v8, v9, :cond_10

    .line 348
    add-int/lit8 v0, v0, 0x1

    .line 350
    :cond_10
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getHeaderViewsCount()I

    move-result v4

    .line 351
    .local v4, "numheaders":I
    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mSrcDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 352
    .local v1, "first":Landroid/view/View;
    const-string v8, "MenuReorder"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "doExpansion childnum:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " numheaders:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " first:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " mDragPos : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " getFirstVisiblePosition() : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    const/4 v3, 0x0

    .line 357
    .local v3, "i":I
    :goto_66
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 358
    .local v7, "vv":Landroid/view/View;
    if-nez v7, :cond_6d

    .line 399
    return-void

    .line 362
    :cond_6d
    iget v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightNormal:I

    .line 363
    .local v2, "height":I
    const/4 v6, 0x0

    .line 364
    .local v6, "visibility":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getLastVisiblePosition()I

    move-result v8

    if-ne v3, v8, :cond_8f

    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mSrcDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getLastVisiblePosition()I

    move-result v9

    if-ne v8, v9, :cond_8f

    .line 366
    const/4 v2, 0x1

    .line 367
    const/4 v6, 0x4

    .line 394
    :cond_80
    :goto_80
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 395
    .local v5, "params":Landroid/view/ViewGroup$LayoutParams;
    iput v2, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 396
    invoke-virtual {v7, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    invoke-virtual {v7, v6}, Landroid/view/View;->setVisibility(I)V

    .line 356
    add-int/lit8 v3, v3, 0x1

    goto :goto_66

    .line 368
    .end local v5    # "params":Landroid/view/ViewGroup$LayoutParams;
    :cond_8f
    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    if-ge v8, v4, :cond_a0

    if-ne v3, v4, :cond_a0

    .line 371
    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9d

    .line 372
    const/4 v6, 0x4

    goto :goto_80

    .line 374
    :cond_9d
    iget v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightExpanded:I

    goto :goto_80

    .line 376
    :cond_a0
    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_bd

    .line 378
    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    iget v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mSrcDragPos:I

    if-eq v8, v9, :cond_b8

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getPositionForView(Landroid/view/View;)I

    move-result v8

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getCount()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    if-ne v8, v9, :cond_ba

    .line 380
    :cond_b8
    const/4 v6, 0x4

    goto :goto_80

    .line 386
    :cond_ba
    const/4 v2, 0x1

    .line 387
    const/4 v6, 0x4

    goto :goto_80

    .line 389
    :cond_bd
    if-ne v3, v0, :cond_80

    .line 390
    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    if-lt v8, v4, :cond_80

    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getCount()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    if-ge v8, v9, :cond_80

    .line 391
    iget v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightExpanded:I

    goto :goto_80
.end method

.method private dragView(II)V
    .registers 8
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const/4 v4, 0x0

    .line 505
    const-string v1, "MenuReorder"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DragView "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 508
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightHalf:I

    sub-int v2, p2, v2

    iget v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mActionBarHeight:I

    add-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 509
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 511
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_55

    .line 512
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    .line 513
    .local v0, "width":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getHeight()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    if-le p2, v1, :cond_56

    .line 514
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 521
    .end local v0    # "width":I
    :cond_55
    :goto_55
    return-void

    .line 515
    .restart local v0    # "width":I
    :cond_56
    if-lez v0, :cond_63

    div-int/lit8 v1, v0, 0x4

    if-le p1, v1, :cond_63

    .line 516
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    goto :goto_55

    .line 518
    :cond_63
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    goto :goto_55
.end method

.method private getItemForPosition(II)I
    .registers 7
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 283
    iget v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPointY:I

    sub-int v2, p2, v2

    iget v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightNormal:I

    div-int/lit8 v3, v3, 0x5

    sub-int v0, v2, v3

    .line 284
    .local v0, "adjustedy":I
    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->myPointToPosition(II)I

    move-result v1

    .line 285
    .local v1, "pos":I
    if-ltz v1, :cond_17

    .line 286
    iget v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mSrcDragPos:I

    if-gt v1, v2, :cond_16

    .line 287
    add-int/lit8 v1, v1, 0x1

    .line 294
    :cond_16
    :goto_16
    return v1

    .line 289
    :cond_17
    if-gez v0, :cond_16

    .line 292
    const/4 v1, 0x0

    goto :goto_16
.end method

.method private initAdapter(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 127
    new-instance v0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    invoke-direct {v0, p0, p1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;-><init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mAdapter:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    .line 128
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mAdapter:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 129
    return-void
.end method

.method private initialize(Landroid/content/Context;Z)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "enableTabMenu"    # Z

    .prologue
    .line 109
    iput-object p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mContext:Landroid/content/Context;

    .line 110
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTouchSlop:I

    .line 111
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTempRect:Landroid/graphics/Rect;

    .line 112
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 113
    .local v0, "res":Landroid/content/res/Resources;
    const v1, 0x7f0c0011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightNormal:I

    .line 114
    iget v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightNormal:I

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightHalf:I

    .line 115
    iget v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightNormal:I

    mul-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightExpanded:I

    .line 116
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mContext:Landroid/content/Context;

    const-string v2, "music_player_pref"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mPreference:Landroid/content/SharedPreferences;

    .line 117
    iput-boolean p2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    .line 119
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->setDropListener(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;)V

    .line 120
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mRemoveListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->setRemoveListener(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;)V

    .line 122
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->initAdapter(Landroid/content/Context;)V

    .line 123
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mOnClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 124
    return-void
.end method

.method private myPointToPosition(II)I
    .registers 8
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 262
    if-gez p2, :cond_e

    .line 265
    iget v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightNormal:I

    add-int/2addr v4, p2

    invoke-direct {p0, p1, v4}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->myPointToPosition(II)I

    move-result v3

    .line 266
    .local v3, "pos":I
    if-lez v3, :cond_e

    .line 267
    add-int/lit8 v4, v3, -0x1

    .line 279
    .end local v3    # "pos":I
    :goto_d
    return v4

    .line 271
    :cond_e
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildCount()I

    move-result v1

    .line 272
    .local v1, "count":I
    add-int/lit8 v2, v1, -0x1

    .local v2, "i":I
    :goto_14
    if-ltz v2, :cond_30

    .line 273
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 274
    .local v0, "child":Landroid/view/View;
    iget-object v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v4}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    .line 275
    iget-object v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v4, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 276
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v4

    add-int/2addr v4, v2

    goto :goto_d

    .line 272
    :cond_2d
    add-int/lit8 v2, v2, -0x1

    goto :goto_14

    .line 279
    .end local v0    # "child":Landroid/view/View;
    :cond_30
    const/4 v4, -0x1

    goto :goto_d
.end method

.method private savePreference(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 619
    const-string v1, "MenuReorder"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreference key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mPreference:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 621
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 622
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_38

    .line 623
    const-string v1, "MenuReorder"

    const-string v2, "Failed to write file for string type!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    :cond_38
    return-void
.end method

.method private savePreference(Ljava/lang/String;Z)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .prologue
    .line 610
    const-string v1, "MenuReorder"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreference key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mPreference:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 612
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 613
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_38

    .line 614
    const-string v1, "MenuReorder"

    const-string v2, "Failed to write file for boolean type!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    :cond_38
    return-void
.end method

.method private setDropListener(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;)V
    .registers 2
    .param p1, "l"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    .prologue
    .line 585
    iput-object p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    .line 586
    return-void
.end method

.method private setRemoveListener(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;)V
    .registers 2
    .param p1, "l"    # Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;

    .prologue
    .line 594
    iput-object p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mRemoveListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;

    .line 595
    return-void
.end method

.method private startDragging(Landroid/graphics/Bitmap;II)V
    .registers 11
    .param p1, "bm"    # Landroid/graphics/Bitmap;
    .param p2, "x"    # I
    .param p3, "y"    # I

    .prologue
    const/4 v6, -0x2

    const/4 v5, 0x0

    .line 470
    const-string v2, "MenuReorder"

    const-string v3, "StartDragging"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->stopDragging()V

    .line 473
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v2}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    .line 474
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x33

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 475
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 476
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightHalf:I

    sub-int v3, p3, v3

    iget v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mActionBarHeight:I

    add-int/2addr v3, v4

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 478
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 479
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 480
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x398

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 485
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v3, -0x3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 486
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 488
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 489
    .local v0, "context":Landroid/content/Context;
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 494
    .local v1, "v":Landroid/widget/ImageView;
    invoke-virtual {v1, v5, v5, v5, v5}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 495
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 496
    const/16 v2, 0xaa

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageAlpha(I)V

    .line 497
    iput-object p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    .line 499
    const-string v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    iput-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowManager:Landroid/view/WindowManager;

    .line 500
    iget-object v2, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v2, v1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    iput-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    .line 502
    return-void
.end method

.method private stopDragging()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 524
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    if-eqz v1, :cond_24

    .line 525
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 526
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 528
    .local v0, "wm":Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 529
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 530
    iput-object v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    .line 532
    .end local v0    # "wm":Landroid/view/WindowManager;
    :cond_24
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2f

    .line 533
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 534
    iput-object v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    .line 536
    :cond_2f
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_39

    .line 537
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 539
    :cond_39
    return-void
.end method

.method private unExpandViews(Z)V
    .registers 9
    .param p1, "deletion"    # Z

    .prologue
    const/4 v6, 0x0

    .line 310
    const/4 v0, 0x0

    .line 311
    .local v0, "i":I
    :goto_2
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 312
    .local v3, "v":Landroid/view/View;
    if-nez v3, :cond_2a

    .line 313
    if-eqz p1, :cond_20

    .line 314
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v2

    .line 315
    .local v2, "position":I
    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v4

    .line 316
    .local v4, "y":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 317
    invoke-virtual {p0, v2, v4}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->setSelectionFromTop(II)V

    .line 320
    .end local v2    # "position":I
    .end local v4    # "y":I
    :cond_20
    :try_start_20
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->layoutChildren()V

    .line 321
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;
    :try_end_26
    .catch Ljava/lang/IllegalStateException; {:try_start_20 .. :try_end_26} :catch_3b

    move-result-object v3

    .line 325
    :goto_27
    if-nez v3, :cond_2a

    .line 326
    return-void

    .line 329
    :cond_2a
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 330
    .local v1, "params":Landroid/view/ViewGroup$LayoutParams;
    iget v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mItemHeightNormal:I

    iput v5, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 331
    invoke-virtual {v3, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 310
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 323
    .end local v1    # "params":Landroid/view/ViewGroup$LayoutParams;
    :catch_3b
    move-exception v5

    goto :goto_27
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 14
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v8, 0x1

    .line 217
    const-string v9, "MenuReorder"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onInterceptTouchEvent "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 220
    .local v0, "a":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    .line 221
    .local v1, "ab":Landroid/app/ActionBar;
    invoke-virtual {v1}, Landroid/app/ActionBar;->getHeight()I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mActionBarHeight:I

    .line 223
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v9

    packed-switch v9, :pswitch_data_a0

    .line 258
    :cond_30
    :goto_30
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/MusicListView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v8

    :goto_34
    return v8

    .line 225
    :pswitch_35
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v9

    float-to-int v6, v9

    .line 226
    .local v6, "x":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    float-to-int v7, v9

    .line 227
    .local v7, "y":I
    invoke-virtual {p0, v6, v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->pointToPosition(II)I

    move-result v4

    .line 228
    .local v4, "itemnum":I
    const/4 v9, -0x1

    if-eq v4, v9, :cond_30

    .line 231
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v9

    sub-int v9, v4, v9

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 232
    .local v3, "item":Landroid/view/ViewGroup;
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getTop()I

    move-result v9

    sub-int v9, v7, v9

    iput v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPointY:I

    .line 237
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getRight()I

    move-result v9

    add-int/lit16 v9, v9, -0x8a

    if-le v6, v9, :cond_9c

    .line 238
    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->setDrawingCacheEnabled(Z)V

    .line 239
    invoke-virtual {v3}, Landroid/view/ViewGroup;->destroyDrawingCache()V

    .line 244
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-static {v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 245
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    invoke-direct {p0, v2, v6, v7}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->startDragging(Landroid/graphics/Bitmap;II)V

    .line 246
    iput v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    .line 247
    iget v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    iput v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mSrcDragPos:I

    .line 248
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getHeight()I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    .line 249
    iget v5, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTouchSlop:I

    .line 250
    .local v5, "touchSlop":I
    sub-int v9, v7, v5

    iget v10, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    div-int/lit8 v10, v10, 0x3

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mUpperBound:I

    .line 251
    add-int v9, v7, v5

    iget v10, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    mul-int/lit8 v10, v10, 0x2

    div-int/lit8 v10, v10, 0x3

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mLowerBound:I

    goto :goto_34

    .line 254
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "touchSlop":I
    :cond_9c
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->stopDragging()V

    goto :goto_30

    .line 223
    :pswitch_data_a0
    .packed-switch 0x0
        :pswitch_35
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v5, 0x1

    .line 403
    const-string v6, "MenuReorder"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onTouchEvent 1"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;

    if-nez v6, :cond_21

    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    if-eqz v6, :cond_10e

    :cond_21
    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    if-eqz v6, :cond_10e

    .line 406
    const-string v6, "MenuReorder"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onTouchEvent 2"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 409
    .local v0, "action":I
    packed-switch v0, :pswitch_data_114

    .line 466
    .end local v0    # "action":I
    :cond_44
    :goto_44
    return v5

    .line 412
    .restart local v0    # "action":I
    :pswitch_45
    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragView:Landroid/widget/ImageView;

    iget-object v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 413
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->stopDragging()V

    .line 414
    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    if-eqz v6, :cond_68

    iget v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    if-ltz v6, :cond_68

    iget v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getCount()I

    move-result v7

    if-ge v6, v7, :cond_68

    .line 415
    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    iget v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mSrcDragPos:I

    iget v8, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    invoke-interface {v6, v7, v8}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;->drop(II)V

    .line 417
    :cond_68
    invoke-direct {p0, v5}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->unExpandViews(Z)V

    goto :goto_44

    .line 421
    :pswitch_6c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    float-to-int v3, v6

    .line 422
    .local v3, "x":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    float-to-int v4, v6

    .line 423
    .local v4, "y":I
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->dragView(II)V

    .line 425
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getItemForPosition(II)I

    move-result v1

    .line 426
    .local v1, "itemnum":I
    const-string v6, "MenuReorder"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "X : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " Y : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "ItemNum : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    if-ltz v1, :cond_44

    .line 429
    if-eqz v0, :cond_ad

    iget v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    if-eq v1, v6, :cond_bd

    .line 430
    :cond_ad
    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;

    if-eqz v6, :cond_b8

    .line 431
    iget-object v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;

    iget v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    invoke-interface {v6, v7, v1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;->drag(II)V

    .line 433
    :cond_b8
    iput v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragPos:I

    .line 434
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->doExpansion()V

    .line 436
    :cond_bd
    const/4 v2, 0x0

    .line 437
    .local v2, "speed":I
    invoke-direct {p0, v4}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->adjustScrollBounds(I)V

    .line 438
    iget v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mLowerBound:I

    if-le v4, v6, :cond_e9

    .line 440
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getLastVisiblePosition()I

    move-result v6

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getCount()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ge v6, v7, :cond_e7

    .line 441
    iget v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mHeight:I

    iget v7, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mLowerBound:I

    add-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    if-le v4, v6, :cond_e5

    const/16 v2, 0x10

    .line 458
    :cond_dc
    :goto_dc
    if-eqz v2, :cond_44

    .line 459
    const/16 v6, 0x1e

    invoke-virtual {p0, v2, v6}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->smoothScrollBy(II)V

    goto/16 :goto_44

    .line 441
    :cond_e5
    const/4 v2, 0x4

    goto :goto_dc

    .line 443
    :cond_e7
    const/4 v2, 0x1

    goto :goto_dc

    .line 445
    :cond_e9
    iget v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mUpperBound:I

    if-ge v4, v6, :cond_dc

    .line 447
    iget v6, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mUpperBound:I

    div-int/lit8 v6, v6, 0x2

    if-ge v4, v6, :cond_10c

    const/16 v2, -0x10

    .line 448
    :goto_f5
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v6

    if-nez v6, :cond_dc

    const/4 v6, 0x0

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getPaddingTop()I

    move-result v7

    if-lt v6, v7, :cond_dc

    .line 455
    const/4 v2, 0x0

    goto :goto_dc

    .line 447
    :cond_10c
    const/4 v2, -0x4

    goto :goto_f5

    .line 466
    .end local v0    # "action":I
    .end local v1    # "itemnum":I
    .end local v2    # "speed":I
    .end local v3    # "x":I
    .end local v4    # "y":I
    :cond_10e
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/MusicListView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v5

    goto/16 :goto_44

    .line 409
    :pswitch_data_114
    .packed-switch 0x0
        :pswitch_6c
        :pswitch_45
        :pswitch_6c
        :pswitch_45
    .end packed-switch
.end method

.method protected removePlaylistItem(I)V
    .registers 4
    .param p1, "which"    # I

    .prologue
    .line 574
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getFirstVisiblePosition()I

    move-result v1

    sub-int v1, p1, v1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 576
    .local v0, "v":Landroid/view/View;
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 577
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->invalidateViews()V

    .line 578
    return-void
.end method

.method public saveActiveMenu()V
    .registers 14

    .prologue
    .line 152
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getCount()I

    move-result v0

    .line 153
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_47

    .line 154
    iget-object v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mAdapter:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    invoke-static {v9}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->access$000(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;)Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget v8, v9, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    .line 155
    .local v8, "type":I
    iget-boolean v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    if-eqz v9, :cond_2d

    .line 156
    invoke-static {v8}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabPrefValue(I)Ljava/lang/String;

    move-result-object v3

    .line 161
    .local v3, "pref":Ljava/lang/String;
    :goto_1d
    invoke-static {v8}, Lcom/samsung/musicplus/util/ListUtils;->isFixedList(I)Z

    move-result v9

    if-nez v9, :cond_2a

    int-to-long v9, v8

    const-wide/16 v11, -0xb

    cmp-long v9, v9, v11

    if-nez v9, :cond_33

    .line 153
    :cond_2a
    :goto_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 158
    .end local v3    # "pref":Ljava/lang/String;
    :cond_2d
    int-to-long v9, v8

    invoke-static {v9, v10}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlayListPrefValue(J)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "pref":Ljava/lang/String;
    goto :goto_1d

    .line 165
    :cond_33
    iget-object v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mAdapter:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    invoke-static {v9}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->access$100(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;)Ljava/util/HashMap;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    invoke-direct {p0, v3, v9}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->savePreference(Ljava/lang/String;Z)V

    goto :goto_2a

    .line 170
    .end local v3    # "pref":Ljava/lang/String;
    .end local v8    # "type":I
    :cond_47
    iget-boolean v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    if-eqz v9, :cond_93

    .line 171
    iget-object v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mPreference:Landroid/content/SharedPreferences;

    const-string v10, "tab_menu_list_order"

    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabOrder()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 177
    .local v6, "setting":Ljava/lang/String;
    :goto_57
    new-instance v7, Ljava/util/StringTokenizer;

    const-string v9, "|"

    invoke-direct {v7, v6, v9}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    .local v7, "strToken":Ljava/util/StringTokenizer;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 181
    .local v5, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 182
    .local v2, "position":I
    :goto_64
    invoke-virtual {v7}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v9

    if-eqz v9, :cond_9e

    .line 183
    invoke-virtual {v7}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 184
    .local v4, "savedList":I
    invoke-static {v4}, Lcom/samsung/musicplus/util/ListUtils;->isFixedList(I)Z

    move-result v9

    if-nez v9, :cond_82

    invoke-direct {p0, v2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->checkActiveMenu(I)Z

    move-result v9

    if-eqz v9, :cond_90

    .line 185
    :cond_82
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 186
    invoke-virtual {v7}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v9

    if-eqz v9, :cond_90

    .line 187
    const-string v9, "|"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 190
    :cond_90
    add-int/lit8 v2, v2, 0x1

    goto :goto_64

    .line 174
    .end local v2    # "position":I
    .end local v4    # "savedList":I
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v6    # "setting":Ljava/lang/String;
    .end local v7    # "strToken":Ljava/util/StringTokenizer;
    :cond_93
    iget-object v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mPreference:Landroid/content/SharedPreferences;

    const-string v10, "playlist_menu_list_order"

    const-string v11, "-11|-12|-13|-14"

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .restart local v6    # "setting":Ljava/lang/String;
    goto :goto_57

    .line 192
    .restart local v2    # "position":I
    .restart local v5    # "sb":Ljava/lang/StringBuilder;
    .restart local v7    # "strToken":Ljava/util/StringTokenizer;
    :cond_9e
    iget-boolean v9, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    if-eqz v9, :cond_ac

    .line 193
    const-string v9, "tab_menu_list"

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v9, v10}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->savePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    :goto_ab
    return-void

    .line 195
    :cond_ac
    const-string v9, "playlist_menu_list"

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v9, v10}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->savePreference(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_ab
.end method

.method public saveReorderMenu()V
    .registers 7

    .prologue
    .line 132
    invoke-virtual {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v4

    check-cast v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;

    invoke-virtual {v4}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$MyMusicMenuReorderAdapter;->getArrayList()Ljava/util/ArrayList;

    move-result-object v0

    .line 134
    .local v0, "arrayList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;>;"
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 135
    .local v3, "temp":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 136
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_14
    if-ge v2, v1, :cond_29

    .line 137
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;

    iget v4, v4, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$ViewItem;->type:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 138
    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 141
    :cond_29
    iget-boolean v4, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mTabMenuReorder:Z

    if-eqz v4, :cond_37

    .line 142
    const-string v4, "tab_menu_list_order"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v5}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->savePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    :goto_36
    return-void

    .line 144
    :cond_37
    const-string v4, "playlist_menu_list_order"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v5}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->savePreference(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_36
.end method

.method public unregisterDragListener()V
    .registers 2

    .prologue
    .line 581
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDragListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DragListener;

    .line 582
    return-void
.end method

.method public unregisterDropListener()V
    .registers 2

    .prologue
    .line 589
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->mDropListener:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$DropListener;

    .line 591
    return-void
.end method
