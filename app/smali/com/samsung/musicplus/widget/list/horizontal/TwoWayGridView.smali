.class public Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
.super Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;
.source "TwoWayGridView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;,
        Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;
    }
.end annotation


# static fields
.field public static final AUTO_FIT:I = -0x1

.field public static final DEBUG:Z = false

.field public static final NO_STRETCH:I = 0x0

.field public static final STRETCH_COLUMN_WIDTH:I = 0x2

.field public static final STRETCH_SPACING:I = 0x1

.field public static final STRETCH_SPACING_UNIFORM:I = 0x3

.field public static final TAG:Ljava/lang/String; = "TwoWayGridView"


# instance fields
.field private mColumnWidth:I

.field private mGravity:I

.field protected mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

.field private mHorizontalSpacing:I

.field private mNumColumns:I

.field private mNumRows:I

.field private mReferenceView:Landroid/view/View;

.field private mReferenceViewInSelectedRow:Landroid/view/View;

.field private mRequestedColumnWidth:I

.field private mRequestedHorizontalSpacing:I

.field private mRequestedNumColumns:I

.field private mRequestedNumRows:I

.field private mRequestedRowHeight:I

.field private mRequestedVerticalSpacing:I

.field private mRowHeight:I

.field private mStretchMode:I

.field private final mTempRect:Landroid/graphics/Rect;

.field private mVerticalSpacing:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 96
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;-><init>(Landroid/content/Context;)V

    .line 71
    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    .line 72
    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    .line 74
    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mHorizontalSpacing:I

    .line 76
    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mVerticalSpacing:I

    .line 78
    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mStretchMode:I

    .line 86
    iput-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceView:Landroid/view/View;

    .line 87
    iput-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceViewInSelectedRow:Landroid/view/View;

    .line 89
    const/4 v0, 0x3

    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGravity:I

    .line 91
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mTempRect:Landroid/graphics/Rect;

    .line 93
    iput-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    .line 97
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setupGridType()V

    .line 98
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 101
    const v0, 0x1010071

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 102
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 105
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 71
    const/4 v8, -0x1

    iput v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    .line 72
    const/4 v8, -0x1

    iput v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    .line 74
    const/4 v8, 0x0

    iput v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mHorizontalSpacing:I

    .line 76
    const/4 v8, 0x0

    iput v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mVerticalSpacing:I

    .line 78
    const/4 v8, 0x2

    iput v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mStretchMode:I

    .line 86
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceView:Landroid/view/View;

    .line 87
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceViewInSelectedRow:Landroid/view/View;

    .line 89
    const/4 v8, 0x3

    iput v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGravity:I

    .line 91
    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    iput-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mTempRect:Landroid/graphics/Rect;

    .line 93
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    .line 107
    sget-object v8, Lcom/sec/android/app/music/R$styleable;->TwoWayGridView:[I

    const/4 v9, 0x0

    invoke-virtual {p1, p2, v8, p3, v9}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 110
    .local v0, "a":Landroid/content/res/TypedArray;
    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    .line 112
    .local v2, "hSpacing":I
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setHorizontalSpacing(I)V

    .line 114
    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v7

    .line 116
    .local v7, "vSpacing":I
    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setVerticalSpacing(I)V

    .line 118
    const/4 v8, 0x3

    const/4 v9, 0x2

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    .line 119
    .local v3, "index":I
    if-ltz v3, :cond_49

    .line 120
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setStretchMode(I)V

    .line 123
    :cond_49
    const/4 v8, 0x4

    const/4 v9, -0x1

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v1

    .line 124
    .local v1, "columnWidth":I
    if-lez v1, :cond_54

    .line 125
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setColumnWidth(I)V

    .line 128
    :cond_54
    const/4 v8, 0x5

    const/4 v9, -0x1

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v6

    .line 129
    .local v6, "rowHeight":I
    if-lez v6, :cond_5f

    .line 130
    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setRowHeight(I)V

    .line 133
    :cond_5f
    const/4 v8, 0x6

    const/4 v9, 0x1

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v4

    .line 134
    .local v4, "numColumns":I
    invoke-virtual {p0, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setNumColumns(I)V

    .line 136
    const/4 v8, 0x7

    const/4 v9, 0x1

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    .line 137
    .local v5, "numRows":I
    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setNumRows(I)V

    .line 139
    const/4 v8, 0x0

    const/4 v9, -0x1

    invoke-virtual {v0, v8, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    .line 140
    if-ltz v3, :cond_7c

    .line 141
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setGravity(I)V

    .line 144
    :cond_7c
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 145
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setupGridType()V

    .line 146
    return-void
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedHorizontalSpacing:I

    return v0
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedColumnWidth:I

    return v0
.end method

.method static synthetic access$1200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedVerticalSpacing:I

    return v0
.end method

.method static synthetic access$1300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedNumColumns:I

    return v0
.end method

.method static synthetic access$1400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;II)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 60
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method static synthetic access$1500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    invoke-virtual {p0}, Landroid/view/ViewGroup;->detachAllViewsFromParent()V

    return-void
.end method

.method static synthetic access$1600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;
    .param p2, "x2"    # I
    .param p3, "x3"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 60
    invoke-virtual {p0, p1, p2, p3}, Landroid/view/ViewGroup;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z
    .registers 6
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;
    .param p2, "x2"    # I
    .param p3, "x3"    # Landroid/view/ViewGroup$LayoutParams;
    .param p4, "x4"    # Z

    .prologue
    .line 60
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;

    .prologue
    .line 60
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->cleanupLayoutState(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGravity:I

    return v0
.end method

.method static synthetic access$2000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    return v0
.end method

.method static synthetic access$2002(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I

    .prologue
    .line 60
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    return p1
.end method

.method static synthetic access$2100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRowHeight:I

    return v0
.end method

.method static synthetic access$2102(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I

    .prologue
    .line 60
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRowHeight:I

    return p1
.end method

.method static synthetic access$2200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    invoke-virtual {p0}, Landroid/view/ViewGroup;->detachAllViewsFromParent()V

    return-void
.end method

.method static synthetic access$2300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    invoke-virtual {p0}, Landroid/view/View;->getHorizontalScrollbarHeight()I

    move-result v0

    return v0
.end method

.method static synthetic access$2400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;II)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 60
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method static synthetic access$2500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedRowHeight:I

    return v0
.end method

.method static synthetic access$2600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedNumRows:I

    return v0
.end method

.method static synthetic access$2700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;
    .param p2, "x2"    # I
    .param p3, "x3"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 60
    invoke-virtual {p0, p1, p2, p3}, Landroid/view/ViewGroup;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z
    .registers 6
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;
    .param p2, "x2"    # I
    .param p3, "x3"    # Landroid/view/ViewGroup$LayoutParams;
    .param p4, "x4"    # Z

    .prologue
    .line 60
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    move-result v0

    return v0
.end method

.method static synthetic access$2900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;

    .prologue
    .line 60
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->cleanupLayoutState(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    return v0
.end method

.method static synthetic access$302(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I

    .prologue
    .line 60
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    return p1
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mVerticalSpacing:I

    return v0
.end method

.method static synthetic access$402(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I

    .prologue
    .line 60
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mVerticalSpacing:I

    return p1
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$502(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)Landroid/view/View;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;

    .prologue
    .line 60
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mColumnWidth:I

    return v0
.end method

.method static synthetic access$602(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I

    .prologue
    .line 60
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mColumnWidth:I

    return p1
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mHorizontalSpacing:I

    return v0
.end method

.method static synthetic access$702(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # I

    .prologue
    .line 60
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mHorizontalSpacing:I

    return p1
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mStretchMode:I

    return v0
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;)Landroid/view/View;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;

    .prologue
    .line 60
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceViewInSelectedRow:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$902(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Landroid/view/View;)Landroid/view/View;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;
    .param p1, "x1"    # Landroid/view/View;

    .prologue
    .line 60
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mReferenceViewInSelectedRow:Landroid/view/View;

    return-object p1
.end method

.method private commonKey(IILandroid/view/KeyEvent;)Z
    .registers 11
    .param p1, "keyCode"    # I
    .param p2, "count"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v2, 0x0

    const/16 v6, 0x82

    const/16 v5, 0x21

    const/4 v3, 0x1

    .line 392
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-nez v4, :cond_b

    .line 488
    :goto_a
    return v2

    .line 396
    :cond_b
    iget-boolean v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    if-eqz v4, :cond_12

    .line 397
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->layoutChildren()V

    .line 400
    :cond_12
    const/4 v1, 0x0

    .line 401
    .local v1, "handled":Z
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    .line 403
    .local v0, "action":I
    if-eq v0, v3, :cond_23

    .line 404
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    if-gez v4, :cond_20

    .line 405
    sparse-switch p1, :sswitch_data_b0

    .line 418
    :cond_20
    sparse-switch p1, :sswitch_data_ce

    .line 477
    :cond_23
    :goto_23
    if-eqz v1, :cond_99

    move v2, v3

    .line 478
    goto :goto_a

    .line 413
    :sswitch_27
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->resurrectSelection()Z

    move v2, v3

    .line 414
    goto :goto_a

    .line 420
    :sswitch_2c
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v4

    if-nez v4, :cond_3b

    .line 421
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->arrowScroll(I)Z

    move-result v1

    goto :goto_23

    .line 423
    :cond_3b
    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->fullScroll(I)Z

    move-result v1

    .line 425
    goto :goto_23

    .line 428
    :sswitch_40
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v4

    if-nez v4, :cond_4f

    .line 429
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    const/16 v5, 0x42

    invoke-virtual {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->arrowScroll(I)Z

    move-result v1

    goto :goto_23

    .line 431
    :cond_4f
    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->fullScroll(I)Z

    move-result v1

    .line 433
    goto :goto_23

    .line 436
    :sswitch_54
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v4

    if-nez v4, :cond_61

    .line 437
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    invoke-virtual {v4, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->arrowScroll(I)Z

    move-result v1

    goto :goto_23

    .line 440
    :cond_61
    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->fullScroll(I)Z

    move-result v1

    .line 442
    goto :goto_23

    .line 445
    :sswitch_66
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v4

    if-nez v4, :cond_73

    .line 446
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    invoke-virtual {v4, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->arrowScroll(I)Z

    move-result v1

    goto :goto_23

    .line 448
    :cond_73
    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->fullScroll(I)Z

    move-result v1

    .line 450
    goto :goto_23

    .line 454
    :sswitch_78
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_87

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_87

    .line 455
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->keyPressed()V

    :cond_87
    move v2, v3

    .line 458
    goto :goto_a

    .line 463
    :sswitch_89
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v4

    if-nez v4, :cond_94

    .line 464
    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->pageScroll(I)Z

    move-result v1

    goto :goto_23

    .line 466
    :cond_94
    invoke-virtual {p0, v5}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->pageScroll(I)Z

    move-result v1

    goto :goto_23

    .line 480
    :cond_99
    packed-switch v0, :pswitch_data_ec

    goto/16 :goto_a

    .line 482
    :pswitch_9e
    invoke-super {p0, p1, p3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v2

    goto/16 :goto_a

    .line 484
    :pswitch_a4
    invoke-super {p0, p1, p3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v2

    goto/16 :goto_a

    .line 486
    :pswitch_aa
    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    move-result v2

    goto/16 :goto_a

    .line 405
    :sswitch_data_b0
    .sparse-switch
        0x13 -> :sswitch_27
        0x14 -> :sswitch_27
        0x15 -> :sswitch_27
        0x16 -> :sswitch_27
        0x17 -> :sswitch_27
        0x3e -> :sswitch_27
        0x42 -> :sswitch_27
    .end sparse-switch

    .line 418
    :sswitch_data_ce
    .sparse-switch
        0x13 -> :sswitch_54
        0x14 -> :sswitch_66
        0x15 -> :sswitch_2c
        0x16 -> :sswitch_40
        0x17 -> :sswitch_78
        0x3e -> :sswitch_89
        0x42 -> :sswitch_78
    .end sparse-switch

    .line 480
    :pswitch_data_ec
    .packed-switch 0x0
        :pswitch_9e
        :pswitch_a4
        :pswitch_aa
    .end packed-switch
.end method

.method private setupGridType()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 149
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-eqz v0, :cond_d

    .line 150
    new-instance v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    .line 154
    :goto_c
    return-void

    .line 152
    :cond_d
    new-instance v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;-><init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$1;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    goto :goto_c
.end method


# virtual methods
.method protected attachLayoutAnimationParameters(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V
    .registers 9
    .param p1, "child"    # Landroid/view/View;
    .param p2, "params"    # Landroid/view/ViewGroup$LayoutParams;
    .param p3, "index"    # I
    .param p4, "count"    # I

    .prologue
    .line 294
    iget-object v0, p2, Landroid/view/ViewGroup$LayoutParams;->layoutAnimationParameters:Landroid/view/animation/LayoutAnimationController$AnimationParameters;

    check-cast v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;

    .line 297
    .local v0, "animationParams":Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;
    if-nez v0, :cond_d

    .line 298
    new-instance v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;

    .end local v0    # "animationParams":Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;
    invoke-direct {v0}, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;-><init>()V

    .line 299
    .restart local v0    # "animationParams":Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;
    iput-object v0, p2, Landroid/view/ViewGroup$LayoutParams;->layoutAnimationParameters:Landroid/view/animation/LayoutAnimationController$AnimationParameters;

    .line 302
    :cond_d
    iput p4, v0, Landroid/view/animation/LayoutAnimationController$AnimationParameters;->count:I

    .line 303
    iput p3, v0, Landroid/view/animation/LayoutAnimationController$AnimationParameters;->index:I

    .line 304
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    iput v2, v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;->columnsCount:I

    .line 305
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    div-int v2, p4, v2

    iput v2, v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;->rowsCount:I

    .line 307
    iget-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v2, :cond_2c

    .line 308
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    rem-int v2, p3, v2

    iput v2, v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;->column:I

    .line 309
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    div-int v2, p3, v2

    iput v2, v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;->row:I

    .line 316
    :goto_2b
    return-void

    .line 311
    :cond_2c
    add-int/lit8 v2, p4, -0x1

    sub-int v1, v2, p3

    .line 313
    .local v1, "invertedIndex":I
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    rem-int v3, v1, v3

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;->column:I

    .line 314
    iget v2, v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;->rowsCount:I

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    div-int v3, v1, v3

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/view/animation/GridLayoutAnimationController$AnimationParameters;->row:I

    goto :goto_2b
.end method

.method protected computeHorizontalScrollExtent()I
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 770
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 771
    .local v1, "count":I
    if-lez v1, :cond_42

    iget-boolean v9, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-nez v9, :cond_42

    .line 772
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    .line 773
    .local v4, "numRows":I
    add-int v9, v1, v4

    add-int/lit8 v9, v9, -0x1

    div-int v0, v9, v4

    .line 775
    .local v0, "columnCount":I
    mul-int/lit8 v2, v0, 0x64

    .line 777
    .local v2, "extent":I
    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 778
    .local v6, "view":Landroid/view/View;
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v3

    .line 779
    .local v3, "left":I
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v7

    .line 780
    .local v7, "width":I
    if-lez v7, :cond_27

    .line 781
    mul-int/lit8 v8, v3, 0x64

    div-int/2addr v8, v7

    add-int/2addr v2, v8

    .line 784
    :cond_27
    add-int/lit8 v8, v1, -0x1

    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 785
    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v5

    .line 786
    .local v5, "right":I
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v7

    .line 787
    if-lez v7, :cond_41

    .line 788
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v8

    sub-int v8, v5, v8

    mul-int/lit8 v8, v8, 0x64

    div-int/2addr v8, v7

    sub-int/2addr v2, v8

    .line 793
    .end local v0    # "columnCount":I
    .end local v2    # "extent":I
    .end local v3    # "left":I
    .end local v4    # "numRows":I
    .end local v5    # "right":I
    .end local v6    # "view":Landroid/view/View;
    .end local v7    # "width":I
    :cond_41
    :goto_41
    return v2

    :cond_42
    move v2, v8

    goto :goto_41
.end method

.method protected computeHorizontalScrollOffset()I
    .registers 11

    .prologue
    const/4 v6, 0x0

    .line 798
    iget v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-ltz v7, :cond_46

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-lez v7, :cond_46

    iget-boolean v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-nez v7, :cond_46

    .line 799
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 800
    .local v3, "view":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 801
    .local v1, "left":I
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 802
    .local v5, "width":I
    if-lez v5, :cond_46

    .line 803
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    .line 804
    .local v2, "numRows":I
    iget v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    div-int v4, v7, v2

    .line 805
    .local v4, "whichColumn":I
    iget v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/2addr v7, v2

    add-int/lit8 v7, v7, -0x1

    div-int v0, v7, v2

    .line 806
    .local v0, "columnCount":I
    mul-int/lit8 v7, v4, 0x64

    mul-int/lit8 v8, v1, 0x64

    div-int/2addr v8, v5

    sub-int/2addr v7, v8

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v8, v9

    int-to-float v9, v0

    mul-float/2addr v8, v9

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    add-int/2addr v7, v8

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 810
    .end local v0    # "columnCount":I
    .end local v1    # "left":I
    .end local v2    # "numRows":I
    .end local v3    # "view":Landroid/view/View;
    .end local v4    # "whichColumn":I
    .end local v5    # "width":I
    :cond_46
    return v6
.end method

.method protected computeHorizontalScrollRange()I
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 816
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-eqz v3, :cond_6

    .line 821
    :goto_5
    return v2

    .line 819
    :cond_6
    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    .line 820
    .local v1, "numRows":I
    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/2addr v3, v1

    add-int/lit8 v3, v3, -0x1

    div-int v0, v3, v1

    .line 821
    .local v0, "columnCount":I
    mul-int/lit8 v3, v0, 0x64

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_5
.end method

.method protected computeVerticalScrollExtent()I
    .registers 11

    .prologue
    const/4 v8, 0x0

    .line 714
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 715
    .local v1, "count":I
    if-lez v1, :cond_42

    iget-boolean v9, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-eqz v9, :cond_42

    .line 716
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    .line 717
    .local v4, "numColumns":I
    add-int v9, v1, v4

    add-int/lit8 v9, v9, -0x1

    div-int v5, v9, v4

    .line 719
    .local v5, "rowCount":I
    mul-int/lit8 v2, v5, 0x64

    .line 721
    .local v2, "extent":I
    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 722
    .local v7, "view":Landroid/view/View;
    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v6

    .line 723
    .local v6, "top":I
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 724
    .local v3, "height":I
    if-lez v3, :cond_27

    .line 725
    mul-int/lit8 v8, v6, 0x64

    div-int/2addr v8, v3

    add-int/2addr v2, v8

    .line 728
    :cond_27
    add-int/lit8 v8, v1, -0x1

    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 729
    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v0

    .line 730
    .local v0, "bottom":I
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 731
    if-lez v3, :cond_41

    .line 732
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v8

    sub-int v8, v0, v8

    mul-int/lit8 v8, v8, 0x64

    div-int/2addr v8, v3

    sub-int/2addr v2, v8

    .line 737
    .end local v0    # "bottom":I
    .end local v2    # "extent":I
    .end local v3    # "height":I
    .end local v4    # "numColumns":I
    .end local v5    # "rowCount":I
    .end local v6    # "top":I
    .end local v7    # "view":Landroid/view/View;
    :cond_41
    :goto_41
    return v2

    :cond_42
    move v2, v8

    goto :goto_41
.end method

.method protected computeVerticalScrollOffset()I
    .registers 11

    .prologue
    const/4 v6, 0x0

    .line 742
    iget v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    if-ltz v7, :cond_46

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-lez v7, :cond_46

    iget-boolean v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-eqz v7, :cond_46

    .line 743
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 744
    .local v4, "view":Landroid/view/View;
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v3

    .line 745
    .local v3, "top":I
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 746
    .local v0, "height":I
    if-lez v0, :cond_46

    .line 747
    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    .line 748
    .local v1, "numColumns":I
    iget v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    div-int v5, v7, v1

    .line 749
    .local v5, "whichRow":I
    iget v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/2addr v7, v1

    add-int/lit8 v7, v7, -0x1

    div-int v2, v7, v1

    .line 750
    .local v2, "rowCount":I
    mul-int/lit8 v7, v5, 0x64

    mul-int/lit8 v8, v3, 0x64

    div-int/2addr v8, v0

    sub-int/2addr v7, v8

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v8, v9

    int-to-float v9, v2

    mul-float/2addr v8, v9

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    add-int/2addr v7, v8

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 754
    .end local v0    # "height":I
    .end local v1    # "numColumns":I
    .end local v2    # "rowCount":I
    .end local v3    # "top":I
    .end local v4    # "view":Landroid/view/View;
    .end local v5    # "whichRow":I
    :cond_46
    return v6
.end method

.method protected computeVerticalScrollRange()I
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 760
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-nez v3, :cond_6

    .line 765
    :goto_5
    return v2

    .line 763
    :cond_6
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    .line 764
    .local v0, "numColumns":I
    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/2addr v3, v0

    add-int/lit8 v3, v3, -0x1

    div-int v1, v3, v0

    .line 765
    .local v1, "rowCount":I
    mul-int/lit8 v3, v1, 0x64

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_5
.end method

.method fillGap(Z)V
    .registers 3
    .param p1, "down"    # Z

    .prologue
    .line 227
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->fillGap(Z)V

    .line 228
    return-void
.end method

.method findMotionRowX(I)I
    .registers 6
    .param p1, "x"    # I

    .prologue
    .line 255
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 256
    .local v0, "childCount":I
    if-lez v0, :cond_33

    .line 258
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumRows:I

    .line 259
    .local v2, "numRows":I
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v3, :cond_1f

    .line 260
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    if-ge v1, v0, :cond_33

    .line 261
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    if-gt p1, v3, :cond_1d

    .line 262
    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v1

    .line 273
    .end local v1    # "i":I
    .end local v2    # "numRows":I
    :goto_1c
    return v3

    .line 260
    .restart local v1    # "i":I
    .restart local v2    # "numRows":I
    :cond_1d
    add-int/2addr v1, v2

    goto :goto_d

    .line 266
    .end local v1    # "i":I
    :cond_1f
    add-int/lit8 v1, v0, -0x1

    .restart local v1    # "i":I
    :goto_21
    if-ltz v1, :cond_33

    .line 267
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    if-lt p1, v3, :cond_31

    .line 268
    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v1

    goto :goto_1c

    .line 266
    :cond_31
    sub-int/2addr v1, v2

    goto :goto_21

    .line 273
    .end local v1    # "i":I
    .end local v2    # "numRows":I
    :cond_33
    const/4 v3, -0x1

    goto :goto_1c
.end method

.method findMotionRowY(I)I
    .registers 6
    .param p1, "y"    # I

    .prologue
    .line 232
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 233
    .local v0, "childCount":I
    if-lez v0, :cond_33

    .line 235
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mNumColumns:I

    .line 236
    .local v2, "numColumns":I
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-nez v3, :cond_1f

    .line 237
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    if-ge v1, v0, :cond_33

    .line 238
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    if-gt p1, v3, :cond_1d

    .line 239
    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v1

    .line 250
    .end local v1    # "i":I
    .end local v2    # "numColumns":I
    :goto_1c
    return v3

    .line 237
    .restart local v1    # "i":I
    .restart local v2    # "numColumns":I
    :cond_1d
    add-int/2addr v1, v2

    goto :goto_d

    .line 243
    .end local v1    # "i":I
    :cond_1f
    add-int/lit8 v1, v0, -0x1

    .restart local v1    # "i":I
    :goto_21
    if-ltz v1, :cond_33

    .line 244
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    if-lt p1, v3, :cond_31

    .line 245
    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v3, v1

    goto :goto_1c

    .line 243
    :cond_31
    sub-int/2addr v1, v2

    goto :goto_21

    .line 250
    .end local v1    # "i":I
    .end local v2    # "numColumns":I
    :cond_33
    const/4 v3, -0x1

    goto :goto_1c
.end method

.method fullScroll(I)Z
    .registers 5
    .param p1, "direction"    # I

    .prologue
    const/4 v2, 0x2

    .line 526
    const/4 v0, 0x0

    .line 527
    .local v0, "moved":Z
    const/16 v1, 0x21

    if-ne p1, v1, :cond_13

    .line 528
    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 529
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setSelectionInt(I)V

    .line 530
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    .line 531
    const/4 v0, 0x1

    .line 539
    :cond_10
    :goto_10
    if-eqz v0, :cond_12

    .line 543
    :cond_12
    return v0

    .line 532
    :cond_13
    const/16 v1, 0x82

    if-ne p1, v1, :cond_10

    .line 533
    iput v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 534
    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setSelectionInt(I)V

    .line 535
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    .line 536
    const/4 v0, 0x1

    goto :goto_10
.end method

.method public bridge synthetic getAdapter()Landroid/widget/Adapter;
    .registers 2

    .prologue
    .line 60
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    return-object v0
.end method

.method public getAdapter()Landroid/widget/ListAdapter;
    .registers 2

    .prologue
    .line 158
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public getStretchMode()I
    .registers 2

    .prologue
    .line 651
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mStretchMode:I

    return v0
.end method

.method protected layoutChildren()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 320
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    .line 321
    .local v0, "blockLayoutRequests":Z
    if-nez v0, :cond_8

    .line 322
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    .line 326
    :cond_8
    :try_start_8
    invoke-super {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->layoutChildren()V

    .line 328
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 330
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-nez v1, :cond_1d

    .line 331
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->resetList()V

    .line 332
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_27

    .line 339
    if-nez v0, :cond_1c

    .line 340
    iput-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    .line 343
    :cond_1c
    :goto_1c
    return-void

    .line 336
    :cond_1d
    :try_start_1d
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->layoutChildren()V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_27

    .line 339
    if-nez v0, :cond_1c

    .line 340
    iput-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    goto :goto_1c

    .line 339
    :catchall_27
    move-exception v1

    if-nez v0, :cond_2c

    .line 340
    iput-boolean v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mBlockLayoutRequests:Z

    :cond_2c
    throw v1
.end method

.method lookForSelectablePosition(IZ)I
    .registers 6
    .param p1, "position"    # I
    .param p2, "lookDown"    # Z

    .prologue
    const/4 v1, -0x1

    .line 210
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 211
    .local v0, "adapter":Landroid/widget/ListAdapter;
    if-eqz v0, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result v2

    if-eqz v2, :cond_d

    :cond_b
    move p1, v1

    .line 218
    .end local p1    # "position":I
    :cond_c
    :goto_c
    return p1

    .line 215
    .restart local p1    # "position":I
    :cond_d
    if-ltz p1, :cond_13

    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    if-lt p1, v2, :cond_c

    :cond_13
    move p1, v1

    .line 216
    goto :goto_c
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 13
    .param p1, "gainFocus"    # Z
    .param p2, "direction"    # I
    .param p3, "previouslyFocusedRect"    # Landroid/graphics/Rect;

    .prologue
    .line 550
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 552
    const/4 v1, -0x1

    .line 553
    .local v1, "closestChildIndex":I
    if-eqz p1, :cond_3d

    if-eqz p3, :cond_3d

    .line 554
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v8

    invoke-virtual {p3, v7, v8}, Landroid/graphics/Rect;->offset(II)V

    .line 558
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mTempRect:Landroid/graphics/Rect;

    .line 559
    .local v6, "otherRect":Landroid/graphics/Rect;
    const v4, 0x7fffffff

    .line 560
    .local v4, "minDistance":I
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 561
    .local v0, "childCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1d
    if-ge v3, v0, :cond_3d

    .line 563
    iget-object v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    invoke-virtual {v7, v3, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->isCandidateSelection(II)Z

    move-result v7

    if-nez v7, :cond_2a

    .line 561
    :cond_27
    :goto_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 567
    :cond_2a
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 568
    .local v5, "other":Landroid/view/View;
    invoke-virtual {v5, v6}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 569
    invoke-virtual {p0, v5, v6}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 570
    invoke-static {p3, v6, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->getDistance(Landroid/graphics/Rect;Landroid/graphics/Rect;I)I

    move-result v2

    .line 572
    .local v2, "distance":I
    if-ge v2, v4, :cond_27

    .line 573
    move v4, v2

    .line 574
    move v1, v3

    goto :goto_27

    .line 579
    .end local v0    # "childCount":I
    .end local v2    # "distance":I
    .end local v3    # "i":I
    .end local v4    # "minDistance":I
    .end local v5    # "other":Landroid/view/View;
    .end local v6    # "otherRect":Landroid/graphics/Rect;
    :cond_3d
    if-ltz v1, :cond_46

    .line 580
    iget v7, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mFirstPosition:I

    add-int/2addr v7, v1

    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setSelection(I)V

    .line 584
    :goto_45
    return-void

    .line 582
    :cond_46
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayout()V

    goto :goto_45
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 378
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->commonKey(IILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .registers 5
    .param p1, "keyCode"    # I
    .param p2, "repeatCount"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 383
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->commonKey(IILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 4
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 388
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->commonKey(IILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method protected onMeasure(II)V
    .registers 4
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 280
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->onMeasure(II)V

    .line 281
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$VerticalGridBuilder;

    if-eqz v0, :cond_17

    :cond_d
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mScrollVertically:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$HorizontalGridBuilder;

    if-nez v0, :cond_1a

    .line 283
    :cond_17
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setupGridType()V

    .line 286
    :cond_1a
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->onMeasure(II)V

    .line 287
    return-void
.end method

.method pageScroll(I)Z
    .registers 7
    .param p1, "direction"    # I

    .prologue
    const/4 v1, 0x0

    .line 500
    const/4 v0, -0x1

    .line 502
    .local v0, "nextPage":I
    const/16 v2, 0x21

    if-ne p1, v2, :cond_1d

    .line 503
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 508
    :cond_13
    :goto_13
    if-ltz v0, :cond_1c

    .line 509
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setSelectionInt(I)V

    .line 510
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->invokeOnItemScrollListener()V

    .line 512
    const/4 v1, 0x1

    .line 515
    :cond_1c
    return v1

    .line 504
    :cond_1d
    const/16 v2, 0x82

    if-ne p1, v2, :cond_13

    .line 505
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mSelectedPosition:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_13
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 2
    .param p1, "x0"    # Landroid/widget/Adapter;

    .prologue
    .line 60
    check-cast p1, Landroid/widget/ListAdapter;

    .end local p1    # "x0":Landroid/widget/Adapter;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .registers 7
    .param p1, "adapter"    # Landroid/widget/ListAdapter;

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 172
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->resetList()V

    .line 173
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->clear()V

    .line 174
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 176
    const/4 v1, -0x1

    iput v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedPosition:I

    .line 177
    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldSelectedRowId:J

    .line 179
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_51

    .line 180
    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    iput v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mOldItemCount:I

    .line 181
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v1}, Landroid/widget/ListAdapter;->getCount()I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    .line 182
    iput-boolean v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mDataChanged:Z

    .line 183
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkFocus()V

    .line 188
    iget-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mRecycler:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v2}, Landroid/widget/ListAdapter;->getViewTypeCount()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->setViewTypeCount(I)V

    .line 191
    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mStackFromBottom:Z

    if-eqz v1, :cond_4c

    .line 192
    iget v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->mItemCount:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->lookForSelectablePosition(IZ)I

    move-result v0

    .line 196
    .local v0, "position":I
    :goto_3f
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setSelectedPositionInt(I)V

    .line 197
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 198
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkSelectionChanged()V

    .line 205
    .end local v0    # "position":I
    :goto_48
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayout()V

    .line 206
    return-void

    .line 194
    :cond_4c
    invoke-virtual {p0, v3, v4}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->lookForSelectablePosition(IZ)I

    move-result v0

    .restart local v0    # "position":I
    goto :goto_3f

    .line 200
    .end local v0    # "position":I
    :cond_51
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkFocus()V

    .line 202
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->checkSelectionChanged()V

    goto :goto_48
.end method

.method public final setColumnWidth(I)V
    .registers 3
    .param p1, "columnWidth"    # I

    .prologue
    .line 662
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedColumnWidth:I

    if-eq p1, v0, :cond_9

    .line 663
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedColumnWidth:I

    .line 664
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 666
    :cond_9
    return-void
.end method

.method public setGravity(I)V
    .registers 3
    .param p1, "gravity"    # I

    .prologue
    .line 596
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGravity:I

    if-eq v0, p1, :cond_9

    .line 597
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGravity:I

    .line 598
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 600
    :cond_9
    return-void
.end method

.method public final setHorizontalSpacing(I)V
    .registers 3
    .param p1, "horizontalSpacing"    # I

    .prologue
    .line 612
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedHorizontalSpacing:I

    if-eq p1, v0, :cond_9

    .line 613
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedHorizontalSpacing:I

    .line 614
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 616
    :cond_9
    return-void
.end method

.method public final setNumColumns(I)V
    .registers 3
    .param p1, "numColumns"    # I

    .prologue
    .line 690
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedNumColumns:I

    if-eq p1, v0, :cond_9

    .line 691
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedNumColumns:I

    .line 692
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 694
    :cond_9
    return-void
.end method

.method public final setNumRows(I)V
    .registers 3
    .param p1, "numRows"    # I

    .prologue
    .line 704
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedNumRows:I

    if-eq p1, v0, :cond_9

    .line 705
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedNumRows:I

    .line 706
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 708
    :cond_9
    return-void
.end method

.method public final setRowHeight(I)V
    .registers 3
    .param p1, "rowHeight"    # I

    .prologue
    .line 676
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedRowHeight:I

    if-eq p1, v0, :cond_9

    .line 677
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedRowHeight:I

    .line 678
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 680
    :cond_9
    return-void
.end method

.method public setSelection(I)V
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 357
    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    if-nez v0, :cond_10

    .line 358
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAdapterView;->setNextSelectedPositionInt(I)V

    .line 362
    :goto_9
    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mLayoutMode:I

    .line 363
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayout()V

    .line 364
    return-void

    .line 360
    :cond_10
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mResurrectToPosition:I

    goto :goto_9
.end method

.method setSelectionInt(I)V
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 373
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mGridBuilder:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView$GridBuilder;->setSelectionInt(I)V

    .line 374
    return-void
.end method

.method public final setStretchMode(I)V
    .registers 3
    .param p1, "stretchMode"    # I

    .prologue
    .line 644
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mStretchMode:I

    if-eq p1, v0, :cond_9

    .line 645
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mStretchMode:I

    .line 646
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 648
    :cond_9
    return-void
.end method

.method public final setVerticalSpacing(I)V
    .registers 3
    .param p1, "verticalSpacing"    # I

    .prologue
    .line 629
    iget v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedVerticalSpacing:I

    if-eq p1, v0, :cond_9

    .line 630
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayGridView;->mRequestedVerticalSpacing:I

    .line 631
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->requestLayoutIfNecessary()V

    .line 633
    :cond_9
    return-void
.end method
