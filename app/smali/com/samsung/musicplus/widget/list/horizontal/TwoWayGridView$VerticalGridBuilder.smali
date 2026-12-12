.class Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;
.super Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;
.source "TwoWayGridView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VerticalGridBuilder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V
    .registers 3

    .prologue
    .line 844
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p2, "x1"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;

    .prologue
    .line 844
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V

    return-void
.end method

.method private adjustForBottomFadingEdge(Landroid/view/View;II)V
    .registers 9
    .param p1, "childInSelectedRow"    # Landroid/view/View;
    .param p2, "topSelectionPixel"    # I
    .param p3, "bottomSelectionPixel"    # I

    .prologue
    .line 1383
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v3

    if-le v3, p3, :cond_1c

    .line 1387
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int v1, v3, p2

    .line 1391
    .local v1, "spaceAbove":I
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v3

    sub-int v2, v3, p3

    .line 1392
    .local v2, "spaceBelow":I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1395
    .local v0, "offset":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    neg-int v4, v0

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1397
    .end local v0    # "offset":I
    .end local v1    # "spaceAbove":I
    .end local v2    # "spaceBelow":I
    :cond_1c
    return-void
.end method

.method private adjustForTopFadingEdge(Landroid/view/View;II)V
    .registers 8
    .param p1, "childInSelectedRow"    # Landroid/view/View;
    .param p2, "topSelectionPixel"    # I
    .param p3, "bottomSelectionPixel"    # I

    .prologue
    .line 1411
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v3

    if-ge v3, p2, :cond_1b

    .line 1414
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int v1, p2, v3

    .line 1418
    .local v1, "spaceAbove":I
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v3

    sub-int v2, p3, v3

    .line 1419
    .local v2, "spaceBelow":I
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1422
    .local v0, "offset":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1424
    .end local v0    # "offset":I
    .end local v1    # "spaceAbove":I
    .end local v2    # "spaceBelow":I
    :cond_1b
    return-void
.end method

.method private adjustViewsUpOrDown()V
    .registers 7

    .prologue
    .line 1834
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 1836
    .local v1, "childCount":I
    if-lez v1, :cond_39

    .line 1840
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v3, :cond_3a

    .line 1843
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1844
    .local v0, "child":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    sub-int v2, v3, v4

    .line 1845
    .local v2, "delta":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-eqz v3, :cond_2e

    .line 1848
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    sub-int/2addr v2, v3

    .line 1850
    :cond_2e
    if-gez v2, :cond_31

    .line 1852
    const/4 v2, 0x0

    .line 1871
    :cond_31
    :goto_31
    if-eqz v2, :cond_39

    .line 1872
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    neg-int v4, v2

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1875
    .end local v0    # "child":Landroid/view/View;
    .end local v2    # "delta":I
    :cond_39
    return-void

    .line 1856
    :cond_3a
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1857
    .restart local v0    # "child":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v5

    sub-int v2, v3, v4

    .line 1859
    .restart local v2    # "delta":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v1

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-ge v3, v4, :cond_67

    .line 1862
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    add-int/2addr v2, v3

    .line 1865
    :cond_67
    if-lez v2, :cond_31

    .line 1867
    const/4 v2, 0x0

    goto :goto_31
.end method

.method private correctTooHigh(III)V
    .registers 13
    .param p1, "numColumns"    # I
    .param p2, "verticalSpacing"    # I
    .param p3, "childCount"    # I

    .prologue
    .line 1192
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v7, p3

    add-int/lit8 v6, v7, -0x1

    .line 1193
    .local v6, "lastPosition":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    if-ne v6, v7, :cond_82

    if-lez p3, :cond_82

    .line 1195
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v8, p3, -0x1

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1198
    .local v5, "lastChild":Landroid/view/View;
    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v4

    .line 1200
    .local v4, "lastBottom":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v7

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v8

    sub-int/2addr v7, v8

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    sub-int v1, v7, v8

    .line 1204
    .local v1, "end":I
    sub-int v0, v1, v4

    .line 1206
    .local v0, "bottomOffset":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1207
    .local v2, "firstChild":Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    .line 1211
    .local v3, "firstTop":I
    if-lez v0, :cond_82

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-gtz v7, :cond_4f

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->top:I

    if-ge v3, v7, :cond_82

    .line 1212
    :cond_4f
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-nez v7, :cond_60

    .line 1214
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->top:I

    sub-int/2addr v7, v3

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1218
    :cond_60
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v7, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1219
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-lez v7, :cond_82

    .line 1222
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v8, :cond_76

    const/4 p1, 0x1

    .end local p1    # "numColumns":I
    :cond_76
    sub-int/2addr v7, p1

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v8

    sub-int/2addr v8, p2

    invoke-direct {p0, v7, v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    .line 1225
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1229
    .end local v0    # "bottomOffset":I
    .end local v1    # "end":I
    .end local v2    # "firstChild":Landroid/view/View;
    .end local v3    # "firstTop":I
    .end local v4    # "lastBottom":I
    .end local v5    # "lastChild":Landroid/view/View;
    :cond_82
    return-void
.end method

.method private correctTooLow(III)V
    .registers 14
    .param p1, "numColumns"    # I
    .param p2, "verticalSpacing"    # I
    .param p3, "childCount"    # I

    .prologue
    .line 1233
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-nez v8, :cond_7f

    if-lez p3, :cond_7f

    .line 1235
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1238
    .local v1, "firstChild":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    .line 1241
    .local v2, "firstTop":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v6, v8, Landroid/graphics/Rect;->top:I

    .line 1244
    .local v6, "start":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v8}, Landroid/view/View;->getBottom()I

    move-result v8

    iget-object v9, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v9}, Landroid/view/View;->getTop()I

    move-result v9

    sub-int/2addr v8, v9

    iget-object v9, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v9, v9, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->bottom:I

    sub-int v0, v8, v9

    .line 1248
    .local v0, "end":I
    sub-int v7, v2, v6

    .line 1249
    .local v7, "topOffset":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v9, p3, -0x1

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1250
    .local v4, "lastChild":Landroid/view/View;
    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v3

    .line 1251
    .local v3, "lastBottom":I
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v8, p3

    add-int/lit8 v5, v8, -0x1

    .line 1255
    .local v5, "lastPosition":I
    if-lez v7, :cond_7f

    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v8, v8, -0x1

    if-lt v5, v8, :cond_4f

    if-le v3, v0, :cond_7f

    .line 1256
    :cond_4f
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v8, v8, -0x1

    if-ne v5, v8, :cond_5d

    .line 1258
    sub-int v8, v3, v0

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 1262
    :cond_5d
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    neg-int v9, v7

    invoke-virtual {v8, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1263
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v8, v8, -0x1

    if-ge v5, v8, :cond_7f

    .line 1266
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v8, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v8, :cond_72

    const/4 p1, 0x1

    .end local p1    # "numColumns":I
    :cond_72
    add-int v8, v5, p1

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v9

    add-int/2addr v9, p2

    invoke-direct {p0, v8, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 1269
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1273
    .end local v0    # "end":I
    .end local v1    # "firstChild":Landroid/view/View;
    .end local v2    # "firstTop":I
    .end local v3    # "lastBottom":I
    .end local v4    # "lastChild":Landroid/view/View;
    .end local v5    # "lastPosition":I
    .end local v6    # "start":I
    .end local v7    # "topOffset":I
    :cond_7f
    return-void
.end method

.method private determineColumns(I)V
    .registers 10
    .param p1, "availableSpace"    # I

    .prologue
    const/4 v7, 0x1

    .line 1427
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v1

    .line 1428
    .local v1, "requestedHorizontalSpacing":I
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    .line 1429
    .local v3, "stretchMode":I
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    .line 1430
    .local v0, "requestedColumnWidth":I
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 1432
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_4f

    .line 1433
    if-lez v0, :cond_48

    .line 1435
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int v5, p1, v1

    add-int v6, v0, v1

    div-int/2addr v5, v6

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$302(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 1446
    :goto_33
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    if-gtz v4, :cond_40

    .line 1447
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$302(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 1450
    :cond_40
    packed-switch v3, :pswitch_data_108

    .line 1458
    const/4 v2, 0x0

    .line 1459
    .local v2, "spaceLeftOver":I
    packed-switch v3, :pswitch_data_10e

    .line 1497
    .end local v2    # "spaceLeftOver":I
    :goto_47
    return-void

    .line 1439
    :cond_48
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v5, 0x2

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$302(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_33

    .line 1443
    :cond_4f
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$302(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_33

    .line 1453
    :pswitch_5b
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$602(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 1454
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_47

    .line 1462
    .restart local v2    # "spaceLeftOver":I
    :pswitch_66
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    mul-int/2addr v4, v0

    sub-int v4, p1, v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    mul-int/2addr v5, v1

    sub-int v2, v4, v5

    .line 1464
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    div-int v5, v2, v5

    add-int/2addr v5, v0

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$602(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 1465
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_47

    .line 1470
    :pswitch_8e
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    mul-int/2addr v4, v0

    sub-int v4, p1, v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    mul-int/2addr v5, v1

    sub-int v2, v4, v5

    .line 1472
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$602(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 1473
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    if-le v4, v7, :cond_c0

    .line 1474
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    div-int v5, v2, v5

    add-int/2addr v5, v1

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_47

    .line 1477
    :cond_c0
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int v5, v1, v2

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto :goto_47

    .line 1483
    :pswitch_c8
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    mul-int/2addr v4, v0

    sub-int v4, p1, v4

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    mul-int/2addr v5, v1

    sub-int v2, v4, v5

    .line 1485
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$602(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    .line 1486
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    if-le v4, v7, :cond_fb

    .line 1487
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    div-int v5, v2, v5

    add-int/2addr v5, v1

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto/16 :goto_47

    .line 1490
    :cond_fb
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    mul-int/lit8 v5, v1, 0x2

    add-int/2addr v5, v2

    div-int/lit8 v5, v5, 0x2

    invoke-static {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I

    goto/16 :goto_47

    .line 1450
    nop

    :pswitch_data_108
    .packed-switch 0x0
        :pswitch_5b
    .end packed-switch

    .line 1459
    :pswitch_data_10e
    .packed-switch 0x1
        :pswitch_8e
        :pswitch_66
        :pswitch_c8
    .end packed-switch
.end method

.method private fillDown(II)Landroid/view/View;
    .registers 8
    .param p1, "pos"    # I
    .param p2, "nextTop"    # I

    .prologue
    .line 931
    const/4 v1, 0x0

    .line 933
    .local v1, "selectedView":Landroid/view/View;
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    sub-int v0, v3, v4

    .line 935
    .local v0, "end":I
    :goto_16
    if-ge p2, v0, :cond_40

    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-ge p1, v3, :cond_40

    .line 936
    const/4 v3, 0x1

    invoke-direct {p0, p1, p2, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v2

    .line 937
    .local v2, "temp":Landroid/view/View;
    if-eqz v2, :cond_26

    .line 938
    move-object v1, v2

    .line 943
    :cond_26
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    add-int p2, v3, v4

    .line 945
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    add-int/2addr p1, v3

    .line 946
    goto :goto_16

    .line 948
    .end local v2    # "temp":Landroid/view/View;
    :cond_40
    return-object v1
.end method

.method private fillFromBottom(II)Landroid/view/View;
    .registers 6
    .param p1, "lastPosition"    # I
    .param p2, "nextBottom"    # I

    .prologue
    .line 1063
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1064
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1066
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    sub-int v0, v1, p1

    .line 1067
    .local v0, "invertedPosition":I
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v2

    rem-int v2, v0, v2

    sub-int v2, v0, v2

    sub-int p1, v1, v2

    .line 1069
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    move-result-object v1

    return-object v1
.end method

.method private fillFromSelection(III)Landroid/view/View;
    .registers 18
    .param p1, "selectedTop"    # I
    .param p2, "childrenTop"    # I
    .param p3, "childrenBottom"    # I

    .prologue
    .line 1287
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v12}, Landroid/view/View;->getVerticalFadingEdgeLength()I

    move-result v2

    .line 1288
    .local v2, "fadingEdgeLength":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v9, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 1289
    .local v9, "selectedPosition":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v12}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    .line 1290
    .local v4, "numColumns":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v12}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v11

    .line 1293
    .local v11, "verticalSpacing":I
    const/4 v6, -0x1

    .line 1295
    .local v6, "rowEnd":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v12, :cond_67

    .line 1296
    rem-int v12, v9, v4

    sub-int v7, v9, v12

    .line 1307
    .local v7, "rowStart":I
    :goto_21
    move/from16 v0, p2

    invoke-direct {p0, v0, v2, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->getTopSelectionPixel(III)I

    move-result v10

    .line 1308
    .local v10, "topSelectionPixel":I
    move/from16 v0, p3

    invoke-direct {p0, v0, v2, v4, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->getBottomSelectionPixel(IIII)I

    move-result v1

    .line 1311
    .local v1, "bottomSelectionPixel":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v12, :cond_85

    move v12, v6

    :goto_34
    const/4 v13, 0x1

    invoke-direct {p0, v12, p1, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v8

    .line 1313
    .local v8, "sel":Landroid/view/View;
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v7, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1315
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v12}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v5

    .line 1316
    .local v5, "referenceView":Landroid/view/View;
    invoke-direct {p0, v5, v10, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustForTopFadingEdge(Landroid/view/View;II)V

    .line 1317
    invoke-direct {p0, v5, v10, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustForBottomFadingEdge(Landroid/view/View;II)V

    .line 1319
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v12, :cond_87

    .line 1320
    sub-int v12, v7, v4

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v13

    sub-int/2addr v13, v11

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    .line 1321
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1322
    add-int v12, v7, v4

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v13

    add-int/2addr v13, v11

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 1330
    :goto_66
    return-object v8

    .line 1298
    .end local v1    # "bottomSelectionPixel":I
    .end local v5    # "referenceView":Landroid/view/View;
    .end local v7    # "rowStart":I
    .end local v8    # "sel":Landroid/view/View;
    .end local v10    # "topSelectionPixel":I
    :cond_67
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v12, v12, -0x1

    sub-int v3, v12, v9

    .line 1300
    .local v3, "invertedSelection":I
    iget-object v12, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v12, v12, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v12, v12, -0x1

    rem-int v13, v3, v4

    sub-int v13, v3, v13

    sub-int v6, v12, v13

    .line 1301
    const/4 v12, 0x0

    sub-int v13, v6, v4

    add-int/lit8 v13, v13, 0x1

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v7

    .restart local v7    # "rowStart":I
    goto :goto_21

    .end local v3    # "invertedSelection":I
    .restart local v1    # "bottomSelectionPixel":I
    .restart local v10    # "topSelectionPixel":I
    :cond_85
    move v12, v7

    .line 1311
    goto :goto_34

    .line 1324
    .restart local v5    # "referenceView":Landroid/view/View;
    .restart local v8    # "sel":Landroid/view/View;
    :cond_87
    add-int v12, v6, v4

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v13

    add-int/2addr v13, v11

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 1325
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1326
    add-int/lit8 v12, v7, -0x1

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v13

    sub-int/2addr v13, v11

    invoke-direct {p0, v12, v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    goto :goto_66
.end method

.method private fillFromTop(I)Landroid/view/View;
    .registers 6
    .param p1, "nextTop"    # I

    .prologue
    .line 1052
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1053
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1054
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-gez v0, :cond_2d

    .line 1055
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v1, 0x0

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1057
    :cond_2d
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    rem-int/2addr v2, v3

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1058
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private fillSelection(II)Landroid/view/View;
    .registers 18
    .param p1, "childrenTop"    # I
    .param p2, "childrenBottom"    # I

    .prologue
    .line 1074
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->reconcileSelectedPosition()I

    move-result v10

    .line 1075
    .local v10, "selectedPosition":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    .line 1076
    .local v4, "numColumns":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v12

    .line 1079
    .local v12, "verticalSpacing":I
    const/4 v7, -0x1

    .line 1081
    .local v7, "rowEnd":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v13, :cond_62

    .line 1082
    rem-int v13, v10, v4

    sub-int v8, v10, v13

    .line 1090
    .local v8, "rowStart":I
    :goto_1d
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v13}, Landroid/view/View;->getVerticalFadingEdgeLength()I

    move-result v2

    .line 1091
    .local v2, "fadingEdgeLength":I
    move/from16 v0, p1

    invoke-direct {p0, v0, v2, v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->getTopSelectionPixel(III)I

    move-result v11

    .line 1093
    .local v11, "topSelectionPixel":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v13, :cond_80

    move v13, v7

    :goto_30
    const/4 v14, 0x1

    invoke-direct {p0, v13, v11, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v9

    .line 1094
    .local v9, "sel":Landroid/view/View;
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1096
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v13}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v6

    .line 1098
    .local v6, "referenceView":Landroid/view/View;
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v13, :cond_82

    .line 1099
    add-int v13, v8, v4

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v14

    add-int/2addr v14, v12

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 1100
    move/from16 v0, p2

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->pinToBottom(I)V

    .line 1101
    sub-int v13, v8, v4

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v14

    sub-int/2addr v14, v12

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    .line 1102
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1114
    :goto_61
    return-object v9

    .line 1084
    .end local v2    # "fadingEdgeLength":I
    .end local v6    # "referenceView":Landroid/view/View;
    .end local v8    # "rowStart":I
    .end local v9    # "sel":Landroid/view/View;
    .end local v11    # "topSelectionPixel":I
    :cond_62
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v13, v13, -0x1

    sub-int v3, v13, v10

    .line 1086
    .local v3, "invertedSelection":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v13, v13, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v13, v13, -0x1

    rem-int v14, v3, v4

    sub-int v14, v3, v14

    sub-int v7, v13, v14

    .line 1087
    const/4 v13, 0x0

    sub-int v14, v7, v4

    add-int/lit8 v14, v14, 0x1

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v8

    .restart local v8    # "rowStart":I
    goto :goto_1d

    .end local v3    # "invertedSelection":I
    .restart local v2    # "fadingEdgeLength":I
    .restart local v11    # "topSelectionPixel":I
    :cond_80
    move v13, v8

    .line 1093
    goto :goto_30

    .line 1104
    .restart local v6    # "referenceView":Landroid/view/View;
    .restart local v9    # "sel":Landroid/view/View;
    :cond_82
    move/from16 v0, p2

    invoke-direct {p0, v0, v2, v4, v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->getBottomSelectionPixel(IIII)I

    move-result v1

    .line 1106
    .local v1, "bottomSelectionPixel":I
    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v13

    sub-int v5, v1, v13

    .line 1107
    .local v5, "offset":I
    iget-object v13, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v13, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1108
    add-int/lit8 v13, v8, -0x1

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v14

    sub-int/2addr v14, v12

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    .line 1109
    invoke-direct/range {p0 .. p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->pinToTop(I)V

    .line 1110
    add-int v13, v7, v4

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v14

    add-int/2addr v14, v12

    invoke-direct {p0, v13, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 1111
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    goto :goto_61
.end method

.method private fillSpecific(II)Landroid/view/View;
    .registers 15
    .param p1, "position"    # I
    .param p2, "top"    # I

    .prologue
    .line 1130
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v6

    .line 1133
    .local v6, "numColumns":I
    const/4 v4, -0x1

    .line 1135
    .local v4, "motionRowEnd":I
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v10, :cond_2b

    .line 1136
    rem-int v10, p1, v6

    sub-int v5, p1, v10

    .line 1144
    .local v5, "motionRowStart":I
    :goto_11
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v10, :cond_49

    move v10, v4

    :goto_18
    const/4 v11, 0x1

    invoke-direct {p0, v10, p2, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v8

    .line 1147
    .local v8, "temp":Landroid/view/View;
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v5, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1149
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v7

    .line 1151
    .local v7, "referenceView":Landroid/view/View;
    if-nez v7, :cond_4b

    .line 1152
    const/4 v8, 0x0

    .line 1185
    .end local v8    # "temp":Landroid/view/View;
    :cond_2a
    :goto_2a
    return-object v8

    .line 1138
    .end local v5    # "motionRowStart":I
    .end local v7    # "referenceView":Landroid/view/View;
    :cond_2b
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v10, v10, -0x1

    sub-int v3, v10, p1

    .line 1140
    .local v3, "invertedSelection":I
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v10, v10, -0x1

    rem-int v11, v3, v6

    sub-int v11, v3, v11

    sub-int v4, v10, v11

    .line 1141
    const/4 v10, 0x0

    sub-int v11, v4, v6

    add-int/lit8 v11, v11, 0x1

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v5

    .restart local v5    # "motionRowStart":I
    goto :goto_11

    .end local v3    # "invertedSelection":I
    :cond_49
    move v10, v5

    .line 1144
    goto :goto_18

    .line 1155
    .restart local v7    # "referenceView":Landroid/view/View;
    .restart local v8    # "temp":Landroid/view/View;
    :cond_4b
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v9

    .line 1160
    .local v9, "verticalSpacing":I
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v10, v10, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v10, :cond_81

    .line 1161
    sub-int v10, v5, v6

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v11

    sub-int/2addr v11, v9

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    move-result-object v0

    .line 1162
    .local v0, "above":Landroid/view/View;
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1163
    add-int v10, v5, v6

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v11

    add-int/2addr v11, v9

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    move-result-object v1

    .line 1165
    .local v1, "below":Landroid/view/View;
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    .line 1166
    .local v2, "childCount":I
    if-lez v2, :cond_7b

    .line 1167
    invoke-direct {p0, v6, v9, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->correctTooHigh(III)V

    .line 1180
    :cond_7b
    :goto_7b
    if-nez v8, :cond_2a

    .line 1182
    if-eqz v0, :cond_a6

    move-object v8, v0

    .line 1183
    goto :goto_2a

    .line 1170
    .end local v0    # "above":Landroid/view/View;
    .end local v1    # "below":Landroid/view/View;
    .end local v2    # "childCount":I
    :cond_81
    add-int v10, v4, v6

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v11

    add-int/2addr v11, v9

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    move-result-object v1

    .line 1171
    .restart local v1    # "below":Landroid/view/View;
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1172
    add-int/lit8 v10, v5, -0x1

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v11

    sub-int/2addr v11, v9

    invoke-direct {p0, v10, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    move-result-object v0

    .line 1174
    .restart local v0    # "above":Landroid/view/View;
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    .line 1175
    .restart local v2    # "childCount":I
    if-lez v2, :cond_7b

    .line 1176
    invoke-direct {p0, v6, v9, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->correctTooLow(III)V

    goto :goto_7b

    :cond_a6
    move-object v8, v1

    .line 1185
    goto :goto_2a
.end method

.method private fillUp(II)Landroid/view/View;
    .registers 9
    .param p1, "pos"    # I
    .param p2, "nextBottom"    # I

    .prologue
    const/4 v5, 0x0

    .line 1017
    const/4 v1, 0x0

    .line 1019
    .local v1, "selectedView":Landroid/view/View;
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v0, v3, Landroid/graphics/Rect;->top:I

    .line 1021
    .local v0, "end":I
    :goto_8
    if-le p2, v0, :cond_31

    if-ltz p1, :cond_31

    .line 1023
    invoke-direct {p0, p1, p2, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v2

    .line 1024
    .local v2, "temp":Landroid/view/View;
    if-eqz v2, :cond_13

    .line 1025
    move-object v1, v2

    .line 1028
    :cond_13
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    sub-int p2, v3, v4

    .line 1030
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput p1, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1032
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    sub-int/2addr p1, v3

    .line 1033
    goto :goto_8

    .line 1035
    .end local v2    # "temp":Landroid/view/View;
    :cond_31
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v3, :cond_41

    .line 1036
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v4, p1, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1039
    :cond_41
    return-object v1
.end method

.method private getBottomSelectionPixel(IIII)I
    .registers 8
    .param p1, "childrenBottom"    # I
    .param p2, "fadingEdgeLength"    # I
    .param p3, "numColumns"    # I
    .param p4, "rowStart"    # I

    .prologue
    .line 1346
    move v0, p1

    .line 1347
    .local v0, "bottomSelectionPixel":I
    add-int v1, p4, p3

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_e

    .line 1348
    sub-int/2addr v0, p2

    .line 1350
    :cond_e
    return v0
.end method

.method private getTopSelectionPixel(III)I
    .registers 5
    .param p1, "childrenTop"    # I
    .param p2, "fadingEdgeLength"    # I
    .param p3, "rowStart"    # I

    .prologue
    .line 1363
    move v0, p1

    .line 1364
    .local v0, "topSelectionPixel":I
    if-lez p3, :cond_4

    .line 1365
    add-int/2addr v0, p2

    .line 1367
    :cond_4
    return v0
.end method

.method private makeRow(IIZ)Landroid/view/View;
    .registers 19
    .param p1, "startPos"    # I
    .param p2, "y"    # I
    .param p3, "flow"    # Z

    .prologue
    .line 953
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v8

    .line 954
    .local v8, "columnWidth":I
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v10

    .line 957
    .local v10, "horizontalSpacing":I
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_69

    move v0, v10

    :goto_1c
    add-int v4, v2, v0

    .line 960
    .local v4, "nextLeft":I
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v0, :cond_6b

    .line 961
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    add-int v0, v0, p1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 971
    .local v12, "last":I
    :cond_34
    :goto_34
    const/4 v14, 0x0

    .line 973
    .local v14, "selectedView":Landroid/view/View;
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->shouldShowSelector()Z

    move-result v9

    .line 974
    .local v9, "hasFocus":Z
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->touchModeDrawsInPressedState()Z

    move-result v11

    .line 975
    .local v11, "inClick":Z
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v13, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 977
    .local v13, "selectedPosition":I
    const/4 v7, 0x0

    .line 978
    .local v7, "child":Landroid/view/View;
    move/from16 v1, p1

    .local v1, "pos":I
    :goto_48
    if-ge v1, v12, :cond_99

    .line 980
    if-ne v1, v13, :cond_94

    const/4 v5, 0x1

    .line 983
    .local v5, "selected":Z
    :goto_4d
    if-eqz p3, :cond_96

    const/4 v6, -0x1

    .local v6, "where":I
    :goto_50
    move-object v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    .line 984
    invoke-virtual/range {v0 .. v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeAndAddView(IIZIZI)Landroid/view/View;

    move-result-object v7

    .line 986
    add-int/2addr v4, v8

    .line 987
    add-int/lit8 v0, v12, -0x1

    if-ge v1, v0, :cond_5f

    .line 988
    add-int/2addr v4, v10

    .line 991
    :cond_5f
    if-eqz v5, :cond_66

    if-nez v9, :cond_65

    if-eqz v11, :cond_66

    .line 992
    :cond_65
    move-object v14, v7

    .line 978
    :cond_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_48

    .line 957
    .end local v1    # "pos":I
    .end local v4    # "nextLeft":I
    .end local v5    # "selected":Z
    .end local v6    # "where":I
    .end local v7    # "child":Landroid/view/View;
    .end local v9    # "hasFocus":Z
    .end local v11    # "inClick":Z
    .end local v12    # "last":I
    .end local v13    # "selectedPosition":I
    .end local v14    # "selectedView":Landroid/view/View;
    :cond_69
    const/4 v0, 0x0

    goto :goto_1c

    .line 963
    .restart local v4    # "nextLeft":I
    :cond_6b
    add-int/lit8 v12, p1, 0x1

    .line 964
    .restart local v12    # "last":I
    const/4 v0, 0x0

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v2

    sub-int v2, p1, v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 966
    sub-int v0, v12, p1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v2

    if-ge v0, v2, :cond_34

    .line 967
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v0

    sub-int v2, v12, p1

    sub-int/2addr v0, v2

    add-int v2, v8, v10

    mul-int/2addr v0, v2

    add-int/2addr v4, v0

    goto :goto_34

    .line 980
    .restart local v1    # "pos":I
    .restart local v7    # "child":Landroid/view/View;
    .restart local v9    # "hasFocus":Z
    .restart local v11    # "inClick":Z
    .restart local v13    # "selectedPosition":I
    .restart local v14    # "selectedView":Landroid/view/View;
    :cond_94
    const/4 v5, 0x0

    goto :goto_4d

    .line 983
    .restart local v5    # "selected":Z
    :cond_96
    sub-int v6, v1, p1

    goto :goto_50

    .line 996
    .end local v5    # "selected":Z
    :cond_99
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v0, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$502(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)Landroid/view/View;

    .line 998
    if-eqz v14, :cond_ab

    .line 999
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$902(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)Landroid/view/View;

    .line 1002
    :cond_ab
    return-object v14
.end method

.method private moveSelection(III)Landroid/view/View;
    .registers 26
    .param p1, "delta"    # I
    .param p2, "childrenTop"    # I
    .param p3, "childrenBottom"    # I

    .prologue
    .line 1514
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getVerticalFadingEdgeLength()I

    move-result v5

    .line 1515
    .local v5, "fadingEdgeLength":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v16, v0

    .line 1516
    .local v16, "selectedPosition":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v7

    .line 1517
    .local v7, "numColumns":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v18

    .line 1521
    .local v18, "verticalSpacing":I
    const/4 v13, -0x1

    .line 1523
    .local v13, "rowEnd":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v19, v0

    if-nez v19, :cond_d5

    .line 1524
    sub-int v19, v16, p1

    sub-int v20, v16, p1

    rem-int v20, v20, v7

    sub-int v9, v19, v20

    .line 1526
    .local v9, "oldRowStart":I
    rem-int v19, v16, v7

    sub-int v14, v16, v19

    .line 1538
    .local v14, "rowStart":I
    :goto_45
    sub-int v12, v14, v9

    .line 1540
    .local v12, "rowDelta":I
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1, v5, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->getTopSelectionPixel(III)I

    move-result v17

    .line 1541
    .local v17, "topSelectionPixel":I
    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-direct {v0, v1, v5, v7, v14}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->getBottomSelectionPixel(IIII)I

    move-result v4

    .line 1545
    .local v4, "bottomSelectionPixel":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iput v14, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1550
    if-lez v12, :cond_149

    .line 1555
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v19

    if-nez v19, :cond_135

    const/4 v8, 0x0

    .line 1558
    .local v8, "oldBottom":I
    :goto_70
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v19, v0

    if-eqz v19, :cond_145

    move/from16 v19, v13

    :goto_80
    add-int v20, v8, v18

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    move/from16 v3, v21

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v15

    .line 1559
    .local v15, "sel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v11

    .line 1561
    .local v11, "referenceView":Landroid/view/View;
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-direct {v0, v11, v1, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustForBottomFadingEdge(Landroid/view/View;II)V

    .line 1584
    .end local v8    # "oldBottom":I
    :goto_a1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v19, v0

    if-nez v19, :cond_1e4

    .line 1585
    sub-int v19, v14, v7

    invoke-virtual {v11}, Landroid/view/View;->getTop()I

    move-result v20

    sub-int v20, v20, v18

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    .line 1586
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1587
    add-int v19, v14, v7

    invoke-virtual {v11}, Landroid/view/View;->getBottom()I

    move-result v20

    add-int v20, v20, v18

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 1594
    :goto_d4
    return-object v15

    .line 1528
    .end local v4    # "bottomSelectionPixel":I
    .end local v9    # "oldRowStart":I
    .end local v11    # "referenceView":Landroid/view/View;
    .end local v12    # "rowDelta":I
    .end local v14    # "rowStart":I
    .end local v15    # "sel":Landroid/view/View;
    .end local v17    # "topSelectionPixel":I
    :cond_d5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    add-int/lit8 v19, v19, -0x1

    sub-int v6, v19, v16

    .line 1530
    .local v6, "invertedSelection":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    add-int/lit8 v19, v19, -0x1

    rem-int v20, v6, v7

    sub-int v20, v6, v20

    sub-int v13, v19, v20

    .line 1531
    const/16 v19, 0x0

    sub-int v20, v13, v7

    add-int/lit8 v20, v20, 0x1

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 1533
    .restart local v14    # "rowStart":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    add-int/lit8 v19, v19, -0x1

    sub-int v20, v16, p1

    sub-int v6, v19, v20

    .line 1534
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    add-int/lit8 v19, v19, -0x1

    rem-int v20, v6, v7

    sub-int v20, v6, v20

    sub-int v9, v19, v20

    .line 1535
    .restart local v9    # "oldRowStart":I
    const/16 v19, 0x0

    sub-int v20, v9, v7

    add-int/lit8 v20, v20, 0x1

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->max(II)I

    move-result v9

    goto/16 :goto_45

    .line 1555
    .end local v6    # "invertedSelection":I
    .restart local v4    # "bottomSelectionPixel":I
    .restart local v12    # "rowDelta":I
    .restart local v17    # "topSelectionPixel":I
    :cond_135
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getBottom()I

    move-result v8

    goto/16 :goto_70

    .restart local v8    # "oldBottom":I
    :cond_145
    move/from16 v19, v14

    .line 1558
    goto/16 :goto_80

    .line 1562
    .end local v8    # "oldBottom":I
    :cond_149
    if-gez v12, :cond_19d

    .line 1566
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v19

    if-nez v19, :cond_18b

    const/4 v10, 0x0

    .line 1569
    .local v10, "oldTop":I
    :goto_158
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v19, v0

    if-eqz v19, :cond_19a

    move/from16 v19, v13

    :goto_168
    sub-int v20, v10, v18

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    move/from16 v3, v21

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v15

    .line 1570
    .restart local v15    # "sel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v11

    .line 1572
    .restart local v11    # "referenceView":Landroid/view/View;
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-direct {v0, v11, v1, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustForTopFadingEdge(Landroid/view/View;II)V

    goto/16 :goto_a1

    .line 1566
    .end local v10    # "oldTop":I
    .end local v11    # "referenceView":Landroid/view/View;
    .end local v15    # "sel":Landroid/view/View;
    :cond_18b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getTop()I

    move-result v10

    goto :goto_158

    .restart local v10    # "oldTop":I
    :cond_19a
    move/from16 v19, v14

    .line 1569
    goto :goto_168

    .line 1577
    .end local v10    # "oldTop":I
    :cond_19d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v19

    if-nez v19, :cond_1d2

    const/4 v10, 0x0

    .line 1580
    .restart local v10    # "oldTop":I
    :goto_1aa
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v19, v0

    if-eqz v19, :cond_1e1

    move/from16 v19, v13

    :goto_1ba
    const/16 v20, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-direct {v0, v1, v10, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->makeRow(IIZ)Landroid/view/View;

    move-result-object v15

    .line 1581
    .restart local v15    # "sel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v11

    .restart local v11    # "referenceView":Landroid/view/View;
    goto/16 :goto_a1

    .line 1577
    .end local v10    # "oldTop":I
    .end local v11    # "referenceView":Landroid/view/View;
    .end local v15    # "sel":Landroid/view/View;
    :cond_1d2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getTop()I

    move-result v10

    goto :goto_1aa

    .restart local v10    # "oldTop":I
    :cond_1e1
    move/from16 v19, v14

    .line 1580
    goto :goto_1ba

    .line 1589
    .end local v10    # "oldTop":I
    .restart local v11    # "referenceView":Landroid/view/View;
    .restart local v15    # "sel":Landroid/view/View;
    :cond_1e4
    add-int v19, v13, v7

    invoke-virtual {v11}, Landroid/view/View;->getBottom()I

    move-result v20

    add-int v20, v20, v18

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 1590
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    .line 1591
    add-int/lit8 v19, v14, -0x1

    invoke-virtual {v11}, Landroid/view/View;->getTop()I

    move-result v20

    sub-int v20, v20, v18

    move-object/from16 v0, p0

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    goto/16 :goto_d4
.end method

.method private pinToBottom(I)V
    .registers 7
    .param p1, "childrenBottom"    # I

    .prologue
    .line 1988
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 1989
    .local v1, "count":I
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v3, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v1

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-ne v3, v4, :cond_26

    .line 1990
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v0

    .line 1991
    .local v0, "bottom":I
    sub-int v2, p1, v0

    .line 1992
    .local v2, "offset":I
    if-lez v2, :cond_26

    .line 1993
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v3, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1996
    .end local v0    # "bottom":I
    .end local v2    # "offset":I
    :cond_26
    return-void
.end method

.method private pinToTop(I)V
    .registers 6
    .param p1, "childrenTop"    # I

    .prologue
    .line 1978
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-nez v2, :cond_1a

    .line 1979
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v1

    .line 1980
    .local v1, "top":I
    sub-int v0, p1, v1

    .line 1981
    .local v0, "offset":I
    if-gez v0, :cond_1a

    .line 1982
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v2, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->offsetChildrenTopAndBottom(I)V

    .line 1985
    .end local v0    # "offset":I
    .end local v1    # "top":I
    :cond_1a
    return-void
.end method

.method private setupChild(Landroid/view/View;IIZIZZI)V
    .registers 31
    .param p1, "child"    # Landroid/view/View;
    .param p2, "position"    # I
    .param p3, "y"    # I
    .param p4, "flow"    # Z
    .param p5, "childrenLeft"    # I
    .param p6, "selected"    # Z
    .param p7, "recycled"    # Z
    .param p8, "where"    # I

    .prologue
    .line 1895
    if-eqz p6, :cond_127

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->shouldShowSelector()Z

    move-result v19

    if-eqz v19, :cond_127

    const/4 v12, 0x1

    .line 1896
    .local v12, "isSelected":Z
    :goto_f
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isSelected()Z

    move-result v19

    move/from16 v0, v19

    if-eq v12, v0, :cond_12a

    const/16 v17, 0x1

    .line 1897
    .local v17, "updateChildSelected":Z
    :goto_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v13, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mTouchMode:I

    .line 1898
    .local v13, "mode":I
    if-lez v13, :cond_12e

    const/16 v19, 0x3

    move/from16 v0, v19

    if-ge v13, v0, :cond_12e

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mMotionPosition:I

    move/from16 v19, v0

    move/from16 v0, v19

    move/from16 v1, p2

    if-ne v0, v1, :cond_12e

    const/4 v11, 0x1

    .line 1900
    .local v11, "isPressed":Z
    :goto_3e
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isPressed()Z

    move-result v19

    move/from16 v0, v19

    if-eq v11, v0, :cond_131

    const/16 v16, 0x1

    .line 1902
    .local v16, "updateChildPressed":Z
    :goto_48
    if-eqz p7, :cond_52

    if-nez v17, :cond_52

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result v19

    if-eqz v19, :cond_135

    :cond_52
    const/4 v14, 0x1

    .line 1906
    .local v14, "needToMeasure":Z
    :goto_53
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    check-cast v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .line 1907
    .local v15, "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    if-nez v15, :cond_6c

    .line 1908
    new-instance v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .end local v15    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    const/16 v19, -0x1

    const/16 v20, -0x2

    const/16 v21, 0x0

    move/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    invoke-direct {v15, v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;-><init>(III)V

    .line 1911
    .restart local v15    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    :cond_6c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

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

    .line 1913
    if-eqz p7, :cond_138

    iget-boolean v0, v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->forceAdd:Z

    move/from16 v19, v0

    if-nez v19, :cond_138

    .line 1914
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    move/from16 v2, p8

    invoke-static {v0, v1, v2, v15}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1920
    :goto_9b
    if-eqz v17, :cond_ad

    .line 1921
    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Landroid/view/View;->setSelected(Z)V

    .line 1922
    if-eqz v12, :cond_ad

    .line 1923
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->requestFocus()Z

    .line 1927
    :cond_ad
    if-eqz v16, :cond_b4

    .line 1928
    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Landroid/view/View;->setPressed(Z)V

    .line 1931
    :cond_b4
    if-eqz v14, :cond_153

    .line 1932
    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v19 .. v20}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v19

    const/16 v20, 0x0

    iget v0, v15, Landroid/view/ViewGroup$LayoutParams;->height:I

    move/from16 v21, v0

    invoke-static/range {v19 .. v21}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v5

    .line 1935
    .local v5, "childHeightSpec":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    const/high16 v20, 0x40000000    # 2.0f

    invoke-static/range {v19 .. v20}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v19

    const/16 v20, 0x0

    iget v0, v15, Landroid/view/ViewGroup$LayoutParams;->width:I

    move/from16 v21, v0

    invoke-static/range {v19 .. v21}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v9

    .line 1937
    .local v9, "childWidthSpec":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v9, v5}, Landroid/view/View;->measure(II)V

    .line 1942
    .end local v5    # "childHeightSpec":I
    .end local v9    # "childWidthSpec":I
    :goto_e7
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v18

    .line 1943
    .local v18, "w":I
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    .line 1946
    .local v10, "h":I
    if-eqz p4, :cond_161

    move/from16 v8, p3

    .line 1948
    .local v8, "childTop":I
    :goto_f3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    and-int/lit8 v19, v19, 0x7

    packed-switch v19, :pswitch_data_1a4

    .line 1959
    :pswitch_102
    move/from16 v6, p5

    .line 1963
    .local v6, "childLeft":I
    :goto_104
    if-eqz v14, :cond_188

    .line 1964
    add-int v7, v6, v18

    .line 1965
    .local v7, "childRight":I
    add-int v4, v8, v10

    .line 1966
    .local v4, "childBottom":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v8, v7, v4}, Landroid/view/View;->layout(IIII)V

    .line 1972
    .end local v4    # "childBottom":I
    .end local v7    # "childRight":I
    :goto_10f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mCachingStarted:Z

    move/from16 v19, v0

    if-eqz v19, :cond_126

    .line 1973
    const/16 v19, 0x1

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 1975
    :cond_126
    return-void

    .line 1895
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

    .line 1896
    .restart local v12    # "isSelected":Z
    :cond_12a
    const/16 v17, 0x0

    goto/16 :goto_19

    .line 1898
    .restart local v13    # "mode":I
    .restart local v17    # "updateChildSelected":Z
    :cond_12e
    const/4 v11, 0x0

    goto/16 :goto_3e

    .line 1900
    .restart local v11    # "isPressed":Z
    :cond_131
    const/16 v16, 0x0

    goto/16 :goto_48

    .line 1902
    .restart local v16    # "updateChildPressed":Z
    :cond_135
    const/4 v14, 0x0

    goto/16 :goto_53

    .line 1916
    .restart local v14    # "needToMeasure":Z
    .restart local v15    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    :cond_138
    const/16 v19, 0x0

    move/from16 v0, v19

    iput-boolean v0, v15, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->forceAdd:Z

    .line 1917
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    const/16 v20, 0x1

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    move/from16 v2, p8

    move/from16 v3, v20

    invoke-static {v0, v1, v2, v15, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    goto/16 :goto_9b

    .line 1939
    :cond_153
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    move-object/from16 v1, p1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)V

    goto :goto_e7

    .line 1946
    .restart local v10    # "h":I
    .restart local v18    # "w":I
    :cond_161
    sub-int v8, p3, v10

    goto :goto_f3

    .line 1950
    .restart local v8    # "childTop":I
    :pswitch_164
    move/from16 v6, p5

    .line 1951
    .restart local v6    # "childLeft":I
    goto :goto_104

    .line 1953
    .end local v6    # "childLeft":I
    :pswitch_167
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    sub-int v19, v19, v18

    div-int/lit8 v19, v19, 0x2

    add-int v6, p5, v19

    .line 1954
    .restart local v6    # "childLeft":I
    goto :goto_104

    .line 1956
    .end local v6    # "childLeft":I
    :pswitch_178
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-static/range {v19 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v19

    add-int v19, v19, p5

    sub-int v6, v19, v18

    .line 1957
    .restart local v6    # "childLeft":I
    goto/16 :goto_104

    .line 1968
    :cond_188
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLeft()I

    move-result v19

    sub-int v19, v6, v19

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 1969
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTop()I

    move-result v19

    sub-int v19, v8, v19

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/view/View;->offsetTopAndBottom(I)V

    goto/16 :goto_10f

    .line 1948
    :pswitch_data_1a4
    .packed-switch 0x1
        :pswitch_167
        :pswitch_102
        :pswitch_164
        :pswitch_102
        :pswitch_178
    .end packed-switch
.end method


# virtual methods
.method protected arrowScroll(I)Z
    .registers 12
    .param p1, "direction"    # I

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x6

    .line 2035
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 2036
    .local v4, "selectedPosition":I
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v3

    .line 2041
    .local v3, "numColumns":I
    const/4 v2, 0x0

    .line 2043
    .local v2, "moved":Z
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v6, :cond_3b

    .line 2044
    div-int v6, v4, v3

    mul-int v5, v6, v3

    .line 2045
    .local v5, "startOfRowPos":I
    add-int v6, v5, v3

    add-int/lit8 v6, v6, -0x1

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 2052
    .local v0, "endOfRowPos":I
    :goto_25
    sparse-switch p1, :sswitch_data_ae

    .line 2083
    :cond_28
    :goto_28
    if-eqz v2, :cond_38

    .line 2084
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {p1}, Landroid/view/SoundEffectConstants;->getContantForFocusDirection(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->playSoundEffect(I)V

    .line 2085
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    .line 2088
    :cond_38
    if-eqz v2, :cond_3a

    .line 2092
    :cond_3a
    return v2

    .line 2047
    .end local v0    # "endOfRowPos":I
    .end local v5    # "startOfRowPos":I
    :cond_3b
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v6, v6, -0x1

    sub-int v1, v6, v4

    .line 2048
    .local v1, "invertedSelection":I
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v6, v6, -0x1

    div-int v7, v1, v3

    mul-int/2addr v7, v3

    sub-int v0, v6, v7

    .line 2049
    .restart local v0    # "endOfRowPos":I
    sub-int v6, v0, v3

    add-int/lit8 v6, v6, 0x1

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .restart local v5    # "startOfRowPos":I
    goto :goto_25

    .line 2054
    .end local v1    # "invertedSelection":I
    :sswitch_57
    if-lez v5, :cond_28

    .line 2055
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 2056
    sub-int v6, v4, v3

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->setSelectionInt(I)V

    .line 2057
    const/4 v2, 0x1

    goto :goto_28

    .line 2061
    :sswitch_68
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v6, v6, -0x1

    if-ge v0, v6, :cond_28

    .line 2062
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 2063
    add-int v6, v4, v3

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->setSelectionInt(I)V

    .line 2064
    const/4 v2, 0x1

    goto :goto_28

    .line 2068
    :sswitch_85
    if-le v4, v5, :cond_28

    .line 2069
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 2070
    add-int/lit8 v6, v4, -0x1

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->setSelectionInt(I)V

    .line 2071
    const/4 v2, 0x1

    goto :goto_28

    .line 2075
    :sswitch_96
    if-ge v4, v0, :cond_28

    .line 2076
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iput v8, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 2077
    add-int/lit8 v6, v4, 0x1

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v7, v7, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->setSelectionInt(I)V

    .line 2078
    const/4 v2, 0x1

    goto/16 :goto_28

    .line 2052
    :sswitch_data_ae
    .sparse-switch
        0x11 -> :sswitch_85
        0x21 -> :sswitch_57
        0x42 -> :sswitch_96
        0x82 -> :sswitch_68
    .end sparse-switch
.end method

.method protected fillGap(Z)V
    .registers 9
    .param p1, "down"    # Z

    .prologue
    .line 890
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v1

    .line 891
    .local v1, "numColumns":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v4

    .line 893
    .local v4, "verticalSpacing":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 895
    .local v0, "count":I
    if-eqz p1, :cond_47

    .line 896
    if-lez v0, :cond_40

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    add-int/lit8 v6, v0, -0x1

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v5

    add-int v3, v5, v4

    .line 898
    .local v3, "startOffset":I
    :goto_24
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int v2, v5, v0

    .line 899
    .local v2, "position":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v5, :cond_33

    .line 900
    add-int/lit8 v5, v1, -0x1

    add-int/2addr v2, v5

    .line 902
    :cond_33
    invoke-direct {p0, v2, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillDown(II)Landroid/view/View;

    .line 903
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    invoke-direct {p0, v1, v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->correctTooHigh(III)V

    .line 916
    :goto_3f
    return-void

    .line 896
    .end local v2    # "position":I
    .end local v3    # "startOffset":I
    :cond_40
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->getListPaddingTop()I

    move-result v3

    goto :goto_24

    .line 905
    :cond_47
    if-lez v0, :cond_6e

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v5

    sub-int v3, v5, v4

    .line 907
    .restart local v3    # "startOffset":I
    :goto_56
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v2, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 908
    .restart local v2    # "position":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v5, :cond_7d

    .line 909
    sub-int/2addr v2, v1

    .line 913
    :goto_61
    invoke-direct {p0, v2, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    .line 914
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    invoke-direct {p0, v1, v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->correctTooLow(III)V

    goto :goto_3f

    .line 905
    .end local v2    # "position":I
    .end local v3    # "startOffset":I
    :cond_6e
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->getListPaddingBottom()I

    move-result v6

    sub-int v3, v5, v6

    goto :goto_56

    .line 911
    .restart local v2    # "position":I
    .restart local v3    # "startOffset":I
    :cond_7d
    add-int/lit8 v2, v2, -0x1

    goto :goto_61
.end method

.method protected isCandidateSelection(II)Z
    .registers 11
    .param p1, "childIndex"    # I
    .param p2, "direction"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 2105
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 2106
    .local v0, "count":I
    add-int/lit8 v6, v0, -0x1

    sub-int v1, v6, p1

    .line 2111
    .local v1, "invertedIndex":I
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v6, :cond_34

    .line 2112
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v6

    rem-int v6, p1, v6

    sub-int v3, p1, v6

    .line 2113
    .local v3, "rowStart":I
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v6

    add-int/2addr v6, v3

    add-int/lit8 v6, v6, -0x1

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 2119
    .local v2, "rowEnd":I
    :goto_29
    sparse-switch p2, :sswitch_data_72

    .line 2140
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT, FOCUS_FORWARD, FOCUS_BACKWARD}"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 2115
    .end local v2    # "rowEnd":I
    .end local v3    # "rowStart":I
    :cond_34
    add-int/lit8 v6, v0, -0x1

    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v7

    rem-int v7, v1, v7

    sub-int v7, v1, v7

    sub-int v2, v6, v7

    .line 2116
    .restart local v2    # "rowEnd":I
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v6

    sub-int v6, v2, v6

    add-int/lit8 v6, v6, 0x1

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .restart local v3    # "rowStart":I
    goto :goto_29

    .line 2123
    :sswitch_51
    if-ne p1, v3, :cond_54

    .line 2138
    :cond_53
    :goto_53
    return v4

    :cond_54
    move v4, v5

    .line 2123
    goto :goto_53

    .line 2126
    :sswitch_56
    if-eqz v3, :cond_53

    move v4, v5

    goto :goto_53

    .line 2129
    :sswitch_5a
    if-eq p1, v2, :cond_53

    move v4, v5

    goto :goto_53

    .line 2132
    :sswitch_5e
    add-int/lit8 v6, v0, -0x1

    if-eq v2, v6, :cond_53

    move v4, v5

    goto :goto_53

    .line 2135
    :sswitch_64
    if-ne p1, v3, :cond_68

    if-eqz v3, :cond_53

    :cond_68
    move v4, v5

    goto :goto_53

    .line 2138
    :sswitch_6a
    if-ne p1, v2, :cond_70

    add-int/lit8 v6, v0, -0x1

    if-eq v2, v6, :cond_53

    :cond_70
    move v4, v5

    goto :goto_53

    .line 2119
    :sswitch_data_72
    .sparse-switch
        0x1 -> :sswitch_6a
        0x2 -> :sswitch_64
        0x11 -> :sswitch_5a
        0x21 -> :sswitch_5e
        0x42 -> :sswitch_51
        0x82 -> :sswitch_56
    .end sparse-switch
.end method

.method protected layoutChildren()V
    .registers 22

    .prologue
    .line 1674
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v6, v0, Landroid/graphics/Rect;->top:I

    .line 1675
    .local v6, "childrenTop":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getBottom()I

    move-result v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getTop()I

    move-result v19

    sub-int v18, v18, v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v19, v0

    sub-int v5, v18, v19

    .line 1677
    .local v5, "childrenBottom":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    .line 1679
    .local v4, "childCount":I
    const/4 v8, 0x0

    .line 1682
    .local v8, "delta":I
    const/4 v15, 0x0

    .line 1683
    .local v15, "oldSel":Landroid/view/View;
    const/4 v14, 0x0

    .line 1684
    .local v14, "oldFirst":Landroid/view/View;
    const/4 v13, 0x0

    .line 1687
    .local v13, "newSel":Landroid/view/View;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    move/from16 v18, v0

    packed-switch v18, :pswitch_data_42c

    .line 1706
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v19, v0

    sub-int v11, v18, v19

    .line 1707
    .local v11, "index":I
    if-ltz v11, :cond_81

    if-ge v11, v4, :cond_81

    .line 1708
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v15

    .line 1712
    :cond_81
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    .line 1715
    .end local v11    # "index":I
    :cond_8d
    :goto_8d
    :pswitch_8d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v7, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    .line 1716
    .local v7, "dataChanged":Z
    if-eqz v7, :cond_a2

    .line 1717
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->handleDataChanged()V

    .line 1722
    :cond_a2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    if-nez v18, :cond_118

    .line 1723
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->resetList()V

    .line 1724
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    .line 1827
    .end local v6    # "childrenTop":I
    :goto_c2
    return-void

    .line 1689
    .end local v7    # "dataChanged":Z
    .restart local v6    # "childrenTop":I
    :pswitch_c3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v19, v0

    sub-int v11, v18, v19

    .line 1690
    .restart local v11    # "index":I
    if-ltz v11, :cond_8d

    if-ge v11, v4, :cond_8d

    .line 1691
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    goto :goto_8d

    .line 1700
    .end local v11    # "index":I
    :pswitch_ee
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v18, v0

    if-ltz v18, :cond_8d

    .line 1701
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v19, v0

    sub-int v8, v18, v19

    goto/16 :goto_8d

    .line 1728
    .restart local v7    # "dataChanged":Z
    :cond_118
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setSelectedPositionInt(I)V

    .line 1732
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v9, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1733
    .local v9, "firstPosition":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    move-object/from16 v16, v0

    .line 1735
    .local v16, "recycleBin":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;
    if-eqz v7, :cond_15e

    .line 1736
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_146
    if-ge v10, v4, :cond_163

    .line 1737
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->addScrapView(Landroid/view/View;)V

    .line 1736
    add-int/lit8 v10, v10, 0x1

    goto :goto_146

    .line 1740
    .end local v10    # "i":I
    :cond_15e
    move-object/from16 v0, v16

    invoke-virtual {v0, v4, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->fillActiveViews(II)V

    .line 1745
    :cond_163
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V

    .line 1747
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    move/from16 v18, v0

    packed-switch v18, :pswitch_data_43c

    .line 1775
    if-nez v4, :cond_328

    .line 1776
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    move/from16 v18, v0

    if-nez v18, :cond_2e6

    .line 1777
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v18, v0

    if-eqz v18, :cond_1ab

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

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

    .line 1779
    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillFromTop(I)Landroid/view/View;

    move-result-object v17

    .line 1801
    .end local v6    # "childrenTop":I
    .local v17, "sel":Landroid/view/View;
    :goto_1ba
    invoke-virtual/range {v16 .. v16}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->scrapActiveViews()V

    .line 1803
    if-eqz v17, :cond_3b8

    .line 1804
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->positionSelector(Landroid/view/View;)V

    .line 1805
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v17 .. v17}, Landroid/view/View;->getTop()I

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mSelectedTop:I

    .line 1814
    :cond_1dc
    :goto_1dc
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 1815
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput-boolean v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    .line 1816
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput-boolean v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 1817
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 1819
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->updateScrollIndicators()V

    .line 1821
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    if-lez v18, :cond_23b

    .line 1822
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkSelectionChanged()V

    .line 1825
    :cond_23b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    goto/16 :goto_c2

    .line 1749
    .end local v17    # "sel":Landroid/view/View;
    .restart local v6    # "childrenTop":I
    :pswitch_246
    if-eqz v13, :cond_256

    .line 1750
    invoke-virtual {v13}, Landroid/view/View;->getTop()I

    move-result v18

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v6, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillFromSelection(III)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 1752
    .end local v17    # "sel":Landroid/view/View;
    :cond_256
    move-object/from16 v0, p0

    invoke-direct {v0, v6, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillSelection(II)Landroid/view/View;

    move-result-object v17

    .line 1754
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 1756
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_25e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 1757
    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillFromTop(I)Landroid/view/View;

    move-result-object v17

    .line 1758
    .restart local v17    # "sel":Landroid/view/View;
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    goto/16 :goto_1ba

    .line 1761
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_277
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v18, v18, -0x1

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillUp(II)Landroid/view/View;

    move-result-object v17

    .line 1762
    .restart local v17    # "sel":Landroid/view/View;
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->adjustViewsUpOrDown()V

    goto/16 :goto_1ba

    .line 1765
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_292
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .line 1766
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 1768
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_2b6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .line 1769
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 1772
    .end local v17    # "sel":Landroid/view/View;
    :pswitch_2da
    move-object/from16 v0, p0

    invoke-direct {v0, v8, v6, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->moveSelection(III)Landroid/view/View;

    move-result-object v17

    .line 1773
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 1777
    .end local v17    # "sel":Landroid/view/View;
    :cond_2e2
    const/16 v18, 0x0

    goto/16 :goto_1ad

    .line 1781
    :cond_2e6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v18, v0

    add-int/lit8 v12, v18, -0x1

    .line 1782
    .local v12, "last":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v18, v0

    if-eqz v18, :cond_314

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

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

    .line 1784
    move-object/from16 v0, p0

    invoke-direct {v0, v12, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillFromBottom(II)Landroid/view/View;

    move-result-object v17

    .line 1785
    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .end local v17    # "sel":Landroid/view/View;
    :cond_325
    move/from16 v18, v12

    .line 1782
    goto :goto_316

    .line 1787
    .end local v12    # "last":I
    :cond_328
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    if-ltz v18, :cond_371

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_371

    .line 1788
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    move/from16 v18, v0

    if-nez v15, :cond_36c

    .end local v6    # "childrenTop":I
    :goto_362
    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .end local v17    # "sel":Landroid/view/View;
    .restart local v6    # "childrenTop":I
    :cond_36c
    invoke-virtual {v15}, Landroid/view/View;->getTop()I

    move-result v6

    goto :goto_362

    .line 1790
    :cond_371
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    move/from16 v19, v0

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_3ac

    .line 1791
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v18, v0

    if-nez v14, :cond_3a7

    .end local v6    # "childrenTop":I
    :goto_39d
    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .end local v17    # "sel":Landroid/view/View;
    .restart local v6    # "childrenTop":I
    :cond_3a7
    invoke-virtual {v14}, Landroid/view/View;->getTop()I

    move-result v6

    goto :goto_39d

    .line 1794
    :cond_3ac
    const/16 v18, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v1, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->fillSpecific(II)Landroid/view/View;

    move-result-object v17

    .restart local v17    # "sel":Landroid/view/View;
    goto/16 :goto_1ba

    .line 1806
    .end local v6    # "childrenTop":I
    :cond_3b8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mTouchMode:I

    move/from16 v18, v0

    if-lez v18, :cond_40d

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mTouchMode:I

    move/from16 v18, v0

    const/16 v19, 0x3

    move/from16 v0, v18

    move/from16 v1, v19

    if-ge v0, v1, :cond_40d

    .line 1807
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mMotionPosition:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    move/from16 v20, v0

    sub-int v19, v19, v20

    invoke-virtual/range {v18 .. v19}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1808
    .local v3, "child":Landroid/view/View;
    if-eqz v3, :cond_1dc

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->positionSelector(Landroid/view/View;)V

    goto/16 :goto_1dc

    .line 1810
    .end local v3    # "child":Landroid/view/View;
    :cond_40d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mSelectedTop:I

    .line 1811
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mSelectorRect:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Rect;->setEmpty()V

    goto/16 :goto_1dc

    .line 1687
    :pswitch_data_42c
    .packed-switch 0x1
        :pswitch_8d
        :pswitch_c3
        :pswitch_8d
        :pswitch_8d
        :pswitch_8d
        :pswitch_ee
    .end packed-switch

    .line 1747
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
    .param p2, "y"    # I
    .param p3, "flow"    # Z
    .param p4, "childrenLeft"    # I
    .param p5, "selected"    # Z
    .param p6, "where"    # I

    .prologue
    .line 865
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    if-nez v0, :cond_1e

    .line 867
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->getActiveView(I)Landroid/view/View;

    move-result-object v1

    .line 868
    .local v1, "child":Landroid/view/View;
    if-eqz v1, :cond_1e

    .line 871
    const/4 v7, 0x1

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->setupChild(Landroid/view/View;IIZIZZI)V

    move-object v9, v1

    .line 884
    .end local v1    # "child":Landroid/view/View;
    .local v9, "child":Landroid/view/View;
    :goto_1d
    return-object v9

    .line 879
    .end local v9    # "child":Landroid/view/View;
    :cond_1e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-object v2, v2, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mIsScrap:[Z

    invoke-virtual {v0, p1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object v1

    .line 882
    .restart local v1    # "child":Landroid/view/View;
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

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

    invoke-direct/range {v0 .. v8}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->setupChild(Landroid/view/View;IIZIZZI)V

    move-object v9, v1

    .line 884
    .end local v1    # "child":Landroid/view/View;
    .restart local v9    # "child":Landroid/view/View;
    goto :goto_1d
.end method

.method protected onMeasure(II)V
    .registers 23
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 1599
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v15

    .line 1600
    .local v15, "widthMode":I
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v9

    .line 1601
    .local v9, "heightMode":I
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v16

    .line 1602
    .local v16, "widthSize":I
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v10

    .line 1604
    .local v10, "heightSize":I
    if-nez v15, :cond_5c

    .line 1605
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    if-lez v17, :cond_1fe

    .line 1606
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v18, v0

    add-int v17, v17, v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->right:I

    move/from16 v18, v0

    add-int v16, v17, v18

    .line 1610
    :goto_50
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Landroid/view/View;->getVerticalScrollbarWidth()I

    move-result v17

    add-int v16, v16, v17

    .line 1613
    :cond_5c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    sub-int v17, v16, v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->right:I

    move/from16 v18, v0

    sub-int v6, v17, v18

    .line 1614
    .local v6, "childWidth":I
    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->determineColumns(I)V

    .line 1616
    const/4 v4, 0x0

    .line 1618
    .local v4, "childHeight":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v17, v0

    if-nez v17, :cond_226

    const/16 v17, 0x0

    :goto_a0
    move/from16 v0, v17

    move-object/from16 v1, v18

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    .line 1619
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v8, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    .line 1620
    .local v8, "count":I
    if-lez v8, :cond_15c

    .line 1621
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mIsScrap:[Z

    move-object/from16 v19, v0

    invoke-virtual/range {v17 .. v19}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->obtainView(I[Z)Landroid/view/View;

    move-result-object v3

    .line 1623
    .local v3, "child":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .line 1624
    .local v14, "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    if-nez v14, :cond_e6

    .line 1625
    new-instance v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .end local v14    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    const/16 v17, -0x1

    const/16 v18, -0x2

    const/16 v19, 0x0

    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v14, v0, v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;-><init>(III)V

    .line 1627
    .restart local v14    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    invoke-virtual {v3, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1629
    :cond_e6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-interface/range {v17 .. v18}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v17

    move/from16 v0, v17

    iput v0, v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    .line 1630
    const/16 v17, 0x1

    move/from16 v0, v17

    iput-boolean v0, v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->forceAdd:Z

    .line 1632
    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v17 .. v18}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v17

    const/16 v18, 0x0

    iget v0, v14, Landroid/view/ViewGroup$LayoutParams;->height:I

    move/from16 v19, v0

    invoke-static/range {v17 .. v19}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v5

    .line 1634
    .local v5, "childHeightSpec":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    const/high16 v18, 0x40000000    # 2.0f

    invoke-static/range {v17 .. v18}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v17

    const/16 v18, 0x0

    iget v0, v14, Landroid/view/ViewGroup$LayoutParams;->width:I

    move/from16 v19, v0

    invoke-static/range {v17 .. v19}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v7

    .line 1636
    .local v7, "childWidthSpec":I
    invoke-virtual {v3, v7, v5}, Landroid/view/View;->measure(II)V

    .line 1638
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    .line 1640
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    move-object/from16 v17, v0

    iget v0, v14, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v17

    if-eqz v17, :cond_15c

    .line 1641
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->addScrapView(Landroid/view/View;)V

    .line 1645
    .end local v3    # "child":Landroid/view/View;
    .end local v5    # "childHeightSpec":I
    .end local v7    # "childWidthSpec":I
    .end local v14    # "p":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    :cond_15c
    if-nez v9, :cond_194

    .line 1646
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v18, v0

    add-int v17, v17, v18

    add-int v17, v17, v4

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getVerticalFadingEdgeLength()I

    move-result v18

    mul-int/lit8 v18, v18, 0x2

    add-int v10, v17, v18

    .line 1650
    :cond_194
    const/high16 v17, -0x80000000

    move/from16 v0, v17

    if-ne v9, v0, :cond_1e4

    .line 1651
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v18, v0

    add-int v13, v17, v18

    .line 1653
    .local v13, "ourSize":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v12

    .line 1654
    .local v12, "numColumns":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_1cb
    if-ge v11, v8, :cond_1e3

    .line 1655
    add-int/2addr v13, v4

    .line 1656
    add-int v17, v11, v12

    move/from16 v0, v17

    if-ge v0, v8, :cond_1e0

    .line 1657
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v17

    add-int v13, v13, v17

    .line 1659
    :cond_1e0
    if-lt v13, v10, :cond_238

    .line 1660
    move v13, v10

    .line 1664
    :cond_1e3
    move v10, v13

    .line 1667
    .end local v11    # "i":I
    .end local v12    # "numColumns":I
    .end local v13    # "ourSize":I
    :cond_1e4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move/from16 v1, v16

    invoke-static {v0, v1, v10}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$1400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;II)V

    .line 1668
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move/from16 v0, p1

    move-object/from16 v1, v17

    iput v0, v1, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mWidthMeasureSpec:I

    .line 1670
    return-void

    .line 1608
    .end local v4    # "childHeight":I
    .end local v6    # "childWidth":I
    .end local v8    # "count":I
    :cond_1fe
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mListPadding:Landroid/graphics/Rect;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Landroid/graphics/Rect;->right:I

    move/from16 v18, v0

    add-int v16, v17, v18

    goto/16 :goto_50

    .line 1618
    .restart local v4    # "childHeight":I
    .restart local v6    # "childWidth":I
    :cond_226
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Landroid/widget/ListAdapter;->getCount()I

    move-result v17

    goto/16 :goto_a0

    .line 1654
    .restart local v8    # "count":I
    .restart local v11    # "i":I
    .restart local v12    # "numColumns":I
    .restart local v13    # "ourSize":I
    :cond_238
    add-int/2addr v11, v12

    goto :goto_1cb
.end method

.method protected setSelectionInt(I)V
    .registers 9
    .param p1, "position"    # I

    .prologue
    .line 2005
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v4, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    .line 2007
    .local v4, "previousSelectedPosition":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 2008
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-virtual {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->layoutChildren()V

    .line 2010
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v5, :cond_41

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v5, v5, -0x1

    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v6, v6, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    sub-int v0, v5, v6

    .line 2012
    .local v0, "next":I
    :goto_20
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget-boolean v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v5, :cond_46

    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v5, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v5, v5, -0x1

    sub-int v2, v5, v4

    .line 2015
    .local v2, "previous":I
    :goto_2e
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    div-int v1, v0, v5

    .line 2016
    .local v1, "nextRow":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    invoke-static {v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I

    move-result v5

    div-int v3, v2, v5

    .line 2018
    .local v3, "previousRow":I
    if-eq v1, v3, :cond_40

    .line 2022
    :cond_40
    return-void

    .line 2010
    .end local v0    # "next":I
    .end local v1    # "nextRow":I
    .end local v2    # "previous":I
    .end local v3    # "previousRow":I
    :cond_41
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    iget v0, v5, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    goto :goto_20

    .restart local v0    # "next":I
    :cond_46
    move v2, v4

    .line 2012
    goto :goto_2e
.end method
