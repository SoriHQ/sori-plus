.class public Lcom/samsung/musicplus/widget/list/ReorderListView;
.super Lcom/samsung/musicplus/widget/list/MusicListView;
.source "ReorderListView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;,
        Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;
    }
.end annotation


# static fields
.field private static final CLASSNAME:Ljava/lang/String;

.field private static final MOVE_LOG:Z


# instance fields
.field private mActionBarHeight:I

.field private mDragBitmap:Landroid/graphics/Bitmap;

.field private mDragListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;

.field private mDragPointY:I

.field private mDragPos:I

.field private mDragView:Landroid/widget/ImageView;

.field private mDropListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;

.field private mHeight:I

.field private mItemHeightExpanded:I

.field private mItemHeightHalf:I

.field private mItemHeightNormal:I

.field private mLowerBound:I

.field private mSrcDragPos:I

.field private final mTempRect:Landroid/graphics/Rect;

.field private mTouchSlop:I

.field private mTrashcan:Landroid/graphics/drawable/Drawable;

.field private mUpperBound:I

.field private mWindowManager:Landroid/view/WindowManager;

.field private mWindowParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 43
    const-class v0, Lcom/samsung/musicplus/widget/list/ReorderListView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/widget/list/ReorderListView;->CLASSNAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 98
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/MusicListView;-><init>(Landroid/content/Context;)V

    .line 76
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTempRect:Landroid/graphics/Rect;

    .line 99
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/ReorderListView;->initListView(Landroid/content/Context;)V

    .line 100
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 103
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/list/MusicListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 76
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTempRect:Landroid/graphics/Rect;

    .line 104
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/ReorderListView;->initListView(Landroid/content/Context;)V

    .line 105
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 108
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/MusicListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 76
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTempRect:Landroid/graphics/Rect;

    .line 109
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/ReorderListView;->initListView(Landroid/content/Context;)V

    .line 110
    return-void
.end method

.method private adjustScrollBounds(I)V
    .registers 3
    .param p1, "y"    # I

    .prologue
    .line 227
    iget v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    div-int/lit8 v0, v0, 0x3

    if-lt p1, v0, :cond_c

    .line 228
    iget v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    div-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mUpperBound:I

    .line 230
    :cond_c
    iget v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x3

    if-gt p1, v0, :cond_1c

    .line 231
    iget v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mLowerBound:I

    .line 233
    :cond_1c
    return-void
.end method

.method private doExpansion()V
    .registers 13

    .prologue
    const/4 v11, 0x0

    .line 288
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getFirstVisiblePosition()I

    move-result v9

    sub-int v0, v8, v9

    .line 289
    .local v0, "childnum":I
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    iget v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mSrcDragPos:I

    if-le v8, v9, :cond_11

    .line 290
    add-int/lit8 v0, v0, 0x1

    .line 292
    :cond_11
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getHeaderViewsCount()I

    move-result v4

    .line 293
    .local v4, "numheaders":I
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mSrcDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getFirstVisiblePosition()I

    move-result v9

    sub-int/2addr v8, v9

    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 294
    .local v1, "first":Landroid/view/View;
    sget-object v8, Lcom/samsung/musicplus/widget/list/ReorderListView;->CLASSNAME:Ljava/lang/String;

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

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    const/4 v3, 0x0

    .line 297
    .local v3, "i":I
    :goto_4d
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 298
    .local v7, "vv":Landroid/view/View;
    if-nez v7, :cond_54

    .line 347
    return-void

    .line 302
    :cond_54
    iget v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightNormal:I

    .line 303
    .local v2, "height":I
    const/4 v6, 0x0

    .line 304
    .local v6, "visibility":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getLastVisiblePosition()I

    move-result v8

    if-ne v3, v8, :cond_89

    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mSrcDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getLastVisiblePosition()I

    move-result v9

    if-ne v8, v9, :cond_89

    .line 306
    const/4 v2, 0x1

    .line 307
    const/4 v6, 0x4

    .line 337
    :cond_67
    :goto_67
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getCount()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    if-ne v8, v9, :cond_7a

    if-ne v3, v0, :cond_7a

    .line 338
    iget v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightExpanded:I

    .line 339
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightNormal:I

    invoke-virtual {v7, v11, v11, v11, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 342
    :cond_7a
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 343
    .local v5, "params":Landroid/view/ViewGroup$LayoutParams;
    iput v2, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 344
    invoke-virtual {v7, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    invoke-virtual {v7, v6}, Landroid/view/View;->setVisibility(I)V

    .line 296
    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    .line 308
    .end local v5    # "params":Landroid/view/ViewGroup$LayoutParams;
    :cond_89
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    if-ge v8, v4, :cond_9a

    if-ne v3, v4, :cond_9a

    .line 311
    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_97

    .line 312
    const/4 v6, 0x4

    goto :goto_67

    .line 315
    :cond_97
    iget v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightExpanded:I

    goto :goto_67

    .line 317
    :cond_9a
    invoke-virtual {v7, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b7

    .line 319
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    iget v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mSrcDragPos:I

    if-eq v8, v9, :cond_b2

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getPositionForView(Landroid/view/View;)I

    move-result v8

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getCount()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    if-ne v8, v9, :cond_b4

    .line 321
    :cond_b2
    const/4 v6, 0x4

    goto :goto_67

    .line 328
    :cond_b4
    const/4 v2, 0x1

    .line 329
    const/4 v6, 0x4

    goto :goto_67

    .line 331
    :cond_b7
    if-ne v3, v0, :cond_67

    .line 332
    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    if-lt v8, v4, :cond_67

    iget v8, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getCount()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    if-ge v8, v9, :cond_67

    .line 333
    iget v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightExpanded:I

    goto :goto_67
.end method

.method private dragView(II)V
    .registers 8
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const/4 v4, 0x0

    .line 458
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 459
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightHalf:I

    sub-int v2, p2, v2

    iget v3, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mActionBarHeight:I

    add-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 460
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_33

    .line 463
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    .line 464
    .local v0, "width":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getHeight()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    if-le p2, v1, :cond_34

    .line 465
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 472
    .end local v0    # "width":I
    :cond_33
    :goto_33
    return-void

    .line 466
    .restart local v0    # "width":I
    :cond_34
    if-lez v0, :cond_41

    div-int/lit8 v1, v0, 0x4

    if-le p1, v1, :cond_41

    .line 467
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    goto :goto_33

    .line 469
    :cond_41
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    goto :goto_33
.end method

.method private getItemForPosition(II)I
    .registers 7
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 209
    iget v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPointY:I

    sub-int v2, p2, v2

    iget v3, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightHalf:I

    sub-int v0, v2, v3

    .line 210
    .local v0, "adjustedy":I
    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->myPointToPosition(II)I

    move-result v1

    .line 211
    .local v1, "pos":I
    if-ltz v1, :cond_15

    .line 212
    iget v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mSrcDragPos:I

    if-gt v1, v2, :cond_14

    .line 213
    add-int/lit8 v1, v1, 0x1

    .line 220
    :cond_14
    :goto_14
    return v1

    .line 215
    :cond_15
    if-gez v0, :cond_14

    .line 218
    const/4 v1, 0x0

    goto :goto_14
.end method

.method private initListView(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 113
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTouchSlop:I

    .line 114
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 115
    .local v0, "res":Landroid/content/res/Resources;
    const v1, 0x7f0c0010

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightNormal:I

    .line 116
    iget v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightNormal:I

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightHalf:I

    .line 117
    iget v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightNormal:I

    mul-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightExpanded:I

    .line 118
    return-void
.end method

.method private myPointToPosition(II)I
    .registers 9
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 183
    if-gez p2, :cond_e

    .line 186
    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightNormal:I

    add-int/2addr v5, p2

    invoke-direct {p0, p1, v5}, Lcom/samsung/musicplus/widget/list/ReorderListView;->myPointToPosition(II)I

    move-result v4

    .line 187
    .local v4, "pos":I
    if-lez v4, :cond_e

    .line 188
    add-int/lit8 v5, v4, -0x1

    .line 201
    .end local v4    # "pos":I
    :goto_d
    return v5

    .line 192
    :cond_e
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTempRect:Landroid/graphics/Rect;

    .line 193
    .local v2, "frame":Landroid/graphics/Rect;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildCount()I

    move-result v1

    .line 194
    .local v1, "count":I
    add-int/lit8 v3, v1, -0x1

    .local v3, "i":I
    :goto_16
    if-ltz v3, :cond_2e

    .line 195
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 196
    .local v0, "child":Landroid/view/View;
    invoke-virtual {v0, v2}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    .line 197
    invoke-virtual {v2, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v5

    if-eqz v5, :cond_2b

    .line 198
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getFirstVisiblePosition()I

    move-result v5

    add-int/2addr v5, v3

    goto :goto_d

    .line 194
    :cond_2b
    add-int/lit8 v3, v3, -0x1

    goto :goto_16

    .line 201
    .end local v0    # "child":Landroid/view/View;
    :cond_2e
    const/4 v5, -0x1

    goto :goto_d
.end method

.method private startDragging(Landroid/graphics/Bitmap;II)V
    .registers 11
    .param p1, "bm"    # Landroid/graphics/Bitmap;
    .param p2, "x"    # I
    .param p3, "y"    # I

    .prologue
    const/4 v6, -0x2

    const/4 v5, 0x0

    .line 419
    sget-object v2, Lcom/samsung/musicplus/widget/list/ReorderListView;->CLASSNAME:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "startDragging x: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " y:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->stopDragging()V

    .line 422
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v2}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    .line 423
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x33

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 424
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 425
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightHalf:I

    sub-int v3, p3, v3

    iget v4, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mActionBarHeight:I

    add-int/2addr v3, v4

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 427
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 428
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 429
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x398

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 434
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v3, -0x3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 435
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 437
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 438
    .local v0, "context":Landroid/content/Context;
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 443
    .local v1, "v":Landroid/widget/ImageView;
    invoke-virtual {v1, v5, v5, v5, v5}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 444
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 445
    const/16 v2, 0xaa

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageAlpha(I)V

    .line 446
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    .line 448
    const-string v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    iput-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowManager:Landroid/view/WindowManager;

    .line 449
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v2, v1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    iput-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    .line 451
    return-void
.end method

.method private stopDragging()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 484
    sget-object v1, Lcom/samsung/musicplus/widget/list/ReorderListView;->CLASSNAME:Ljava/lang/String;

    const-string v2, "stopDragging"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    if-eqz v1, :cond_2b

    .line 486
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 487
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 489
    .local v0, "wm":Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 490
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 491
    iput-object v3, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    .line 493
    .end local v0    # "wm":Landroid/view/WindowManager;
    :cond_2b
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_36

    .line 494
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 495
    iput-object v3, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragBitmap:Landroid/graphics/Bitmap;

    .line 497
    :cond_36
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_40

    .line 498
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 500
    :cond_40
    return-void
.end method

.method private unExpandViews(Z)V
    .registers 11
    .param p1, "deletion"    # Z

    .prologue
    const/4 v8, 0x0

    .line 239
    const/4 v0, 0x0

    .line 240
    .local v0, "i":I
    :goto_2
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 241
    .local v3, "v":Landroid/view/View;
    sget-object v5, Lcom/samsung/musicplus/widget/list/ReorderListView;->CLASSNAME:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "unExpandViews getChildAt("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "):"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    if-nez v3, :cond_74

    .line 243
    if-eqz p1, :cond_49

    .line 245
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getFirstVisiblePosition()I

    move-result v2

    .line 246
    .local v2, "position":I
    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_37

    .line 268
    .end local v2    # "position":I
    :cond_36
    return-void

    .line 249
    .restart local v2    # "position":I
    :cond_37
    invoke-virtual {p0, v8}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v4

    .line 250
    .local v4, "y":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/widget/list/ReorderListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 251
    invoke-virtual {p0, v2, v4}, Lcom/samsung/musicplus/widget/list/ReorderListView;->setSelectionFromTop(II)V

    .line 256
    .end local v2    # "position":I
    .end local v4    # "y":I
    :cond_49
    :try_start_49
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->layoutChildren()V

    .line 257
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 258
    sget-object v5, Lcom/samsung/musicplus/widget/list/ReorderListView;->CLASSNAME:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "unExpandViews after layoutChildren() getChildAt("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "):"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_72
    .catch Ljava/lang/IllegalStateException; {:try_start_49 .. :try_end_72} :catch_86

    .line 267
    :goto_72
    if-eqz v3, :cond_36

    .line 271
    :cond_74
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 272
    .local v1, "params":Landroid/view/ViewGroup$LayoutParams;
    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mItemHeightNormal:I

    iput v5, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 273
    invoke-virtual {v3, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 239
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 260
    .end local v1    # "params":Landroid/view/ViewGroup$LayoutParams;
    :catch_86
    move-exception v5

    goto :goto_72
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 14
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v8, 0x1

    .line 124
    iget-object v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;

    if-nez v9, :cond_9

    iget-object v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDropListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;

    if-eqz v9, :cond_22

    .line 129
    :cond_9
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 130
    .local v0, "a":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    .line 131
    .local v1, "ab":Landroid/app/ActionBar;
    if-eqz v1, :cond_1b

    .line 132
    invoke-virtual {v1}, Landroid/app/ActionBar;->getHeight()I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mActionBarHeight:I

    .line 135
    :cond_1b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v9

    packed-switch v9, :pswitch_data_b0

    .line 172
    .end local v0    # "a":Landroid/app/Activity;
    .end local v1    # "ab":Landroid/app/ActionBar;
    :cond_22
    :goto_22
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/MusicListView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v8

    :goto_26
    return v8

    .line 137
    .restart local v0    # "a":Landroid/app/Activity;
    .restart local v1    # "ab":Landroid/app/ActionBar;
    :pswitch_27
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->removeDragView()V

    .line 138
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v9

    float-to-int v6, v9

    .line 139
    .local v6, "x":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    float-to-int v7, v9

    .line 140
    .local v7, "y":I
    invoke-virtual {p0, v6, v7}, Lcom/samsung/musicplus/widget/list/ReorderListView;->pointToPosition(II)I

    move-result v4

    .line 141
    .local v4, "itemnum":I
    sget-object v9, Lcom/samsung/musicplus/widget/list/ReorderListView;->CLASSNAME:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onInterceptTouchEvent itemnum:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    const/4 v9, -0x1

    if-eq v4, v9, :cond_22

    .line 145
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getFirstVisiblePosition()I

    move-result v9

    sub-int v9, v4, v9

    invoke-virtual {p0, v9}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 146
    .local v3, "item":Landroid/view/ViewGroup;
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getTop()I

    move-result v9

    sub-int v9, v7, v9

    iput v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPointY:I

    .line 151
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getRight()I

    move-result v9

    add-int/lit16 v9, v9, -0x8a

    if-le v6, v9, :cond_aa

    .line 152
    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->setDrawingCacheEnabled(Z)V

    .line 153
    invoke-virtual {v3}, Landroid/view/ViewGroup;->destroyDrawingCache()V

    .line 158
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-static {v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 159
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    invoke-direct {p0, v2, v6, v7}, Lcom/samsung/musicplus/widget/list/ReorderListView;->startDragging(Landroid/graphics/Bitmap;II)V

    .line 160
    iput v4, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    .line 161
    iget v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    iput v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mSrcDragPos:I

    .line 162
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getHeight()I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    .line 163
    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTouchSlop:I

    .line 164
    .local v5, "touchSlop":I
    sub-int v9, v7, v5

    iget v10, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    div-int/lit8 v10, v10, 0x3

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mUpperBound:I

    .line 165
    add-int v9, v7, v5

    iget v10, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    mul-int/lit8 v10, v10, 0x2

    div-int/lit8 v10, v10, 0x3

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    iput v9, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mLowerBound:I

    goto/16 :goto_26

    .line 168
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "touchSlop":I
    :cond_aa
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->stopDragging()V

    goto/16 :goto_22

    .line 135
    nop

    :pswitch_data_b0
    .packed-switch 0x0
        :pswitch_27
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 354
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;

    if-nez v5, :cond_8

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDropListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;

    if-eqz v5, :cond_ac

    :cond_8
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    if-eqz v5, :cond_ac

    .line 355
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 359
    .local v0, "action":I
    packed-switch v0, :pswitch_data_b2

    .line 413
    :cond_13
    :goto_13
    const/4 v5, 0x1

    .line 415
    .end local v0    # "action":I
    :goto_14
    return v5

    .line 362
    .restart local v0    # "action":I
    :pswitch_15
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDropListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;

    if-eqz v5, :cond_2f

    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    if-ltz v5, :cond_2f

    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getCount()I

    move-result v6

    if-ge v5, v6, :cond_2f

    .line 363
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDropListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;

    iget v6, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mSrcDragPos:I

    iget v7, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    invoke-interface {v5, v6, v7}, Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;->drop(II)V

    goto :goto_13

    .line 367
    :cond_2f
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->removeDragView()V

    goto :goto_13

    .line 372
    :pswitch_33
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    float-to-int v3, v5

    .line 373
    .local v3, "x":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v4, v5

    .line 374
    .local v4, "y":I
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/widget/list/ReorderListView;->dragView(II)V

    .line 376
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getItemForPosition(II)I

    move-result v1

    .line 377
    .local v1, "itemnum":I
    if-ltz v1, :cond_13

    .line 378
    if-eqz v0, :cond_4c

    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    if-eq v1, v5, :cond_5c

    .line 379
    :cond_4c
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;

    if-eqz v5, :cond_57

    .line 380
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;

    iget v6, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    invoke-interface {v5, v6, v1}, Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;->drag(II)V

    .line 382
    :cond_57
    iput v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragPos:I

    .line 383
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->doExpansion()V

    .line 385
    :cond_5c
    const/4 v2, 0x0

    .line 386
    .local v2, "speed":I
    invoke-direct {p0, v4}, Lcom/samsung/musicplus/widget/list/ReorderListView;->adjustScrollBounds(I)V

    .line 387
    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mLowerBound:I

    if-le v4, v5, :cond_87

    .line 389
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getLastVisiblePosition()I

    move-result v5

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getCount()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-ge v5, v6, :cond_85

    .line 390
    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mHeight:I

    iget v6, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mLowerBound:I

    add-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    if-le v4, v5, :cond_83

    const/16 v2, 0x10

    .line 407
    :cond_7b
    :goto_7b
    if-eqz v2, :cond_13

    .line 408
    const/16 v5, 0x1e

    invoke-virtual {p0, v2, v5}, Lcom/samsung/musicplus/widget/list/ReorderListView;->smoothScrollBy(II)V

    goto :goto_13

    .line 390
    :cond_83
    const/4 v2, 0x4

    goto :goto_7b

    .line 392
    :cond_85
    const/4 v2, 0x1

    goto :goto_7b

    .line 394
    :cond_87
    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mUpperBound:I

    if-ge v4, v5, :cond_7b

    .line 396
    iget v5, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mUpperBound:I

    div-int/lit8 v5, v5, 0x2

    if-ge v4, v5, :cond_aa

    const/16 v2, -0x10

    .line 397
    :goto_93
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getFirstVisiblePosition()I

    move-result v5

    if-nez v5, :cond_7b

    const/4 v5, 0x0

    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v5

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->getPaddingTop()I

    move-result v6

    if-lt v5, v6, :cond_7b

    .line 404
    const/4 v2, 0x0

    goto :goto_7b

    .line 396
    :cond_aa
    const/4 v2, -0x4

    goto :goto_93

    .line 415
    .end local v0    # "action":I
    .end local v1    # "itemnum":I
    .end local v2    # "speed":I
    .end local v3    # "x":I
    .end local v4    # "y":I
    :cond_ac
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/list/MusicListView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v5

    goto/16 :goto_14

    .line 359
    :pswitch_data_b2
    .packed-switch 0x0
        :pswitch_33
        :pswitch_15
        :pswitch_33
        :pswitch_15
    .end packed-switch
.end method

.method public removeDragView()V
    .registers 3

    .prologue
    .line 475
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    if-eqz v1, :cond_12

    .line 476
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTempRect:Landroid/graphics/Rect;

    .line 477
    .local v0, "r":Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 478
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/ReorderListView;->stopDragging()V

    .line 479
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/widget/list/ReorderListView;->unExpandViews(Z)V

    .line 481
    .end local v0    # "r":Landroid/graphics/Rect;
    :cond_12
    return-void
.end method

.method public setDragListener(Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;)V
    .registers 2
    .param p1, "l"    # Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;

    .prologue
    .line 507
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDragListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DragListener;

    .line 508
    return-void
.end method

.method public setDropListener(Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;)V
    .registers 2
    .param p1, "l"    # Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;

    .prologue
    .line 511
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mDropListener:Lcom/samsung/musicplus/widget/list/ReorderListView$DropListener;

    .line 512
    return-void
.end method

.method public setTrashcan(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .param p1, "trash"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 503
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/ReorderListView;->mTrashcan:Landroid/graphics/drawable/Drawable;

    .line 504
    return-void
.end method
