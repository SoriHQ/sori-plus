.class public abstract Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;
.super Landroid/view/ViewGroup;
.source "TwoWayAdapterView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$1;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$AdapterContextMenuInfo;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemLongClickListener;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/widget/Adapter;",
        ">",
        "Landroid/view/ViewGroup;"
    }
.end annotation


# static fields
.field public static final INVALID_POSITION:I = -0x1

.field public static final INVALID_ROW_ID:J = -0x8000000000000000L

.field public static final ITEM_VIEW_TYPE_HEADER_OR_FOOTER:I = -0x2

.field public static final ITEM_VIEW_TYPE_IGNORE:I = -0x1

.field static final SYNC_FIRST_POSITION:I = 0x1

.field static final SYNC_MAX_DURATION_MILLIS:I = 0x64

.field static final SYNC_SELECTED_POSITION:I


# instance fields
.field mBlockLayoutRequests:Z

.field protected mContext:Landroid/content/Context;

.field mDataChanged:Z

.field private mDesiredFocusableInTouchModeState:Z

.field private mDesiredFocusableState:Z

.field private mEmptyView:Landroid/view/View;

.field mFirstPosition:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field mInLayout:Z

.field protected mIsVertical:Z

.field mItemCount:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field private mLayoutHeight:I

.field private mLayoutWidth:I

.field mNeedSync:Z

.field mNextSelectedPosition:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field mNextSelectedRowId:J

.field mOldItemCount:I

.field mOldSelectedPosition:I

.field mOldSelectedRowId:J

.field mOnItemClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

.field mOnItemLongClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemLongClickListener;

.field mOnItemSelectedListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

.field mSelectedPosition:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
    .end annotation
.end field

.field mSelectedRowId:J

.field private mSelectionNotifier:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView",
            "<TT;>.SelectionNotifier;"
        }
    .end annotation
.end field

.field mSpecificTop:I

.field mSyncMode:I

.field mSyncPosition:I

.field mSyncRowId:J

.field mSyncSize:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v4, -0x1

    const-wide/high16 v2, -0x8000000000000000L

    const/4 v1, 0x0

    .line 249
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mContext:Landroid/content/Context;

    .line 78
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    .line 83
    iput v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 100
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    .line 110
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 147
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mInLayout:Z

    .line 173
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    .line 179
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    .line 184
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 190
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedRowId:J

    .line 222
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedPosition:I

    .line 227
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedRowId:J

    .line 246
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    .line 250
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mContext:Landroid/content/Context;

    .line 251
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v4, -0x1

    const-wide/high16 v2, -0x8000000000000000L

    const/4 v1, 0x0

    .line 254
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mContext:Landroid/content/Context;

    .line 78
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    .line 83
    iput v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 100
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    .line 110
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 147
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mInLayout:Z

    .line 173
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    .line 179
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    .line 184
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 190
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedRowId:J

    .line 222
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedPosition:I

    .line 227
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedRowId:J

    .line 246
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    .line 255
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mContext:Landroid/content/Context;

    .line 256
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v4, -0x1

    const-wide/high16 v2, -0x8000000000000000L

    const/4 v1, 0x0

    .line 259
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mContext:Landroid/content/Context;

    .line 78
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    .line 83
    iput v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    .line 100
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    .line 110
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 147
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mInLayout:Z

    .line 173
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    .line 179
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    .line 184
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 190
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedRowId:J

    .line 222
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedPosition:I

    .line 227
    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedRowId:J

    .line 246
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    .line 260
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mContext:Landroid/content/Context;

    .line 261
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;

    .prologue
    .line 59
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->fireOnSelected()V

    return-void
.end method

.method private fireOnSelected()V
    .registers 7

    .prologue
    .line 897
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemSelectedListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

    if-nez v0, :cond_5

    .line 908
    :goto_4
    return-void

    .line 900
    :cond_5
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getSelectedItemPosition()I

    move-result v3

    .line 901
    .local v3, "selection":I
    if-ltz v3, :cond_1e

    .line 902
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getSelectedView()Landroid/view/View;

    move-result-object v2

    .line 903
    .local v2, "v":Landroid/view/View;
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemSelectedListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v1

    invoke-interface {v1, v3}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v4

    move-object v1, p0

    invoke-interface/range {v0 .. v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;->onItemSelected(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;Landroid/view/View;IJ)V

    goto :goto_4

    .line 906
    .end local v2    # "v":Landroid/view/View;
    :cond_1e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemSelectedListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

    invoke-interface {v0, p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;->onNothingSelected(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;)V

    goto :goto_4
.end method

.method private updateEmptyStatus(Z)V
    .registers 8
    .param p1, "empty"    # Z

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 740
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->isInFilterMode()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 741
    const/4 p1, 0x0

    .line 744
    :cond_a
    if-eqz p1, :cond_35

    .line 745
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_31

    .line 746
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 747
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 756
    :goto_18
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    if-eqz v0, :cond_30

    .line 757
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->onLayout(ZIIII)V

    .line 763
    :cond_30
    :goto_30
    return-void

    .line 750
    :cond_31
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_18

    .line 760
    :cond_35
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mEmptyView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 761
    :cond_3e
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_30
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .registers 4
    .param p1, "child"    # Landroid/view/View;

    .prologue
    .line 467
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "addView(View) is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addView(Landroid/view/View;I)V
    .registers 5
    .param p1, "child"    # Landroid/view/View;
    .param p2, "index"    # I

    .prologue
    .line 480
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "addView(View, int) is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 6
    .param p1, "child"    # Landroid/view/View;
    .param p2, "index"    # I
    .param p3, "params"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 508
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "addView(View, int, LayoutParams) is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 5
    .param p1, "child"    # Landroid/view/View;
    .param p2, "params"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 493
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "addView(View, LayoutParams) is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected canAnimate()Z
    .registers 2

    .prologue
    .line 942
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-super {p0}, Landroid/view/ViewGroup;->canAnimate()Z

    move-result v0

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-lez v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method checkFocus()V
    .registers 7

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 721
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 722
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    if-eqz v0, :cond_e

    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v3

    if-nez v3, :cond_3d

    :cond_e
    move v1, v4

    .line 723
    .local v1, "empty":Z
    :goto_f
    if-eqz v1, :cond_17

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->isInFilterMode()Z

    move-result v3

    if-eqz v3, :cond_3f

    :cond_17
    move v2, v4

    .line 727
    .local v2, "focusable":Z
    :goto_18
    if-eqz v2, :cond_41

    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDesiredFocusableInTouchModeState:Z

    if-eqz v3, :cond_41

    move v3, v4

    :goto_1f
    invoke-super {p0, v3}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 728
    if-eqz v2, :cond_43

    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDesiredFocusableState:Z

    if-eqz v3, :cond_43

    move v3, v4

    :goto_29
    invoke-super {p0, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 729
    iget-object v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mEmptyView:Landroid/view/View;

    if-eqz v3, :cond_3c

    .line 730
    if-eqz v0, :cond_38

    invoke-interface {v0}, Landroid/widget/Adapter;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_39

    :cond_38
    move v5, v4

    :cond_39
    invoke-direct {p0, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->updateEmptyStatus(Z)V

    .line 732
    :cond_3c
    return-void

    .end local v1    # "empty":Z
    .end local v2    # "focusable":Z
    :cond_3d
    move v1, v5

    .line 722
    goto :goto_f

    .restart local v1    # "empty":Z
    :cond_3f
    move v2, v5

    .line 723
    goto :goto_18

    .restart local v2    # "focusable":Z
    :cond_41
    move v3, v5

    .line 727
    goto :goto_1f

    :cond_43
    move v3, v5

    .line 728
    goto :goto_29
.end method

.method checkSelectionChanged()V
    .registers 5

    .prologue
    .line 1009
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedPosition:I

    if-ne v0, v1, :cond_e

    iget-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedRowId:J

    iget-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedRowId:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_19

    .line 1010
    :cond_e
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->selectionChanged()V

    .line 1011
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedPosition:I

    .line 1012
    iget-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedRowId:J

    iput-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedRowId:J

    .line 1014
    :cond_19
    return-void
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray",
            "<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 800
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    .local p1, "container":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/Parcelable;>;"
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->dispatchThawSelfOnly(Landroid/util/SparseArray;)V

    .line 801
    return-void
.end method

.method protected dispatchSaveInstanceState(Landroid/util/SparseArray;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray",
            "<",
            "Landroid/os/Parcelable;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 792
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    .local p1, "container":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/Parcelable;>;"
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->dispatchFreezeSelfOnly(Landroid/util/SparseArray;)V

    .line 793
    return-void
.end method

.method findSyncPosition()I
    .registers 20

    .prologue
    .line 1025
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    move-object/from16 v0, p0

    iget v2, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    .line 1027
    .local v2, "count":I
    if-nez v2, :cond_8

    .line 1028
    const/4 v14, -0x1

    .line 1100
    :cond_7
    :goto_7
    return v14

    .line 1031
    :cond_8
    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    .line 1032
    .local v8, "idToMatch":J
    move-object/from16 v0, p0

    iget v14, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncPosition:I

    .line 1035
    .local v14, "seed":I
    const-wide/high16 v15, -0x8000000000000000L

    cmp-long v15, v8, v15

    if-nez v15, :cond_18

    .line 1036
    const/4 v14, -0x1

    goto :goto_7

    .line 1040
    :cond_18
    const/4 v15, 0x0

    invoke-static {v15, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 1041
    add-int/lit8 v15, v2, -0x1

    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 1043
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    const-wide/16 v17, 0x64

    add-long v3, v15, v17

    .line 1048
    .local v3, "endTime":J
    move v5, v14

    .line 1051
    .local v5, "first":I
    move v10, v14

    .line 1054
    .local v10, "last":I
    const/4 v11, 0x0

    .line 1064
    .local v11, "next":Z
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v1

    .line 1065
    .local v1, "adapter":Landroid/widget/Adapter;, "TT;"
    if-nez v1, :cond_40

    .line 1066
    const/4 v14, -0x1

    goto :goto_7

    .line 1084
    .local v6, "hitFirst":Z
    .local v7, "hitLast":Z
    .local v12, "rowId":J
    :cond_36
    if-nez v6, :cond_3c

    if-eqz v11, :cond_62

    if-nez v7, :cond_62

    .line 1086
    :cond_3c
    add-int/lit8 v10, v10, 0x1

    .line 1087
    move v14, v10

    .line 1089
    const/4 v11, 0x0

    .line 1069
    .end local v6    # "hitFirst":Z
    .end local v7    # "hitLast":Z
    .end local v12    # "rowId":J
    :cond_40
    :goto_40
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    cmp-long v15, v15, v3

    if-gtz v15, :cond_5c

    .line 1070
    invoke-interface {v1, v14}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v12

    .line 1071
    .restart local v12    # "rowId":J
    cmp-long v15, v12, v8

    if-eqz v15, :cond_7

    .line 1076
    add-int/lit8 v15, v2, -0x1

    if-ne v10, v15, :cond_5e

    const/4 v7, 0x1

    .line 1077
    .restart local v7    # "hitLast":Z
    :goto_55
    if-nez v5, :cond_60

    const/4 v6, 0x1

    .line 1079
    .restart local v6    # "hitFirst":Z
    :goto_58
    if-eqz v7, :cond_36

    if-eqz v6, :cond_36

    .line 1100
    .end local v6    # "hitFirst":Z
    .end local v7    # "hitLast":Z
    .end local v12    # "rowId":J
    :cond_5c
    const/4 v14, -0x1

    goto :goto_7

    .line 1076
    .restart local v12    # "rowId":J
    :cond_5e
    const/4 v7, 0x0

    goto :goto_55

    .line 1077
    .restart local v7    # "hitLast":Z
    :cond_60
    const/4 v6, 0x0

    goto :goto_58

    .line 1090
    .restart local v6    # "hitFirst":Z
    :cond_62
    if-nez v7, :cond_68

    if-nez v11, :cond_40

    if-nez v6, :cond_40

    .line 1092
    :cond_68
    add-int/lit8 v5, v5, -0x1

    .line 1093
    move v14, v5

    .line 1095
    const/4 v11, 0x1

    goto :goto_40
.end method

.method public abstract getAdapter()Landroid/widget/Adapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public getCount()I
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .prologue
    .line 598
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    return v0
.end method

.method public getEmptyView()Landroid/view/View;
    .registers 2

    .prologue
    .line 681
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mEmptyView:Landroid/view/View;

    return-object v0
.end method

.method public getFirstVisiblePosition()I
    .registers 2

    .prologue
    .line 641
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    return v0
.end method

.method public getItemAtPosition(I)Ljava/lang/Object;
    .registers 4
    .param p1, "position"    # I

    .prologue
    .line 772
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 773
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    if-eqz v0, :cond_8

    if-gez p1, :cond_a

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return-object v1

    :cond_a
    invoke-interface {v0, p1}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_9
.end method

.method public getItemIdAtPosition(I)J
    .registers 5
    .param p1, "position"    # I

    .prologue
    .line 777
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 778
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    if-eqz v0, :cond_8

    if-gez p1, :cond_b

    :cond_8
    const-wide/high16 v1, -0x8000000000000000L

    :goto_a
    return-wide v1

    :cond_b
    invoke-interface {v0, p1}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v1

    goto :goto_a
.end method

.method public getLastVisiblePosition()I
    .registers 3

    .prologue
    .line 651
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public final getOnItemClickListener()Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;
    .registers 2

    .prologue
    .line 301
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

    return-object v0
.end method

.method public final getOnItemLongClickListener()Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemLongClickListener;
    .registers 2

    .prologue
    .line 364
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemLongClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemLongClickListener;

    return-object v0
.end method

.method public final getOnItemSelectedListener()Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;
    .registers 2

    .prologue
    .line 408
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemSelectedListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

    return-object v0
.end method

.method public getPositionForView(Landroid/view/View;)I
    .registers 9
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v5, -0x1

    .line 611
    move-object v3, p1

    .line 614
    .local v3, "listItem":Landroid/view/View;
    :goto_2
    :try_start_2
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .local v4, "v":Landroid/view/View;
    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    :try_end_b
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_b} :catch_10

    move-result v6

    if-nez v6, :cond_12

    .line 615
    move-object v3, v4

    goto :goto_2

    .line 617
    .end local v4    # "v":Landroid/view/View;
    :catch_10
    move-exception v1

    .line 631
    :cond_11
    :goto_11
    return v5

    .line 623
    .restart local v4    # "v":Landroid/view/View;
    :cond_12
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 624
    .local v0, "childCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_17
    if-ge v2, v0, :cond_11

    .line 625
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_27

    .line 626
    iget v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v5, v2

    goto :goto_11

    .line 624
    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_17
.end method

.method public getSelectedItem()Ljava/lang/Object;
    .registers 4

    .prologue
    .line 582
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 583
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getSelectedItemPosition()I

    move-result v1

    .line 584
    .local v1, "selection":I
    if-eqz v0, :cond_17

    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v2

    if-lez v2, :cond_17

    if-ltz v1, :cond_17

    .line 585
    invoke-interface {v0, v1}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    .line 587
    :goto_16
    return-object v2

    :cond_17
    const/4 v2, 0x0

    goto :goto_16
.end method

.method public getSelectedItemId()J
    .registers 3
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .prologue
    .line 568
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    return-wide v0
.end method

.method public getSelectedItemPosition()I
    .registers 2
    .annotation runtime Landroid/view/ViewDebug$CapturedViewProperty;
    .end annotation

    .prologue
    .line 559
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    return v0
.end method

.method public abstract getSelectedView()Landroid/view/View;
.end method

.method handleDataChanged()V
    .registers 11

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const-wide/high16 v8, -0x8000000000000000L

    const/4 v7, 0x1

    const/4 v6, -0x1

    const/4 v5, 0x0

    .line 946
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    .line 947
    .local v0, "count":I
    const/4 v1, 0x0

    .line 949
    .local v1, "found":Z
    if-lez v0, :cond_40

    .line 954
    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    if-eqz v4, :cond_20

    .line 957
    iput-boolean v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 961
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->findSyncPosition()I

    move-result v2

    .line 962
    .local v2, "newPos":I
    if-ltz v2, :cond_20

    .line 964
    invoke-virtual {p0, v2, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->lookForSelectablePosition(IZ)I

    move-result v3

    .line 965
    .local v3, "selectablePos":I
    if-ne v3, v2, :cond_20

    .line 967
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 968
    const/4 v1, 0x1

    .line 972
    .end local v2    # "newPos":I
    .end local v3    # "selectablePos":I
    :cond_20
    if-nez v1, :cond_40

    .line 974
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getSelectedItemPosition()I

    move-result v2

    .line 977
    .restart local v2    # "newPos":I
    if-lt v2, v0, :cond_2a

    .line 978
    add-int/lit8 v2, v0, -0x1

    .line 980
    :cond_2a
    if-gez v2, :cond_2d

    .line 981
    const/4 v2, 0x0

    .line 985
    :cond_2d
    invoke-virtual {p0, v2, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->lookForSelectablePosition(IZ)I

    move-result v3

    .line 986
    .restart local v3    # "selectablePos":I
    if-gez v3, :cond_37

    .line 988
    invoke-virtual {p0, v2, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->lookForSelectablePosition(IZ)I

    move-result v3

    .line 990
    :cond_37
    if-ltz v3, :cond_40

    .line 991
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 992
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkSelectionChanged()V

    .line 993
    const/4 v1, 0x1

    .line 997
    .end local v2    # "newPos":I
    .end local v3    # "selectablePos":I
    :cond_40
    if-nez v1, :cond_4f

    .line 999
    iput v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 1000
    iput-wide v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedRowId:J

    .line 1001
    iput v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    .line 1002
    iput-wide v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    .line 1003
    iput-boolean v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 1004
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkSelectionChanged()V

    .line 1006
    :cond_4f
    return-void
.end method

.method isInFilterMode()Z
    .registers 2

    .prologue
    .line 691
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v0, 0x0

    return v0
.end method

.method protected isVertical()Z
    .registers 2

    .prologue
    .line 1222
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    return v0
.end method

.method lookForSelectablePosition(IZ)I
    .registers 3
    .param p1, "position"    # I
    .param p2, "lookDown"    # Z

    .prologue
    .line 1112
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    return p1
.end method

.method public offsetChildrenLeftAndRight(I)V
    .registers 5
    .param p1, "offset"    # I

    .prologue
    .line 1209
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 1211
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_11

    .line 1212
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1213
    .local v2, "v":Landroid/view/View;
    invoke-virtual {v2, p1}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 1211
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 1215
    .end local v2    # "v":Landroid/view/View;
    :cond_11
    return-void
.end method

.method public offsetChildrenTopAndBottom(I)V
    .registers 5
    .param p1, "offset"    # I

    .prologue
    .line 1194
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 1196
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_11

    .line 1197
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1198
    .local v2, "v":Landroid/view/View;
    invoke-virtual {v2, p1}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 1196
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 1200
    .end local v2    # "v":Landroid/view/View;
    :cond_11
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 7
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .prologue
    .line 548
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mLayoutHeight:I

    .line 549
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mLayoutWidth:I

    .line 550
    return-void
.end method

.method public performItemClick(Landroid/view/View;IJ)Z
    .registers 11
    .param p1, "view"    # Landroid/view/View;
    .param p2, "position"    # I
    .param p3, "id"    # J

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v0, 0x0

    .line 314
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

    if-eqz v1, :cond_12

    .line 315
    invoke-virtual {p0, v0}, Landroid/view/View;->playSoundEffect(I)V

    .line 316
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-interface/range {v0 .. v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;->onItemClick(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;Landroid/view/View;IJ)V

    .line 317
    const/4 v0, 0x1

    .line 320
    :cond_12
    return v0
.end method

.method rememberSyncState()V
    .registers 7

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1145
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_36

    .line 1146
    iput-boolean v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    .line 1147
    iget-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    if-eqz v2, :cond_37

    .line 1148
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mLayoutHeight:I

    int-to-long v2, v2

    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncSize:J

    .line 1152
    :goto_13
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    if-ltz v2, :cond_44

    .line 1154
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    sub-int/2addr v2, v3

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1155
    .local v1, "v":Landroid/view/View;
    iget-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    .line 1156
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncPosition:I

    .line 1157
    if-eqz v1, :cond_34

    .line 1158
    iget-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    if-eqz v2, :cond_3d

    .line 1159
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    .line 1164
    :cond_34
    :goto_34
    iput v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncMode:I

    .line 1185
    .end local v1    # "v":Landroid/view/View;
    :cond_36
    :goto_36
    return-void

    .line 1150
    :cond_37
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mLayoutWidth:I

    int-to-long v2, v2

    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncSize:J

    goto :goto_13

    .line 1161
    .restart local v1    # "v":Landroid/view/View;
    :cond_3d
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    goto :goto_34

    .line 1167
    .end local v1    # "v":Landroid/view/View;
    :cond_44
    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1168
    .restart local v1    # "v":Landroid/view/View;
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 1169
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-ltz v2, :cond_73

    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v3

    if-ge v2, v3, :cond_73

    .line 1170
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    invoke-interface {v0, v2}, Landroid/widget/Adapter;->getItemId(I)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    .line 1174
    :goto_60
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncPosition:I

    .line 1175
    if-eqz v1, :cond_70

    .line 1176
    iget-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    if-eqz v2, :cond_78

    .line 1177
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    .line 1182
    :cond_70
    :goto_70
    iput v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncMode:I

    goto :goto_36

    .line 1172
    :cond_73
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    goto :goto_60

    .line 1179
    :cond_78
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSpecificTop:I

    goto :goto_70
.end method

.method public removeAllViews()V
    .registers 3

    .prologue
    .line 543
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "removeAllViews() is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeView(Landroid/view/View;)V
    .registers 4
    .param p1, "child"    # Landroid/view/View;

    .prologue
    .line 521
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "removeView(View) is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeViewAt(I)V
    .registers 4
    .param p1, "index"    # I

    .prologue
    .line 533
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "removeViewAt(int) is not supported in AdapterView"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method selectionChanged()V
    .registers 3

    .prologue
    .line 874
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemSelectedListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

    if-eqz v0, :cond_1f

    .line 875
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mInLayout:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    if-eqz v0, :cond_20

    .line 880
    :cond_c
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectionNotifier:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;

    if-nez v0, :cond_18

    .line 881
    new-instance v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$1;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectionNotifier:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;

    .line 883
    :cond_18
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectionNotifier:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectionNotifier:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$SelectionNotifier;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 894
    :cond_1f
    :goto_1f
    return-void

    .line 885
    :cond_20
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->fireOnSelected()V

    goto :goto_1f
.end method

.method public abstract setAdapter(Landroid/widget/Adapter;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public setEmptyView(Landroid/view/View;)V
    .registers 5
    .param p1, "emptyView"    # Landroid/view/View;

    .prologue
    .line 666
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mEmptyView:Landroid/view/View;

    .line 668
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 669
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    if-eqz v0, :cond_e

    invoke-interface {v0}, Landroid/widget/Adapter;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    :cond_e
    const/4 v1, 0x1

    .line 670
    .local v1, "empty":Z
    :goto_f
    invoke-direct {p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->updateEmptyStatus(Z)V

    .line 671
    return-void

    .line 669
    .end local v1    # "empty":Z
    :cond_13
    const/4 v1, 0x0

    goto :goto_f
.end method

.method public setFocusable(Z)V
    .registers 7
    .param p1, "focusable"    # Z

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 696
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 697
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    if-eqz v0, :cond_e

    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v4

    if-nez v4, :cond_23

    :cond_e
    move v1, v3

    .line 699
    .local v1, "empty":Z
    :goto_f
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDesiredFocusableState:Z

    .line 700
    if-nez p1, :cond_15

    .line 701
    iput-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDesiredFocusableInTouchModeState:Z

    .line 704
    :cond_15
    if-eqz p1, :cond_25

    if-eqz v1, :cond_1f

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->isInFilterMode()Z

    move-result v4

    if-eqz v4, :cond_25

    :cond_1f
    :goto_1f
    invoke-super {p0, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 705
    return-void

    .end local v1    # "empty":Z
    :cond_23
    move v1, v2

    .line 697
    goto :goto_f

    .restart local v1    # "empty":Z
    :cond_25
    move v3, v2

    .line 704
    goto :goto_1f
.end method

.method public setFocusableInTouchMode(Z)V
    .registers 7
    .param p1, "focusable"    # Z

    .prologue
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 709
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    .line 710
    .local v0, "adapter":Landroid/widget/Adapter;, "TT;"
    if-eqz v0, :cond_e

    invoke-interface {v0}, Landroid/widget/Adapter;->getCount()I

    move-result v4

    if-nez v4, :cond_23

    :cond_e
    move v1, v3

    .line 712
    .local v1, "empty":Z
    :goto_f
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDesiredFocusableInTouchModeState:Z

    .line 713
    if-eqz p1, :cond_15

    .line 714
    iput-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDesiredFocusableState:Z

    .line 717
    :cond_15
    if-eqz p1, :cond_25

    if-eqz v1, :cond_1f

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->isInFilterMode()Z

    move-result v4

    if-eqz v4, :cond_25

    :cond_1f
    :goto_1f
    invoke-super {p0, v3}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 718
    return-void

    .end local v1    # "empty":Z
    :cond_23
    move v1, v2

    .line 710
    goto :goto_f

    .restart local v1    # "empty":Z
    :cond_25
    move v3, v2

    .line 717
    goto :goto_1f
.end method

.method protected setIsVertical(Z)V
    .registers 2
    .param p1, "vertical"    # Z

    .prologue
    .line 1218
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mIsVertical:Z

    .line 1219
    return-void
.end method

.method setNextSelectedPositionInt(I)V
    .registers 4
    .param p1, "position"    # I

    .prologue
    .line 1130
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedPosition:I

    .line 1131
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getItemIdAtPosition(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    .line 1133
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNeedSync:Z

    if-eqz v0, :cond_18

    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncMode:I

    if-nez v0, :cond_18

    if-ltz p1, :cond_18

    .line 1134
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncPosition:I

    .line 1135
    iget-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mNextSelectedRowId:J

    iput-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSyncRowId:J

    .line 1137
    :cond_18
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 4
    .param p1, "l"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 783
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Don\'t call setOnClickListener for an AdapterView. You probably want setOnItemClickListener instead"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setOnItemClickListener(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;)V
    .registers 2
    .param p1, "listener"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

    .prologue
    .line 293
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemClickListener;

    .line 294
    return-void
.end method

.method public setOnItemLongClickListener(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemLongClickListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemLongClickListener;

    .prologue
    .line 353
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    invoke-virtual {p0}, Landroid/view/View;->isLongClickable()Z

    move-result v0

    if-nez v0, :cond_a

    .line 354
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setLongClickable(Z)V

    .line 356
    :cond_a
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemLongClickListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemLongClickListener;

    .line 357
    return-void
.end method

.method public setOnItemSelectedListener(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;)V
    .registers 2
    .param p1, "listener"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

    .prologue
    .line 404
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOnItemSelectedListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView$OnItemSelectedListener;

    .line 405
    return-void
.end method

.method setSelectedPositionInt(I)V
    .registers 4
    .param p1, "position"    # I

    .prologue
    .line 1120
    .local p0, "this":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;, "Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView<TT;>;"
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    .line 1121
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->getItemIdAtPosition(I)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedRowId:J

    .line 1122
    return-void
.end method

.method public abstract setSelection(I)V
.end method
