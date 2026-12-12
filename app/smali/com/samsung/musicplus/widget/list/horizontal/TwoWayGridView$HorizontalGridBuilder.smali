.class Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;
.super Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;
.source "TwoWayGridView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HorizontalGridBuilder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V
    .registers 3

    .prologue
    .line 2154
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p2, "x1"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;

    .prologue
    .line 2154
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V

    return-void
.end method

.method private adjustForLeftFadingEdge(Landroid/view/View;II)V
    .registers 8
    .param p1, "childInSelectedRow"    # Landroid/view/View;
    .param p2, "leftSelectionPixel"    # I
    .param p3, "rightSelectionPixel"    # I

    .prologue
    .line 3132
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v3

    if-ge v3, p2, :cond_1b

    .line 3135
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int v1, p2, v3

    .line 3139
    .local v1, "spaceToLeft":I
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v3

    sub-int v2, p3, v3

    .line 3140
    .local v2, "spaceToRight":I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 3143
    .local v0, "offset":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 3145
    .end local v0    # "offset":I
    .end local v1    # "spaceToLeft":I
    .end local v2    # "spaceToRight":I
    :cond_1b
    return-void
.end method

.method private adjustForRightFadingEdge(Landroid/view/View;II)V
    .registers 9
    .param p1, "childInSelectedRow"    # Landroid/view/View;
    .param p2, "leftSelectionPixel"    # I
    .param p3, "rightSelectionPixel"    # I

    .prologue
    .line 3104
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v3

    if-le v3, p3, :cond_1c

    .line 3108
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int v1, v3, p2

    .line 3112
    .local v1, "spaceToLeft":I
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v3

    sub-int v2, v3, p3

    .line 3113
    .local v2, "spaceToRight":I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 3116
    .local v0, "offset":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    neg-int v4, v0

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 3118
    .end local v0    # "offset":I
    .end local v1    # "spaceToLeft":I
    .end local v2    # "spaceToRight":I
    :cond_1c
    return-void
.end method

.method private adjustViewsLeftOrRight()V
    .registers 7

    .prologue
    .line 3153
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 3155
    .local v1, "childCount":I
    if-lez v1, :cond_39

    .line 3159
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v3, :cond_3a

    .line 3162
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 3163
    .local v0, "child":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    sub-int v2, v3, v4

    .line 3164
    .local v2, "delta":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-eqz v3, :cond_2e

    .line 3167
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    sub-int/2addr v2, v3

    .line 3169
    :cond_2e
    if-gez v2, :cond_31

    .line 3171
    const/4 v2, 0x0

    .line 3190
    :cond_31
    :goto_31
    if-eqz v2, :cond_39

    .line 3191
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    neg-int v4, v2

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 3194
    .end local v0    # "child":Landroid/view/View;
    .end local v2    # "delta":I
    :cond_39
    return-void

    .line 3175
    :cond_3a
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 3176
    .restart local v0    # "child":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v5

    sub-int v2, v3, v4

    .line 3178
    .restart local v2    # "delta":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v1

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-ge v3, v4, :cond_67

    .line 3181
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    add-int/2addr v2, v3

    .line 3184
    :cond_67
    if-lez v2, :cond_31

    .line 3186
    const/4 v2, 0x0

    goto :goto_31
.end method

.method private correctTooLeft(III)V
    .registers 13
    .param p1, "numRows"    # I
    .param p2, "horizontalSpacing"    # I
    .param p3, "childCount"    # I

    .prologue
    .line 2505
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v7, p3

    add-int/lit8 v4, v7, -0x1

    .line 2506
    .local v4, "lastPosition":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    if-ne v4, v7, :cond_82

    if-lez p3, :cond_82

    .line 2508
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v8, p3, -0x1

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2511
    .local v3, "lastChild":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v5

    .line 2513
    .local v5, "lastRight":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v7

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v8

    sub-int/2addr v7, v8

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->right:I

    sub-int v0, v7, v8

    .line 2517
    .local v0, "end":I
    sub-int v6, v0, v5

    .line 2519
    .local v6, "rightOffset":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2520
    .local v1, "firstChild":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    .line 2524
    .local v2, "firstLeft":I
    if-lez v6, :cond_82

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-gtz v7, :cond_4f

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->left:I

    if-ge v2, v7, :cond_82

    .line 2525
    :cond_4f
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-nez v7, :cond_60

    .line 2527
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->left:I

    sub-int/2addr v7, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 2531
    :cond_60
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v7, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 2532
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-lez v7, :cond_82

    .line 2535
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v8, :cond_76

    const/4 p1, 0x1

    .end local p1    # "numRows":I
    :cond_76
    sub-int/2addr v7, p1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v8

    sub-int/2addr v8, p2

    invoke-direct {p0, v7, v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    .line 2538
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 2542
    .end local v0    # "end":I
    .end local v1    # "firstChild":Landroid/view/View;
    .end local v2    # "firstLeft":I
    .end local v3    # "lastChild":Landroid/view/View;
    .end local v5    # "lastRight":I
    .end local v6    # "rightOffset":I
    :cond_82
    return-void
.end method

.method private correctTooRight(III)V
    .registers 14
    .param p1, "numRows"    # I
    .param p2, "horizontalSpacing"    # I
    .param p3, "childCount"    # I

    .prologue
    .line 2546
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-nez v8, :cond_7f

    if-lez p3, :cond_7f

    .line 2548
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2551
    .local v1, "firstChild":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    .line 2554
    .local v2, "firstLeft":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v7, v8, Landroid/graphics/Rect;->left:I

    .line 2557
    .local v7, "start":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v8}, Landroid/view/View;->getRight()I

    move-result v8

    iget-object v9, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    move-result v9

    sub-int/2addr v8, v9

    iget-object v9, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v9, v9, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->right:I

    sub-int v0, v8, v9

    .line 2561
    .local v0, "end":I
    sub-int v6, v2, v7

    .line 2562
    .local v6, "leftOffset":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v9, p3, -0x1

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2563
    .local v3, "lastChild":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v5

    .line 2564
    .local v5, "lastRight":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v8, p3

    add-int/lit8 v4, v8, -0x1

    .line 2568
    .local v4, "lastPosition":I
    if-lez v6, :cond_7f

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v8, v8, -0x1

    if-lt v4, v8, :cond_4f

    if-le v5, v0, :cond_7f

    .line 2569
    :cond_4f
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v8, v8, -0x1

    if-ne v4, v8, :cond_5d

    .line 2571
    sub-int v8, v5, v0

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 2575
    :cond_5d
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    neg-int v9, v6

    invoke-virtual {v8, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 2576
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v8, v8, -0x1

    if-ge v4, v8, :cond_7f

    .line 2579
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v8, :cond_72

    const/4 p1, 0x1

    .end local p1    # "numRows":I
    :cond_72
    add-int v8, v4, p1

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v9

    add-int/2addr v9, p2

    invoke-direct {p0, v8, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 2582
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 2586
    .end local v0    # "end":I
    .end local v1    # "firstChild":Landroid/view/View;
    .end local v2    # "firstLeft":I
    .end local v3    # "lastChild":Landroid/view/View;
    .end local v4    # "lastPosition":I
    .end local v5    # "lastRight":I
    .end local v6    # "leftOffset":I
    .end local v7    # "start":I
    :cond_7f
    return-void
.end method

.method private determineRows(I)V
    .registers 10
    .param p1, "availableSpace"    # I

    .prologue
    const/4 v7, 0x1

    .line 2923
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v1

    .line 2924
    .local v1, "requestedVerticalSpacing":I
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    .line 2925
    .local v3, "stretchMode":I
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    .line 2926
    .local v0, "requestedRowHeight":I
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 2928
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_59

    .line 2929
    if-lez v0, :cond_52

    .line 2931
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/2addr v5, p1

    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v6

    add-int/2addr v6, v0

    div-int/2addr v5, v6

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2002(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 2942
    :goto_3d
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    if-gtz v4, :cond_4a

    .line 2943
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2002(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 2946
    :cond_4a
    packed-switch v3, :pswitch_data_120

    .line 2954
    const/4 v2, 0x0

    .line 2955
    .local v2, "spaceLeftOver":I
    packed-switch v3, :pswitch_data_126

    .line 2993
    .end local v2    # "spaceLeftOver":I
    :goto_51
    return-void

    .line 2935
    :cond_52
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v5, 0x2

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2002(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_3d

    .line 2939
    :cond_59
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2002(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_3d

    .line 2949
    :pswitch_65
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2102(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 2950
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_51

    .line 2957
    .restart local v2    # "spaceLeftOver":I
    :pswitch_7c
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    mul-int/2addr v4, v0

    sub-int v4, p1, v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    mul-int/2addr v5, v1

    sub-int v2, v4, v5

    .line 2960
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    div-int v5, v2, v5

    add-int/2addr v5, v0

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2102(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 2961
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_51

    .line 2965
    :pswitch_a4
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    mul-int/2addr v4, v0

    sub-int v4, p1, v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    mul-int/2addr v5, v1

    sub-int v2, v4, v5

    .line 2968
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2102(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 2969
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    if-le v4, v7, :cond_d7

    .line 2970
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    div-int v5, v2, v5

    add-int/2addr v5, v1

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto/16 :goto_51

    .line 2973
    :cond_d7
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int v5, v1, v2

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto/16 :goto_51

    .line 2979
    :pswitch_e0
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    mul-int/2addr v4, v0

    sub-int v4, p1, v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    mul-int/2addr v5, v1

    sub-int v2, v4, v5

    .line 2981
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2102(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 2982
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    if-le v4, v7, :cond_113

    .line 2983
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    div-int v5, v2, v5

    add-int/2addr v5, v1

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto/16 :goto_51

    .line 2985
    :cond_113
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    mul-int/lit8 v5, v1, 0x2

    add-int/2addr v5, v2

    div-int/lit8 v5, v5, 0x2

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto/16 :goto_51

    .line 2946
    nop

    :pswitch_data_120
    .packed-switch 0x0
        :pswitch_65
    .end packed-switch

    .line 2955
    :pswitch_data_126
    .packed-switch 0x1
        :pswitch_a4
        :pswitch_7c
        :pswitch_e0
    .end packed-switch
.end method

.method private fillFromBottom(II)Landroid/view/View;
    .registers 6
    .param p1, "lastPosition"    # I
    .param p2, "nextRight"    # I

    .prologue
    .line 2373
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 2374
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 2376
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    sub-int v0, v1, p1

    .line 2377
    .local v0, "invertedPosition":I
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v2

    rem-int v2, v0, v2

    sub-int v2, v0, v2

    sub-int p1, v1, v2

    .line 2379
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    move-result-object v1

    return-object v1
.end method

.method private fillFromSelection(III)Landroid/view/View;
    .registers 18
    .param p1, "selectedLeft"    # I
    .param p2, "childrenLeft"    # I
    .param p3, "childrenRight"    # I

    .prologue
    .line 3007
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v12}, Landroid/view/View;->getHorizontalFadingEdgeLength()I

    move-result v3

    .line 3008
    .local v3, "fadingEdgeLength":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v11, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 3009
    .local v11, "selectedPosition":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v12}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v7

    .line 3010
    .local v7, "numRows":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v12}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    .line 3013
    .local v4, "horizontalSpacing":I
    const/4 v1, -0x1

    .line 3015
    .local v1, "columnEnd":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v12, :cond_67

    .line 3016
    rem-int v12, v11, v7

    sub-int v2, v11, v12

    .line 3027
    .local v2, "columnStart":I
    :goto_21
    move/from16 v0, p2

    invoke-direct {p0, v0, v3, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->getLeftSelectionPixel(III)I

    move-result v6

    .line 3028
    .local v6, "leftSelectionPixel":I
    move/from16 v0, p3

    invoke-direct {p0, v0, v3, v7, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->getRightSelectionPixel(IIII)I

    move-result v9

    .line 3031
    .local v9, "rightSelectionPixel":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v12, :cond_85

    move v12, v1

    :goto_34
    const/4 v13, 0x1

    invoke-direct {p0, v12, p1, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v10

    .line 3033
    .local v10, "sel":Landroid/view/View;
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v2, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 3035
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v12}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v8

    .line 3036
    .local v8, "referenceView":Landroid/view/View;
    invoke-direct {p0, v8, v6, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustForLeftFadingEdge(Landroid/view/View;II)V

    .line 3037
    invoke-direct {p0, v8, v6, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustForRightFadingEdge(Landroid/view/View;II)V

    .line 3039
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v12, :cond_87

    .line 3040
    sub-int v12, v2, v7

    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v13

    sub-int/2addr v13, v4

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    .line 3041
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 3042
    add-int v12, v2, v7

    invoke-virtual {v8}, Landroid/view/View;->getRight()I

    move-result v13

    add-int/2addr v13, v4

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 3050
    :goto_66
    return-object v10

    .line 3018
    .end local v2    # "columnStart":I
    .end local v6    # "leftSelectionPixel":I
    .end local v8    # "referenceView":Landroid/view/View;
    .end local v9    # "rightSelectionPixel":I
    .end local v10    # "sel":Landroid/view/View;
    :cond_67
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v12, v12, -0x1

    sub-int v5, v12, v11

    .line 3020
    .local v5, "invertedSelection":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v12, v12, -0x1

    rem-int v13, v5, v7

    sub-int v13, v5, v13

    sub-int v1, v12, v13

    .line 3021
    const/4 v12, 0x0

    sub-int v13, v1, v7

    add-int/lit8 v13, v13, 0x1

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v2

    .restart local v2    # "columnStart":I
    goto :goto_21

    .end local v5    # "invertedSelection":I
    .restart local v6    # "leftSelectionPixel":I
    .restart local v9    # "rightSelectionPixel":I
    :cond_85
    move v12, v2

    .line 3031
    goto :goto_34

    .line 3044
    .restart local v8    # "referenceView":Landroid/view/View;
    .restart local v10    # "sel":Landroid/view/View;
    :cond_87
    add-int v12, v1, v7

    invoke-virtual {v8}, Landroid/view/View;->getRight()I

    move-result v13

    add-int/2addr v13, v4

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 3045
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 3046
    add-int/lit8 v12, v2, -0x1

    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v13

    sub-int/2addr v13, v4

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    goto :goto_66
.end method

.method private fillFromTop(I)Landroid/view/View;
    .registers 6
    .param p1, "nextLeft"    # I

    .prologue
    .line 2362
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2363
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2364
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-gez v0, :cond_2d

    .line 2365
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2367
    :cond_2d
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    rem-int/2addr v2, v3

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2368
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private fillLeft(II)Landroid/view/View;
    .registers 9
    .param p1, "pos"    # I
    .param p2, "nextRight"    # I

    .prologue
    const/4 v5, 0x0

    .line 2327
    const/4 v1, 0x0

    .line 2329
    .local v1, "selectedView":Landroid/view/View;
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v0, v3, Landroid/graphics/Rect;->left:I

    .line 2331
    .local v0, "end":I
    :goto_8
    if-le p2, v0, :cond_31

    if-ltz p1, :cond_31

    .line 2333
    invoke-direct {p0, p1, p2, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v2

    .line 2334
    .local v2, "temp":Landroid/view/View;
    if-eqz v2, :cond_13

    .line 2335
    move-object v1, v2

    .line 2338
    :cond_13
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    sub-int p2, v3, v4

    .line 2340
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput p1, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2342
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    sub-int/2addr p1, v3

    .line 2343
    goto :goto_8

    .line 2345
    .end local v2    # "temp":Landroid/view/View;
    :cond_31
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v3, :cond_41

    .line 2346
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v4, p1, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2349
    :cond_41
    return-object v1
.end method

.method private fillRight(II)Landroid/view/View;
    .registers 8
    .param p1, "pos"    # I
    .param p2, "nextLeft"    # I

    .prologue
    .line 2240
    const/4 v1, 0x0

    .line 2242
    .local v1, "selectedView":Landroid/view/View;
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    sub-int v0, v3, v4

    .line 2244
    .local v0, "end":I
    :goto_16
    if-ge p2, v0, :cond_40

    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-ge p1, v3, :cond_40

    .line 2245
    const/4 v3, 0x1

    invoke-direct {p0, p1, p2, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v2

    .line 2246
    .local v2, "temp":Landroid/view/View;
    if-eqz v2, :cond_26

    .line 2247
    move-object v1, v2

    .line 2252
    :cond_26
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    add-int p2, v3, v4

    .line 2254
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    add-int/2addr p1, v3

    .line 2255
    goto :goto_16

    .line 2257
    .end local v2    # "temp":Landroid/view/View;
    :cond_40
    return-object v1
.end method

.method private fillSelection(II)Landroid/view/View;
    .registers 18
    .param p1, "childrenLeft"    # I
    .param p2, "childrenRight"    # I

    .prologue
    .line 2384
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->reconcileSelectedPosition()I

    move-result v12

    .line 2385
    .local v12, "selectedPosition":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v7

    .line 2386
    .local v7, "numRows":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    .line 2389
    .local v4, "horizontalSpacing":I
    const/4 v1, -0x1

    .line 2391
    .local v1, "columnEnd":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v13, :cond_62

    .line 2392
    rem-int v13, v12, v7

    sub-int v2, v12, v13

    .line 2400
    .local v2, "columnStart":I
    :goto_1d
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v13}, Landroid/view/View;->getHorizontalFadingEdgeLength()I

    move-result v3

    .line 2401
    .local v3, "fadingEdgeLength":I
    move/from16 v0, p1

    invoke-direct {p0, v0, v3, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->getLeftSelectionPixel(III)I

    move-result v6

    .line 2403
    .local v6, "leftSelectionPixel":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v13, :cond_80

    move v13, v1

    :goto_30
    const/4 v14, 0x1

    invoke-direct {p0, v13, v6, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v11

    .line 2404
    .local v11, "sel":Landroid/view/View;
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v2, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2406
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v9

    .line 2408
    .local v9, "referenceView":Landroid/view/View;
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v13, :cond_82

    .line 2409
    add-int v13, v2, v7

    invoke-virtual {v9}, Landroid/view/View;->getRight()I

    move-result v14

    add-int/2addr v14, v4

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 2410
    move/from16 v0, p2

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->pinToRight(I)V

    .line 2411
    sub-int v13, v2, v7

    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    move-result v14

    sub-int/2addr v14, v4

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    .line 2412
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 2424
    :goto_61
    return-object v11

    .line 2394
    .end local v2    # "columnStart":I
    .end local v3    # "fadingEdgeLength":I
    .end local v6    # "leftSelectionPixel":I
    .end local v9    # "referenceView":Landroid/view/View;
    .end local v11    # "sel":Landroid/view/View;
    :cond_62
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v13, v13, -0x1

    sub-int v5, v13, v12

    .line 2396
    .local v5, "invertedSelection":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v13, v13, -0x1

    rem-int v14, v5, v7

    sub-int v14, v5, v14

    sub-int v1, v13, v14

    .line 2397
    const/4 v13, 0x0

    sub-int v14, v1, v7

    add-int/lit8 v14, v14, 0x1

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v2

    .restart local v2    # "columnStart":I
    goto :goto_1d

    .end local v5    # "invertedSelection":I
    .restart local v3    # "fadingEdgeLength":I
    .restart local v6    # "leftSelectionPixel":I
    :cond_80
    move v13, v2

    .line 2403
    goto :goto_30

    .line 2414
    .restart local v9    # "referenceView":Landroid/view/View;
    .restart local v11    # "sel":Landroid/view/View;
    :cond_82
    move/from16 v0, p2

    invoke-direct {p0, v0, v3, v7, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->getRightSelectionPixel(IIII)I

    move-result v10

    .line 2416
    .local v10, "rightSelectionPixel":I
    invoke-virtual {v9}, Landroid/view/View;->getRight()I

    move-result v13

    sub-int v8, v10, v13

    .line 2417
    .local v8, "offset":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v13, v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 2418
    add-int/lit8 v13, v2, -0x1

    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    move-result v14

    sub-int/2addr v14, v4

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    .line 2419
    invoke-direct/range {p0 .. p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->pinToLeft(I)V

    .line 2420
    add-int v13, v1, v7

    invoke-virtual {v9}, Landroid/view/View;->getRight()I

    move-result v14

    add-int/2addr v14, v4

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 2421
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    goto :goto_61
.end method

.method private fillSpecific(II)Landroid/view/View;
    .registers 15
    .param p1, "position"    # I
    .param p2, "left"    # I

    .prologue
    .line 2440
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v6

    .line 2443
    .local v6, "numRows":I
    const/4 v4, -0x1

    .line 2445
    .local v4, "motionColumnEnd":I
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v10, :cond_2b

    .line 2447
    rem-int v10, p1, v6

    sub-int v5, p1, v10

    .line 2456
    .local v5, "motionColumnStart":I
    :goto_11
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v10, :cond_49

    move v10, v4

    :goto_18
    const/4 v11, 0x1

    invoke-direct {p0, v10, p2, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v9

    .line 2459
    .local v9, "temp":Landroid/view/View;
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v5, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2461
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v7

    .line 2463
    .local v7, "referenceView":Landroid/view/View;
    if-nez v7, :cond_4b

    .line 2464
    const/4 v9, 0x0

    .line 2497
    .end local v9    # "temp":Landroid/view/View;
    :cond_2a
    :goto_2a
    return-object v9

    .line 2450
    .end local v5    # "motionColumnStart":I
    .end local v7    # "referenceView":Landroid/view/View;
    :cond_2b
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v10, v10, -0x1

    sub-int v2, v10, p1

    .line 2452
    .local v2, "invertedSelection":I
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v10, v10, -0x1

    rem-int v11, v2, v6

    sub-int v11, v2, v11

    sub-int v4, v10, v11

    .line 2453
    const/4 v10, 0x0

    sub-int v11, v4, v6

    add-int/lit8 v11, v11, 0x1

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v5

    .restart local v5    # "motionColumnStart":I
    goto :goto_11

    .end local v2    # "invertedSelection":I
    :cond_49
    move v10, v5

    .line 2456
    goto :goto_18

    .line 2467
    .restart local v7    # "referenceView":Landroid/view/View;
    .restart local v9    # "temp":Landroid/view/View;
    :cond_4b
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v1

    .line 2472
    .local v1, "horizontalSpacing":I
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v10, :cond_81

    .line 2473
    sub-int v10, v5, v6

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v11

    sub-int/2addr v11, v1

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    move-result-object v3

    .line 2474
    .local v3, "leftOf":Landroid/view/View;
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 2475
    add-int v10, v5, v6

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v11

    add-int/2addr v11, v1

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    move-result-object v8

    .line 2477
    .local v8, "rightOf":Landroid/view/View;
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 2478
    .local v0, "childCount":I
    if-lez v0, :cond_7b

    .line 2479
    invoke-direct {p0, v6, v1, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->correctTooLeft(III)V

    .line 2492
    :cond_7b
    :goto_7b
    if-nez v9, :cond_2a

    .line 2494
    if-eqz v3, :cond_a6

    move-object v9, v3

    .line 2495
    goto :goto_2a

    .line 2482
    .end local v0    # "childCount":I
    .end local v3    # "leftOf":Landroid/view/View;
    .end local v8    # "rightOf":Landroid/view/View;
    :cond_81
    add-int v10, v4, v6

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v11

    add-int/2addr v11, v1

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    move-result-object v8

    .line 2483
    .restart local v8    # "rightOf":Landroid/view/View;
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 2484
    add-int/lit8 v10, v5, -0x1

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v11

    sub-int/2addr v11, v1

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    move-result-object v3

    .line 2486
    .restart local v3    # "leftOf":Landroid/view/View;
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 2487
    .restart local v0    # "childCount":I
    if-lez v0, :cond_7b

    .line 2488
    invoke-direct {p0, v6, v1, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->correctTooRight(III)V

    goto :goto_7b

    :cond_a6
    move-object v9, v8

    .line 2497
    goto :goto_2a
.end method

.method private getLeftSelectionPixel(III)I
    .registers 5
    .param p1, "childrenLeft"    # I
    .param p2, "fadingEdgeLength"    # I
    .param p3, "rowStart"    # I

    .prologue
    .line 3082
    move v0, p1

    .line 3083
    .local v0, "leftSelectionPixel":I
    if-lez p3, :cond_4

    .line 3084
    add-int/2addr v0, p2

    .line 3086
    :cond_4
    return v0
.end method

.method private getRightSelectionPixel(IIII)I
    .registers 8
    .param p1, "childrenRight"    # I
    .param p2, "fadingEdgeLength"    # I
    .param p3, "numColumns"    # I
    .param p4, "rowStart"    # I

    .prologue
    .line 3065
    move v0, p1

    .line 3066
    .local v0, "rightSelectionPixel":I
    add-int v1, p4, p3

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_e

    .line 3067
    sub-int/2addr v0, p2

    .line 3069
    :cond_e
    return v0
.end method

.method private makeColumn(IIZ)Landroid/view/View;
    .registers 19
    .param p1, "startPos"    # I
    .param p2, "x"    # I
    .param p3, "flow"    # Z

    .prologue
    .line 2262
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v11

    .line 2263
    .local v11, "rowHeight":I
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v14

    .line 2266
    .local v14, "verticalSpacing":I
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_69

    move v0, v14

    :goto_1c
    add-int v4, v2, v0

    .line 2269
    .local v4, "nextTop":I
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v0, :cond_6b

    .line 2270
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    add-int v0, v0, p1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 2280
    .local v10, "last":I
    :cond_34
    :goto_34
    const/4 v13, 0x0

    .line 2282
    .local v13, "selectedView":Landroid/view/View;
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->shouldShowSelector()Z

    move-result v8

    .line 2283
    .local v8, "hasFocus":Z
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->touchModeDrawsInPressedState()Z

    move-result v9

    .line 2284
    .local v9, "inClick":Z
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v12, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 2286
    .local v12, "selectedPosition":I
    const/4 v7, 0x0

    .line 2287
    .local v7, "child":Landroid/view/View;
    move/from16 v1, p1

    .local v1, "pos":I
    :goto_48
    if-ge v1, v10, :cond_99

    .line 2289
    if-ne v1, v12, :cond_94

    const/4 v5, 0x1

    .line 2292
    .local v5, "selected":Z
    :goto_4d
    if-eqz p3, :cond_96

    const/4 v6, -0x1

    .local v6, "where":I
    :goto_50
    move-object v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    .line 2293
    invoke-virtual/range {v0 .. v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeAndAddView(IIZIZI)Landroid/view/View;

    move-result-object v7

    .line 2295
    add-int/2addr v4, v11

    .line 2296
    add-int/lit8 v0, v10, -0x1

    if-ge v1, v0, :cond_5f

    .line 2297
    add-int/2addr v4, v14

    .line 2300
    :cond_5f
    if-eqz v5, :cond_66

    if-nez v8, :cond_65

    if-eqz v9, :cond_66

    .line 2301
    :cond_65
    move-object v13, v7

    .line 2287
    :cond_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_48

    .line 2266
    .end local v1    # "pos":I
    .end local v4    # "nextTop":I
    .end local v5    # "selected":Z
    .end local v6    # "where":I
    .end local v7    # "child":Landroid/view/View;
    .end local v8    # "hasFocus":Z
    .end local v9    # "inClick":Z
    .end local v10    # "last":I
    .end local v12    # "selectedPosition":I
    .end local v13    # "selectedView":Landroid/view/View;
    :cond_69
    const/4 v0, 0x0

    goto :goto_1c

    .line 2272
    .restart local v4    # "nextTop":I
    :cond_6b
    add-int/lit8 v10, p1, 0x1

    .line 2273
    .restart local v10    # "last":I
    const/4 v0, 0x0

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v2

    sub-int v2, p1, v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 2275
    sub-int v0, v10, p1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v2

    if-ge v0, v2, :cond_34

    .line 2276
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    sub-int v2, v10, p1

    sub-int/2addr v0, v2

    add-int v2, v11, v14

    mul-int/2addr v0, v2

    add-int/2addr v4, v0

    goto :goto_34

    .line 2289
    .restart local v1    # "pos":I
    .restart local v7    # "child":Landroid/view/View;
    .restart local v8    # "hasFocus":Z
    .restart local v9    # "inClick":Z
    .restart local v12    # "selectedPosition":I
    .restart local v13    # "selectedView":Landroid/view/View;
    :cond_94
    const/4 v5, 0x0

    goto :goto_4d

    .line 2292
    .restart local v5    # "selected":Z
    :cond_96
    sub-int v6, v1, p1

    goto :goto_50

    .line 2305
    .end local v5    # "selected":Z
    :cond_99
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$502(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)Landroid/view/View;

    .line 2307
    if-eqz v13, :cond_ab

    .line 2308
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$902(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)Landroid/view/View;

    .line 2311
    :cond_ab
    return-object v13
.end method

.method private moveSelection(III)Landroid/view/View;
    .registers 24
    .param p1, "delta"    # I
    .param p2, "childrenLeft"    # I
    .param p3, "childrenRight"    # I

    .prologue
    .line 2604
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getHorizontalFadingEdgeLength()I

    move-result v5

    .line 2605
    .local v5, "fadingEdgeLength":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v17, v0

    .line 2606
    .local v17, "selectedPosition":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v9

    .line 2607
    .local v9, "numRows":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v6

    .line 2611
    .local v6, "horizontalSpacing":I
    const/4 v3, -0x1

    .line 2613
    .local v3, "columnEnd":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v18, v0

    if-nez v18, :cond_cf

    .line 2614
    sub-int v18, v17, p1

    sub-int v19, v17, p1

    rem-int v19, v19, v9

    sub-int v10, v18, v19

    .line 2616
    .local v10, "oldColumnStart":I
    rem-int v18, v17, v9

    sub-int v4, v17, v18

    .line 2628
    .local v4, "columnStart":I
    :goto_45
    sub-int v15, v4, v10

    .line 2630
    .local v15, "rowDelta":I
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1, v5, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->getLeftSelectionPixel(III)I

    move-result v8

    .line 2631
    .local v8, "leftSelectionPixel":I
    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-direct {v0, v1, v5, v9, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->getRightSelectionPixel(IIII)I

    move-result v14

    .line 2635
    .local v14, "rightSelectionPixel":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iput v4, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2640
    if-lez v15, :cond_142

    .line 2645
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v18

    if-nez v18, :cond_12f

    const/4 v11, 0x0

    .line 2648
    .local v11, "oldRight":I
    :goto_70
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v18, v0

    if-eqz v18, :cond_13f

    .end local v3    # "columnEnd":I
    :goto_7e
    add-int v18, v11, v6

    const/16 v19, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v16

    .line 2649
    .local v16, "sel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v13

    .line 2651
    .local v13, "referenceView":Landroid/view/View;
    move-object/from16 v0, p0

    invoke-direct {v0, v13, v8, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustForRightFadingEdge(Landroid/view/View;II)V

    .line 2674
    .end local v11    # "oldRight":I
    :goto_9b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v18, v0

    if-nez v18, :cond_1d1

    .line 2675
    sub-int v18, v4, v9

    invoke-virtual {v13}, Landroid/view/View;->getLeft()I

    move-result v19

    sub-int v19, v19, v6

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    .line 2676
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 2677
    add-int v18, v4, v9

    invoke-virtual {v13}, Landroid/view/View;->getRight()I

    move-result v19

    add-int v19, v19, v6

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 2684
    :goto_ce
    return-object v16

    .line 2618
    .end local v4    # "columnStart":I
    .end local v8    # "leftSelectionPixel":I
    .end local v10    # "oldColumnStart":I
    .end local v13    # "referenceView":Landroid/view/View;
    .end local v14    # "rightSelectionPixel":I
    .end local v15    # "rowDelta":I
    .end local v16    # "sel":Landroid/view/View;
    .restart local v3    # "columnEnd":I
    :cond_cf
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    sub-int v7, v18, v17

    .line 2620
    .local v7, "invertedSelection":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    rem-int v19, v7, v9

    sub-int v19, v7, v19

    sub-int v3, v18, v19

    .line 2621
    const/16 v18, 0x0

    sub-int v19, v3, v9

    add-int/lit8 v19, v19, 0x1

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 2623
    .restart local v4    # "columnStart":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    sub-int v19, v17, p1

    sub-int v7, v18, v19

    .line 2624
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    rem-int v19, v7, v9

    sub-int v19, v7, v19

    sub-int v10, v18, v19

    .line 2625
    .restart local v10    # "oldColumnStart":I
    const/16 v18, 0x0

    sub-int v19, v10, v9

    add-int/lit8 v19, v19, 0x1

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto/16 :goto_45

    .line 2645
    .end local v7    # "invertedSelection":I
    .restart local v8    # "leftSelectionPixel":I
    .restart local v14    # "rightSelectionPixel":I
    .restart local v15    # "rowDelta":I
    :cond_12f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getRight()I

    move-result v11

    goto/16 :goto_70

    .restart local v11    # "oldRight":I
    :cond_13f
    move v3, v4

    .line 2648
    goto/16 :goto_7e

    .line 2652
    .end local v11    # "oldRight":I
    :cond_142
    if-gez v15, :cond_18f

    .line 2656
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v18

    if-nez v18, :cond_17e

    const/4 v12, 0x0

    .line 2659
    .local v12, "oldTop":I
    :goto_151
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v18, v0

    if-eqz v18, :cond_18d

    .end local v3    # "columnEnd":I
    :goto_15f
    sub-int v18, v12, v6

    const/16 v19, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v3, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v16

    .line 2660
    .restart local v16    # "sel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v13

    .line 2662
    .restart local v13    # "referenceView":Landroid/view/View;
    move-object/from16 v0, p0

    invoke-direct {v0, v13, v8, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustForLeftFadingEdge(Landroid/view/View;II)V

    goto/16 :goto_9b

    .line 2656
    .end local v12    # "oldTop":I
    .end local v13    # "referenceView":Landroid/view/View;
    .end local v16    # "sel":Landroid/view/View;
    .restart local v3    # "columnEnd":I
    :cond_17e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getLeft()I

    move-result v12

    goto :goto_151

    .restart local v12    # "oldTop":I
    :cond_18d
    move v3, v4

    .line 2659
    goto :goto_15f

    .line 2667
    .end local v12    # "oldTop":I
    :cond_18f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v18

    if-nez v18, :cond_1c0

    const/4 v12, 0x0

    .line 2670
    .restart local v12    # "oldTop":I
    :goto_19c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v18, v0

    if-eqz v18, :cond_1cf

    .end local v3    # "columnEnd":I
    :goto_1aa
    const/16 v18, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v3, v12, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->makeColumn(IIZ)Landroid/view/View;

    move-result-object v16

    .line 2671
    .restart local v16    # "sel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v13

    .restart local v13    # "referenceView":Landroid/view/View;
    goto/16 :goto_9b

    .line 2667
    .end local v12    # "oldTop":I
    .end local v13    # "referenceView":Landroid/view/View;
    .end local v16    # "sel":Landroid/view/View;
    .restart local v3    # "columnEnd":I
    :cond_1c0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getLeft()I

    move-result v12

    goto :goto_19c

    .restart local v12    # "oldTop":I
    :cond_1cf
    move v3, v4

    .line 2670
    goto :goto_1aa

    .line 2679
    .end local v3    # "columnEnd":I
    .end local v12    # "oldTop":I
    .restart local v13    # "referenceView":Landroid/view/View;
    .restart local v16    # "sel":Landroid/view/View;
    :cond_1d1
    add-int v18, v4, v9

    invoke-virtual {v13}, Landroid/view/View;->getRight()I

    move-result v19

    add-int v19, v19, v6

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 2680
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    .line 2681
    add-int/lit8 v18, v4, -0x1

    invoke-virtual {v13}, Landroid/view/View;->getLeft()I

    move-result v19

    sub-int v19, v19, v6

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    goto/16 :goto_ce
.end method

.method private pinToLeft(I)V
    .registers 6
    .param p1, "childrenLeft"    # I

    .prologue
    .line 3298
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-nez v2, :cond_1a

    .line 3299
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v0

    .line 3300
    .local v0, "left":I
    sub-int v1, p1, v0

    .line 3301
    .local v1, "offset":I
    if-gez v1, :cond_1a

    .line 3302
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v2, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 3305
    .end local v0    # "left":I
    .end local v1    # "offset":I
    :cond_1a
    return-void
.end method

.method private pinToRight(I)V
    .registers 7
    .param p1, "childrenRight"    # I

    .prologue
    .line 3308
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 3309
    .local v0, "count":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-ne v3, v4, :cond_26

    .line 3310
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v2

    .line 3311
    .local v2, "right":I
    sub-int v1, p1, v2

    .line 3312
    .local v1, "offset":I
    if-lez v1, :cond_26

    .line 3313
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenLeftAndRight(I)V

    .line 3316
    .end local v1    # "offset":I
    .end local v2    # "right":I
    :cond_26
    return-void
.end method

.method private setupChild(Landroid/view/View;IIZIZZI)V
    .registers 31
    .param p1, "child"    # Landroid/view/View;
    .param p2, "position"    # I
    .param p3, "x"    # I
    .param p4, "flow"    # Z
    .param p5, "childrenTop"    # I
    .param p6, "selected"    # Z
    .param p7, "recycled"    # Z
    .param p8, "where"    # I

    .prologue
    .line 3215
    if-eqz p6, :cond_127

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->shouldShowSelector()Z

    move-result v19

    if-eqz v19, :cond_127

    const/4 v12, 0x1

    .line 3216
    .local v12, "isSelected":Z
    :goto_f
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isSelected()Z

    move-result v19

    move/from16 v0, v19

    if-eq v12, v0, :cond_12a

    const/16 v17, 0x1

    .line 3217
    .local v17, "updateChildSelected":Z
    :goto_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v13, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mTouchMode:I

    .line 3218
    .local v13, "mode":I
    if-lez v13, :cond_12e

    const/16 v19, 0x3

    move/from16 v0, v19

    if-ge v13, v0, :cond_12e

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mMotionPosition:I

    move/from16 v19, v0

    move/from16 v0, v19

    move/from16 v1, p2

    if-ne v0, v1, :cond_12e

    const/4 v11, 0x1

    .line 3220
    .local v11, "isPressed":Z
    :goto_3e
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isPressed()Z

    move-result v19

    move/from16 v0, v19

    if-eq v11, v0, :cond_131

    const/16 v16, 0x1

    .line 3222
    .local v16, "updateChildPressed":Z
    :goto_48
    if-eqz p7, :cond_52

    if-nez v17, :cond_52

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result v19

    if-eqz v19, :cond_135

    :cond_52
    const/4 v14, 0x1

    .line 3226
    .local v14, "needToMeasure":Z
    :goto_53
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    check-cast v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .line 3227
    .local v15, "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    if-nez v15, :cond_6c

    .line 3228
    new-instance v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .end local v15    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    const/16 v19, -0x2

    const/16 v20, -0x1

    const/16 v21, 0x0

    move/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-direct {v15, v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;-><init>(III)V

    .line 3231
    .restart local v15    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    :cond_6c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move/from16 v1, p2

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v19

    move/from16 v0, v19

    iput v0, v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    .line 3233
    if-eqz p7, :cond_138

    iget-boolean v0, v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->forceAdd:Z

    move/from16 v19, v0

    if-nez v19, :cond_138

    .line 3234
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    move/from16 v2, p8

    invoke-static {v0, v1, v2, v15}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 3240
    :goto_9b
    if-eqz v17, :cond_ad

    .line 3241
    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Landroid/view/View;->setSelected(Z)V

    .line 3242
    if-eqz v12, :cond_ad

    .line 3243
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->requestFocus()Z

    .line 3247
    :cond_ad
    if-eqz v16, :cond_b4

    .line 3248
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Landroid/view/View;->setPressed(Z)V

    .line 3251
    :cond_b4
    if-eqz v14, :cond_153

    .line 3252
    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v19 .. v20}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v19

    const/16 v20, 0x0

    iget v0, v15, Landroid/view/ViewGroup$LayoutParams;->width:I

    move/from16 v21, v0

    invoke-static/range {v19 .. v21}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v9

    .line 3255
    .local v9, "childWidthSpec":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    const/high16 v20, 0x40000000    # 2.0f

    invoke-static/range {v19 .. v20}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v19

    const/16 v20, 0x0

    iget v0, v15, Landroid/view/ViewGroup$LayoutParams;->height:I

    move/from16 v21, v0

    invoke-static/range {v19 .. v21}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v5

    .line 3257
    .local v5, "childHeightSpec":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v9, v5}, Landroid/view/View;->measure(II)V

    .line 3262
    .end local v5    # "childHeightSpec":I
    .end local v9    # "childWidthSpec":I
    :goto_e7
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v18

    .line 3263
    .local v18, "w":I
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    .line 3265
    .local v10, "h":I
    if-eqz p4, :cond_161

    move/from16 v6, p3

    .line 3268
    .local v6, "childLeft":I
    :goto_f3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    and-int/lit8 v19, v19, 0x70

    sparse-switch v19, :sswitch_data_1a4

    .line 3279
    move/from16 v8, p5

    .line 3283
    .local v8, "childTop":I
    :goto_104
    if-eqz v14, :cond_188

    .line 3284
    add-int v7, v6, v18

    .line 3285
    .local v7, "childRight":I
    add-int v4, v8, v10

    .line 3286
    .local v4, "childBottom":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v8, v7, v4}, Landroid/view/View;->layout(IIII)V

    .line 3292
    .end local v4    # "childBottom":I
    .end local v7    # "childRight":I
    :goto_10f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mCachingStarted:Z

    move/from16 v19, v0

    if-eqz v19, :cond_126

    .line 3293
    const/16 v19, 0x1

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 3295
    :cond_126
    return-void

    .line 3215
    .end local v6    # "childLeft":I
    .end local v8    # "childTop":I
    .end local v10    # "h":I
    .end local v11    # "isPressed":Z
    .end local v12    # "isSelected":Z
    .end local v13    # "mode":I
    .end local v14    # "needToMeasure":Z
    .end local v15    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    .end local v16    # "updateChildPressed":Z
    .end local v17    # "updateChildSelected":Z
    .end local v18    # "w":I
    :cond_127
    const/4 v12, 0x0

    goto/16 :goto_f

    .line 3216
    .restart local v12    # "isSelected":Z
    :cond_12a
    const/16 v17, 0x0

    goto/16 :goto_19

    .line 3218
    .restart local v13    # "mode":I
    .restart local v17    # "updateChildSelected":Z
    :cond_12e
    const/4 v11, 0x0

    goto/16 :goto_3e

    .line 3220
    .restart local v11    # "isPressed":Z
    :cond_131
    const/16 v16, 0x0

    goto/16 :goto_48

    .line 3222
    .restart local v16    # "updateChildPressed":Z
    :cond_135
    const/4 v14, 0x0

    goto/16 :goto_53

    .line 3236
    .restart local v14    # "needToMeasure":Z
    .restart local v15    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    :cond_138
    const/16 v19, 0x0

    move/from16 v0, v19

    iput-boolean v0, v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->forceAdd:Z

    .line 3237
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    const/16 v20, 0x1

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    move/from16 v2, p8

    move/from16 v3, v20

    invoke-static {v0, v1, v2, v15, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    goto/16 :goto_9b

    .line 3259
    :cond_153
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)V

    goto :goto_e7

    .line 3265
    .restart local v10    # "h":I
    .restart local v18    # "w":I
    :cond_161
    sub-int v6, p3, v18

    goto :goto_f3

    .line 3270
    .restart local v6    # "childLeft":I
    :sswitch_164
    move/from16 v8, p5

    .line 3271
    .restart local v8    # "childTop":I
    goto :goto_104

    .line 3273
    .end local v8    # "childTop":I
    :sswitch_167
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    sub-int v19, v19, v10

    div-int/lit8 v19, v19, 0x2

    add-int v8, p5, v19

    .line 3274
    .restart local v8    # "childTop":I
    goto :goto_104

    .line 3276
    .end local v8    # "childTop":I
    :sswitch_178
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    add-int v19, v19, p5

    sub-int v8, v19, v10

    .line 3277
    .restart local v8    # "childTop":I
    goto/16 :goto_104

    .line 3288
    :cond_188
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v19

    sub-int v19, v6, v19

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 3289
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTop()I

    move-result v19

    sub-int v19, v8, v19

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/View;->offsetTopAndBottom(I)V

    goto/16 :goto_10f

    .line 3268
    :sswitch_data_1a4
    .sparse-switch
        0x1 -> :sswitch_167
        0x5 -> :sswitch_178
        0x30 -> :sswitch_164
    .end sparse-switch
.end method


# virtual methods
.method protected arrowScroll(I)Z
    .registers 12
    .param p1, "direction"    # I

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x6

    .line 3354
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 3355
    .local v4, "selectedPosition":I
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    .line 3360
    .local v3, "numRows":I
    const/4 v2, 0x0

    .line 3362
    .local v2, "moved":Z
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v6, :cond_3b

    .line 3363
    div-int v6, v4, v3

    mul-int v5, v6, v3

    .line 3364
    .local v5, "startOfColumnPos":I
    add-int v6, v5, v3

    add-int/lit8 v6, v6, -0x1

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 3371
    .local v0, "endOfColumnPos":I
    :goto_25
    sparse-switch p1, :sswitch_data_ae

    .line 3402
    :cond_28
    :goto_28
    if-eqz v2, :cond_38

    .line 3403
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {p1}, Landroid/view/SoundEffectConstants;->getContantForFocusDirection(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->playSoundEffect(I)V

    .line 3404
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    .line 3407
    :cond_38
    if-eqz v2, :cond_3a

    .line 3411
    :cond_3a
    return v2

    .line 3366
    .end local v0    # "endOfColumnPos":I
    .end local v5    # "startOfColumnPos":I
    :cond_3b
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v6, v6, -0x1

    sub-int v1, v6, v4

    .line 3367
    .local v1, "invertedSelection":I
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v6, v6, -0x1

    div-int v7, v1, v3

    mul-int/2addr v7, v3

    sub-int v0, v6, v7

    .line 3368
    .restart local v0    # "endOfColumnPos":I
    sub-int v6, v0, v3

    add-int/lit8 v6, v6, 0x1

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .restart local v5    # "startOfColumnPos":I
    goto :goto_25

    .line 3373
    .end local v1    # "invertedSelection":I
    :sswitch_57
    if-lez v5, :cond_28

    .line 3374
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 3375
    sub-int v6, v4, v3

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->setSelectionInt(I)V

    .line 3376
    const/4 v2, 0x1

    goto :goto_28

    .line 3380
    :sswitch_68
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v6, v6, -0x1

    if-ge v5, v6, :cond_28

    .line 3381
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 3382
    add-int v6, v4, v3

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->setSelectionInt(I)V

    .line 3383
    const/4 v2, 0x1

    goto :goto_28

    .line 3387
    :sswitch_85
    if-le v4, v5, :cond_28

    .line 3388
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 3389
    add-int/lit8 v6, v4, -0x1

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->setSelectionInt(I)V

    .line 3390
    const/4 v2, 0x1

    goto :goto_28

    .line 3394
    :sswitch_96
    if-ge v4, v0, :cond_28

    .line 3395
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 3396
    add-int/lit8 v6, v4, 0x1

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->setSelectionInt(I)V

    .line 3397
    const/4 v2, 0x1

    goto/16 :goto_28

    .line 3371
    :sswitch_data_ae
    .sparse-switch
        0x11 -> :sswitch_57
        0x21 -> :sswitch_85
        0x42 -> :sswitch_68
        0x82 -> :sswitch_96
    .end sparse-switch
.end method

.method protected fillGap(Z)V
    .registers 9
    .param p1, "right"    # Z

    .prologue
    .line 2198
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v2

    .line 2199
    .local v2, "numRows":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v1

    .line 2201
    .local v1, "horizontalSpacing":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 2203
    .local v0, "count":I
    if-eqz p1, :cond_47

    .line 2204
    if-lez v0, :cond_40

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v6, v0, -0x1

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v5

    add-int v4, v5, v1

    .line 2206
    .local v4, "startOffset":I
    :goto_24
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int v3, v5, v0

    .line 2207
    .local v3, "position":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v5, :cond_33

    .line 2208
    add-int/lit8 v5, v2, -0x1

    add-int/2addr v3, v5

    .line 2210
    :cond_33
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    .line 2211
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    invoke-direct {p0, v2, v1, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->correctTooLeft(III)V

    .line 2224
    :goto_3f
    return-void

    .line 2204
    .end local v3    # "position":I
    .end local v4    # "startOffset":I
    :cond_40
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->getListPaddingLeft()I

    move-result v4

    goto :goto_24

    .line 2213
    :cond_47
    if-lez v0, :cond_6e

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v5

    sub-int v4, v5, v1

    .line 2215
    .restart local v4    # "startOffset":I
    :goto_56
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2216
    .restart local v3    # "position":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v5, :cond_7d

    .line 2217
    sub-int/2addr v3, v2

    .line 2221
    :goto_61
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillLeft(II)Landroid/view/View;

    .line 2222
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    invoke-direct {p0, v2, v1, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->correctTooRight(III)V

    goto :goto_3f

    .line 2213
    .end local v3    # "position":I
    .end local v4    # "startOffset":I
    :cond_6e
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->getListPaddingRight()I

    move-result v6

    sub-int v4, v5, v6

    goto :goto_56

    .line 2219
    .restart local v3    # "position":I
    .restart local v4    # "startOffset":I
    :cond_7d
    add-int/lit8 v3, v3, -0x1

    goto :goto_61
.end method

.method protected isCandidateSelection(II)Z
    .registers 12
    .param p1, "childIndex"    # I
    .param p2, "direction"    # I

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 3424
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    .line 3425
    .local v2, "count":I
    add-int/lit8 v7, v2, -0x1

    sub-int v3, v7, p1

    .line 3426
    .local v3, "invertedIndex":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    .line 3431
    .local v4, "numRows":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v7, :cond_2f

    .line 3432
    rem-int v7, p1, v4

    sub-int v1, p1, v7

    .line 3433
    .local v1, "columnStart":I
    add-int v7, v1, v4

    add-int/lit8 v7, v7, -0x1

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 3439
    .local v0, "columnEnd":I
    :goto_24
    sparse-switch p2, :sswitch_data_62

    .line 3460
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT, FOCUS_FORWARD, FOCUS_BACKWARD}."

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 3435
    .end local v0    # "columnEnd":I
    .end local v1    # "columnStart":I
    :cond_2f
    add-int/lit8 v7, v2, -0x1

    rem-int v8, v3, v4

    sub-int v8, v3, v8

    sub-int v0, v7, v8

    .line 3436
    .restart local v0    # "columnEnd":I
    sub-int v7, v0, v4

    add-int/lit8 v7, v7, 0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v1

    .restart local v1    # "columnStart":I
    goto :goto_24

    .line 3443
    :sswitch_40
    if-ne p1, v1, :cond_43

    .line 3458
    :cond_42
    :goto_42
    return v5

    :cond_43
    move v5, v6

    .line 3443
    goto :goto_42

    .line 3446
    :sswitch_45
    if-eqz v1, :cond_42

    move v5, v6

    goto :goto_42

    .line 3449
    :sswitch_49
    if-eq p1, v1, :cond_42

    move v5, v6

    goto :goto_42

    .line 3452
    :sswitch_4d
    add-int/lit8 v7, v2, -0x1

    if-eq v1, v7, :cond_42

    move v5, v6

    goto :goto_42

    .line 3455
    :sswitch_53
    if-ne p1, v1, :cond_57

    if-eqz v1, :cond_42

    :cond_57
    move v5, v6

    goto :goto_42

    .line 3458
    :sswitch_59
    if-ne p1, v0, :cond_5f

    add-int/lit8 v7, v2, -0x1

    if-eq v0, v7, :cond_42

    :cond_5f
    move v5, v6

    goto :goto_42

    .line 3439
    nop

    :sswitch_data_62
    .sparse-switch
        0x1 -> :sswitch_59
        0x2 -> :sswitch_53
        0x11 -> :sswitch_49
        0x21 -> :sswitch_4d
        0x42 -> :sswitch_40
        0x82 -> :sswitch_45
    .end sparse-switch
.end method

.method protected layoutChildren()V
    .registers 22

    .prologue
    .line 2690
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v5, v0, Landroid/graphics/Rect;->left:I

    .line 2691
    .local v5, "childrenLeft":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getRight()I

    move-result v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getLeft()I

    move-result v19

    sub-int v18, v18, v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/Rect;->right:I

    move/from16 v19, v0

    sub-int v6, v18, v19

    .line 2693
    .local v6, "childrenRight":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    .line 2695
    .local v4, "childCount":I
    const/4 v8, 0x0

    .line 2698
    .local v8, "delta":I
    const/4 v15, 0x0

    .line 2699
    .local v15, "oldSel":Landroid/view/View;
    const/4 v14, 0x0

    .line 2700
    .local v14, "oldFirst":Landroid/view/View;
    const/4 v13, 0x0

    .line 2703
    .local v13, "newSel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    move/from16 v18, v0

    packed-switch v18, :pswitch_data_42c

    .line 2722
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v19, v0

    sub-int v11, v18, v19

    .line 2723
    .local v11, "index":I
    if-ltz v11, :cond_81

    if-ge v11, v4, :cond_81

    .line 2724
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v15

    .line 2728
    :cond_81
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    .line 2731
    .end local v11    # "index":I
    :cond_8d
    :goto_8d
    :pswitch_8d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v7, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    .line 2732
    .local v7, "dataChanged":Z
    if-eqz v7, :cond_a2

    .line 2733
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->handleDataChanged()V

    .line 2738
    :cond_a2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    if-nez v18, :cond_118

    .line 2739
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->resetList()V

    .line 2740
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    .line 2842
    .end local v5    # "childrenLeft":I
    :goto_c2
    return-void

    .line 2705
    .end local v7    # "dataChanged":Z
    .restart local v5    # "childrenLeft":I
    :pswitch_c3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v19, v0

    sub-int v11, v18, v19

    .line 2706
    .restart local v11    # "index":I
    if-ltz v11, :cond_8d

    if-ge v11, v4, :cond_8d

    .line 2707
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    goto :goto_8d

    .line 2716
    .end local v11    # "index":I
    :pswitch_ee
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v18, v0

    if-ltz v18, :cond_8d

    .line 2717
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v19, v0

    sub-int v8, v18, v19

    goto/16 :goto_8d

    .line 2744
    .restart local v7    # "dataChanged":Z
    :cond_118
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setSelectedPositionInt(I)V

    .line 2748
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v9, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2749
    .local v9, "firstPosition":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    move-object/from16 v16, v0

    .line 2751
    .local v16, "recycleBin":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;
    if-eqz v7, :cond_15e

    .line 2752
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_146
    if-ge v10, v4, :cond_163

    .line 2753
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->addScrapView(Landroid/view/View;)V

    .line 2752
    add-int/lit8 v10, v10, 0x1

    goto :goto_146

    .line 2756
    .end local v10    # "i":I
    :cond_15e
    move-object/from16 v0, v16

    invoke-virtual {v0, v4, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->fillActiveViews(II)V

    .line 2761
    :cond_163
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V

    .line 2763
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    move/from16 v18, v0

    packed-switch v18, :pswitch_data_43c

    .line 2791
    if-nez v4, :cond_328

    .line 2792
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v18, v0

    if-nez v18, :cond_2e6

    .line 2793
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v18, v0

    if-eqz v18, :cond_1ab

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->isInTouchMode()Z

    move-result v18

    if-eqz v18, :cond_2e2

    :cond_1ab
    const/16 v18, -0x1

    :goto_1ad
    move-object/from16 v0, v19

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setSelectedPositionInt(I)V

    .line 2795
    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillFromTop(I)Landroid/view/View;

    move-result-object v17

    .line 2817
    .end local v5    # "childrenLeft":I
    .local v17, "sel":Landroid/view/View;
    :goto_1ba
    invoke-virtual/range {v16 .. v16}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->scrapActiveViews()V

    .line 2819
    if-eqz v17, :cond_3b8

    .line 2820
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->positionSelector(Landroid/view/View;)V

    .line 2821
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v17 .. v17}, Landroid/view/View;->getLeft()I

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mSelectedTop:I

    .line 2830
    :cond_1dc
    :goto_1dc
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 2831
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput-boolean v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    .line 2832
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput-boolean v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 2833
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 2835
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->updateScrollIndicators()V

    .line 2837
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    if-lez v18, :cond_23b

    .line 2838
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkSelectionChanged()V

    .line 2841
    :cond_23b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    goto/16 :goto_c2

    .line 2765
    .end local v17    # "sel":Landroid/view/View;
    .restart local v5    # "childrenLeft":I
    :pswitch_246
    if-eqz v13, :cond_256

    .line 2766
    invoke-virtual {v13}, Landroid/view/View;->getLeft()I

    move-result v18

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v5, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillFromSelection(III)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 2768
    .end local v17    # "sel":Landroid/view/View;
    :cond_256
    move-object/from16 v0, p0

    invoke-direct {v0, v5, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillSelection(II)Landroid/view/View;

    move-result-object v17

    .line 2770
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 2772
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_25e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 2773
    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillFromTop(I)Landroid/view/View;

    move-result-object v17

    .line 2774
    .restart local v17    # "sel":Landroid/view/View;
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    goto/16 :goto_1ba

    .line 2777
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_277
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillRight(II)Landroid/view/View;

    move-result-object v17

    .line 2778
    .restart local v17    # "sel":Landroid/view/View;
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->adjustViewsLeftOrRight()V

    goto/16 :goto_1ba

    .line 2781
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_292
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .line 2782
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 2784
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_2b6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .line 2785
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 2788
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_2da
    move-object/from16 v0, p0

    invoke-direct {v0, v8, v5, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->moveSelection(III)Landroid/view/View;

    move-result-object v17

    .line 2789
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 2793
    .end local v17    # "sel":Landroid/view/View;
    :cond_2e2
    const/16 v18, 0x0

    goto/16 :goto_1ad

    .line 2797
    :cond_2e6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v12, v18, -0x1

    .line 2798
    .local v12, "last":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v18, v0

    if-eqz v18, :cond_314

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->isInTouchMode()Z

    move-result v18

    if-eqz v18, :cond_325

    :cond_314
    const/16 v18, -0x1

    :goto_316
    move-object/from16 v0, v19

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setSelectedPositionInt(I)V

    .line 2800
    move-object/from16 v0, p0

    invoke-direct {v0, v12, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillFromBottom(II)Landroid/view/View;

    move-result-object v17

    .line 2801
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .end local v17    # "sel":Landroid/view/View;
    :cond_325
    move/from16 v18, v12

    .line 2798
    goto :goto_316

    .line 2803
    .end local v12    # "last":I
    :cond_328
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    if-ltz v18, :cond_371

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_371

    .line 2804
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    if-nez v15, :cond_36c

    .end local v5    # "childrenLeft":I
    :goto_362
    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .end local v17    # "sel":Landroid/view/View;
    .restart local v5    # "childrenLeft":I
    :cond_36c
    invoke-virtual {v15}, Landroid/view/View;->getLeft()I

    move-result v5

    goto :goto_362

    .line 2806
    :cond_371
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_3ac

    .line 2807
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v18, v0

    if-nez v14, :cond_3a7

    .end local v5    # "childrenLeft":I
    :goto_39d
    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .end local v17    # "sel":Landroid/view/View;
    .restart local v5    # "childrenLeft":I
    :cond_3a7
    invoke-virtual {v14}, Landroid/view/View;->getLeft()I

    move-result v5

    goto :goto_39d

    .line 2810
    :cond_3ac
    const/16 v18, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 2822
    .end local v5    # "childrenLeft":I
    :cond_3b8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mTouchMode:I

    move/from16 v18, v0

    if-lez v18, :cond_40d

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mTouchMode:I

    move/from16 v18, v0

    const/16 v19, 0x3

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_40d

    .line 2823
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mMotionPosition:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v20, v0

    sub-int v19, v19, v20

    invoke-virtual/range {v18 .. v19}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2824
    .local v3, "child":Landroid/view/View;
    if-eqz v3, :cond_1dc

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->positionSelector(Landroid/view/View;)V

    goto/16 :goto_1dc

    .line 2826
    .end local v3    # "child":Landroid/view/View;
    :cond_40d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mSelectedTop:I

    .line 2827
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Rect;->setEmpty()V

    goto/16 :goto_1dc

    .line 2703
    :pswitch_data_42c
    .packed-switch 0x1
        :pswitch_8d
        :pswitch_c3
        :pswitch_8d
        :pswitch_8d
        :pswitch_8d
        :pswitch_ee
    .end packed-switch

    .line 2763
    :pswitch_data_43c
    .packed-switch 0x1
        :pswitch_25e
        :pswitch_246
        :pswitch_277
        :pswitch_292
        :pswitch_2b6
        :pswitch_2da
    .end packed-switch
.end method

.method protected makeAndAddView(IIZIZI)Landroid/view/View;
    .registers 17
    .param p1, "position"    # I
    .param p2, "x"    # I
    .param p3, "flow"    # Z
    .param p4, "childrenTop"    # I
    .param p5, "selected"    # Z
    .param p6, "where"    # I

    .prologue
    .line 2174
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    if-nez v0, :cond_1e

    .line 2176
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->getActiveView(I)Landroid/view/View;

    move-result-object v1

    .line 2177
    .local v1, "child":Landroid/view/View;
    if-eqz v1, :cond_1e

    .line 2180
    const/4 v7, 0x1

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->setupChild(Landroid/view/View;IIZIZZI)V

    move-object v9, v1

    .line 2193
    .end local v1    # "child":Landroid/view/View;
    .local v9, "child":Landroid/view/View;
    :goto_1d
    return-object v9

    .line 2188
    .end local v9    # "child":Landroid/view/View;
    :cond_1e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mIsScrap:[Z

    invoke-virtual {v0, p1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object v1

    .line 2191
    .restart local v1    # "child":Landroid/view/View;
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mIsScrap:[Z

    const/4 v2, 0x0

    aget-boolean v7, v0, v2

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->setupChild(Landroid/view/View;IIZIZZI)V

    move-object v9, v1

    .line 2193
    .end local v1    # "child":Landroid/view/View;
    .restart local v9    # "child":Landroid/view/View;
    goto :goto_1d
.end method

.method protected onMeasure(II)V
    .registers 23
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 2848
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v15

    .line 2849
    .local v15, "widthMode":I
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v9

    .line 2850
    .local v9, "heightMode":I
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v16

    .line 2851
    .local v16, "widthSize":I
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v10

    .line 2853
    .local v10, "heightSize":I
    if-nez v9, :cond_5c

    .line 2854
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    if-lez v17, :cond_202

    .line 2855
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v18, v0

    add-int v17, v17, v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v18, v0

    add-int v10, v17, v18

    .line 2859
    :goto_50
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    add-int v10, v10, v17

    .line 2862
    :cond_5c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v17, v0

    sub-int v17, v10, v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v18, v0

    sub-int v4, v17, v18

    .line 2863
    .local v4, "childHeight":I
    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->determineRows(I)V

    .line 2865
    const/4 v6, 0x0

    .line 2867
    .local v6, "childWidth":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v17, v0

    if-nez v17, :cond_22a

    const/16 v17, 0x0

    :goto_a0
    move/from16 v0, v17

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    .line 2868
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v8, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    .line 2869
    .local v8, "count":I
    if-lez v8, :cond_15c

    .line 2870
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mIsScrap:[Z

    move-object/from16 v19, v0

    invoke-virtual/range {v17 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object v3

    .line 2872
    .local v3, "child":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .line 2873
    .local v14, "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    if-nez v14, :cond_e6

    .line 2874
    new-instance v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .end local v14    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    const/16 v17, -0x2

    const/16 v18, -0x1

    const/16 v19, 0x0

    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v14, v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;-><init>(III)V

    .line 2876
    .restart local v14    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    invoke-virtual {v3, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2878
    :cond_e6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-interface/range {v17 .. v18}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v17

    move/from16 v0, v17

    iput v0, v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    .line 2879
    const/16 v17, 0x1

    move/from16 v0, v17

    iput-boolean v0, v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->forceAdd:Z

    .line 2881
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    const/16 v18, 0x0

    invoke-static/range {v17 .. v18}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v17

    const/16 v18, 0x0

    iget v0, v14, Landroid/view/ViewGroup$LayoutParams;->height:I

    move/from16 v19, v0

    invoke-static/range {v17 .. v19}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v5

    .line 2883
    .local v5, "childHeightSpec":I
    const/16 v17, 0x0

    const/high16 v18, 0x40000000    # 2.0f

    invoke-static/range {v17 .. v18}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v17

    const/16 v18, 0x0

    iget v0, v14, Landroid/view/ViewGroup$LayoutParams;->width:I

    move/from16 v19, v0

    invoke-static/range {v17 .. v19}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v7

    .line 2885
    .local v7, "childWidthSpec":I
    invoke-virtual {v3, v7, v5}, Landroid/view/View;->measure(II)V

    .line 2887
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    .line 2889
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    move-object/from16 v17, v0

    iget v0, v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v17

    if-eqz v17, :cond_15c

    .line 2890
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->addScrapView(Landroid/view/View;)V

    .line 2894
    .end local v3    # "child":Landroid/view/View;
    .end local v5    # "childHeightSpec":I
    .end local v7    # "childWidthSpec":I
    .end local v14    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    :cond_15c
    if-nez v15, :cond_194

    .line 2895
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->right:I

    move/from16 v18, v0

    add-int v17, v17, v18

    add-int v17, v17, v6

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getHorizontalFadingEdgeLength()I

    move-result v18

    mul-int/lit8 v18, v18, 0x2

    add-int v16, v17, v18

    .line 2899
    :cond_194
    const/high16 v17, -0x80000000

    move/from16 v0, v17

    if-ne v15, v0, :cond_1e8

    .line 2900
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->right:I

    move/from16 v18, v0

    add-int v13, v17, v18

    .line 2902
    .local v13, "ourSize":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v12

    .line 2903
    .local v12, "numRows":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_1cb
    if-ge v11, v8, :cond_1e6

    .line 2904
    add-int/2addr v13, v6

    .line 2905
    add-int v17, v11, v12

    move/from16 v0, v17

    if-ge v0, v8, :cond_1e0

    .line 2906
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    add-int v13, v13, v17

    .line 2908
    :cond_1e0
    move/from16 v0, v16

    if-lt v13, v0, :cond_23c

    .line 2909
    move/from16 v13, v16

    .line 2913
    :cond_1e6
    move/from16 v16, v13

    .line 2916
    .end local v11    # "i":I
    .end local v12    # "numRows":I
    .end local v13    # "ourSize":I
    :cond_1e8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move/from16 v1, v16

    invoke-static {v0, v1, v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;II)V

    .line 2917
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move/from16 v0, p1

    move-object/from16 v1, v17

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mWidthMeasureSpec:I

    .line 2919
    return-void

    .line 2857
    .end local v4    # "childHeight":I
    .end local v6    # "childWidth":I
    .end local v8    # "count":I
    :cond_202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v18, v0

    add-int v10, v17, v18

    goto/16 :goto_50

    .line 2867
    .restart local v4    # "childHeight":I
    .restart local v6    # "childWidth":I
    :cond_22a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Landroid/widget/ListAdapter;->getCount()I

    move-result v17

    goto/16 :goto_a0

    .line 2903
    .restart local v8    # "count":I
    .restart local v11    # "i":I
    .restart local v12    # "numRows":I
    .restart local v13    # "ourSize":I
    :cond_23c
    add-int/2addr v11, v12

    goto :goto_1cb
.end method

.method protected setSelectionInt(I)V
    .registers 9
    .param p1, "position"    # I

    .prologue
    .line 3325
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    .line 3327
    .local v4, "previousSelectedPosition":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 3328
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->layoutChildren()V

    .line 3330
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v5, :cond_41

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v5, v5, -0x1

    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    sub-int v0, v5, v6

    .line 3332
    .local v0, "next":I
    :goto_20
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v5, :cond_46

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v5, v5, -0x1

    sub-int v2, v5, v4

    .line 3335
    .local v2, "previous":I
    :goto_2e
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    div-int v1, v0, v5

    .line 3336
    .local v1, "nextColumn":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    div-int v3, v2, v5

    .line 3338
    .local v3, "previousColumn":I
    if-eq v1, v3, :cond_40

    .line 3342
    :cond_40
    return-void

    .line 3330
    .end local v0    # "next":I
    .end local v1    # "nextColumn":I
    .end local v2    # "previous":I
    .end local v3    # "previousColumn":I
    :cond_41
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v0, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    goto :goto_20

    .restart local v0    # "next":I
    :cond_46
    move v2, v4

    .line 3332
    goto :goto_2e
.end method
