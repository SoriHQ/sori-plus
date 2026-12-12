.class Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;
.super Ljava/lang/Object;
.source "TwoWayAbsListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RecycleBin"
.end annotation


# instance fields
.field private mActiveViews:[Landroid/view/View;

.field private mCurrentScrap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mFirstActivePosition:I

.field private mRecyclerListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

.field private mScrapViews:[Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/ArrayList",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mViewTypeCount:I

.field final synthetic this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;)V
    .registers 3

    .prologue
    .line 3127
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3141
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    return-void
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    .prologue
    .line 3127
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;)[Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    .prologue
    .line 3127
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;)Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    .prologue
    .line 3127
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mRecyclerListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

    return-object v0
.end method

.method static synthetic access$802(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;)Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;
    .param p1, "x1"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

    .prologue
    .line 3127
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mRecyclerListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

    return-object p1
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;)[Landroid/view/View;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;

    .prologue
    .line 3127
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    return-object v0
.end method

.method private pruneScrapViews()V
    .registers 13

    .prologue
    .line 3366
    iget-object v9, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    array-length v3, v9

    .line 3367
    .local v3, "maxViews":I
    iget v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    .line 3368
    .local v8, "viewTypeCount":I
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    .line 3369
    .local v5, "scrapViews":[Ljava/util/ArrayList;, "[Ljava/util/ArrayList<Landroid/view/View;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    if-ge v1, v8, :cond_2d

    .line 3370
    aget-object v4, v5, v1

    .line 3371
    .local v4, "scrapPile":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 3372
    .local v6, "size":I
    sub-int v0, v6, v3

    .line 3373
    .local v0, "extras":I
    add-int/lit8 v6, v6, -0x1

    .line 3374
    const/4 v2, 0x0

    .local v2, "j":I
    move v7, v6

    .end local v6    # "size":I
    .local v7, "size":I
    :goto_16
    if-ge v2, v0, :cond_2a

    .line 3375
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    add-int/lit8 v6, v7, -0x1

    .end local v7    # "size":I
    .restart local v6    # "size":I
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    const/4 v11, 0x0

    invoke-static {v10, v9, v11}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->access$1600(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;Landroid/view/View;Z)V

    .line 3374
    add-int/lit8 v2, v2, 0x1

    move v7, v6

    .end local v6    # "size":I
    .restart local v7    # "size":I
    goto :goto_16

    .line 3369
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 3378
    .end local v0    # "extras":I
    .end local v2    # "j":I
    .end local v4    # "scrapPile":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v7    # "size":I
    :cond_2d
    return-void
.end method


# virtual methods
.method addScrapView(Landroid/view/View;)V
    .registers 6
    .param p1, "scrap"    # Landroid/view/View;

    .prologue
    .line 3287
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .line 3288
    .local v0, "lp":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    if-nez v0, :cond_9

    .line 3313
    :cond_8
    :goto_8
    return-void

    .line 3294
    :cond_9
    iget v1, v0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    .line 3295
    .local v1, "viewType":I
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v2

    if-nez v2, :cond_1b

    .line 3296
    const/4 v2, -0x2

    if-eq v1, v2, :cond_8

    .line 3297
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    const/4 v3, 0x0

    invoke-static {v2, p1, v3}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->access$1400(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;Landroid/view/View;Z)V

    goto :goto_8

    .line 3302
    :cond_1b
    iget v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_32

    .line 3303
    invoke-virtual {p1}, Landroid/view/View;->onStartTemporaryDetach()V

    .line 3304
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3310
    :goto_28
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mRecyclerListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

    if-eqz v2, :cond_8

    .line 3311
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mRecyclerListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

    invoke-interface {v2, p1}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;->onMovedToScrapHeap(Landroid/view/View;)V

    goto :goto_8

    .line 3306
    :cond_32
    invoke-virtual {p1}, Landroid/view/View;->onStartTemporaryDetach()V

    .line 3307
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28
.end method

.method clear()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    .line 3193
    iget v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_20

    .line 3194
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 3195
    .local v2, "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 3196
    .local v3, "scrapCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_d
    if-ge v0, v3, :cond_44

    .line 3197
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    add-int/lit8 v5, v3, -0x1

    sub-int/2addr v5, v0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-static {v6, v5, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->access$1200(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;Landroid/view/View;Z)V

    .line 3196
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 3200
    .end local v0    # "i":I
    .end local v2    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v3    # "scrapCount":I
    :cond_20
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    .line 3201
    .local v4, "typeCount":I
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_23
    if-ge v0, v4, :cond_44

    .line 3202
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v2, v5, v0

    .line 3203
    .restart local v2    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 3204
    .restart local v3    # "scrapCount":I
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_2e
    if-ge v1, v3, :cond_41

    .line 3205
    iget-object v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    add-int/lit8 v5, v3, -0x1

    sub-int/2addr v5, v1

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-static {v6, v5, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->access$1300(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;Landroid/view/View;Z)V

    .line 3204
    add-int/lit8 v1, v1, 0x1

    goto :goto_2e

    .line 3201
    :cond_41
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 3209
    .end local v1    # "j":I
    .end local v2    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v3    # "scrapCount":I
    .end local v4    # "typeCount":I
    :cond_44
    return-void
.end method

.method fillActiveViews(II)V
    .registers 9
    .param p1, "childCount"    # I
    .param p2, "firstActivePosition"    # I

    .prologue
    .line 3219
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    array-length v4, v4

    if-ge v4, p1, :cond_9

    .line 3220
    new-array v4, p1, [Landroid/view/View;

    iput-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 3222
    :cond_9
    iput p2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mFirstActivePosition:I

    .line 3224
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 3225
    .local v0, "activeViews":[Landroid/view/View;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    if-ge v2, p1, :cond_28

    .line 3226
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 3227
    .local v1, "child":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    .line 3229
    .local v3, "lp":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    if-eqz v3, :cond_25

    iget v4, v3, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    const/4 v5, -0x2

    if-eq v4, v5, :cond_25

    .line 3232
    aput-object v1, v0, v2

    .line 3225
    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 3235
    .end local v1    # "child":Landroid/view/View;
    .end local v3    # "lp":Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;
    :cond_28
    return-void
.end method

.method getActiveView(I)Landroid/view/View;
    .registers 7
    .param p1, "position"    # I

    .prologue
    const/4 v3, 0x0

    .line 3245
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mFirstActivePosition:I

    sub-int v1, p1, v4

    .line 3246
    .local v1, "index":I
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 3247
    .local v0, "activeViews":[Landroid/view/View;
    if-ltz v1, :cond_11

    array-length v4, v0

    if-ge v1, v4, :cond_11

    .line 3248
    aget-object v2, v0, v1

    .line 3249
    .local v2, "match":Landroid/view/View;
    aput-object v3, v0, v1

    .line 3252
    .end local v2    # "match":Landroid/view/View;
    :goto_10
    return-object v2

    :cond_11
    move-object v2, v3

    goto :goto_10
.end method

.method getScrapView(I)Landroid/view/View;
    .registers 8
    .param p1, "position"    # I

    .prologue
    const/4 v3, 0x0

    .line 3260
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_17

    .line 3261
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 3262
    .local v0, "scrapViews":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 3263
    .local v1, "size":I
    if-lez v1, :cond_16

    .line 3264
    add-int/lit8 v3, v1, -0x1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 3278
    .end local v0    # "scrapViews":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v1    # "size":I
    :cond_16
    :goto_16
    return-object v3

    .line 3269
    :cond_17
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    iget-object v4, v4, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v4, p1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v2

    .line 3270
    .local v2, "whichScrap":I
    if-ltz v2, :cond_16

    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    array-length v4, v4

    if-ge v2, v4, :cond_16

    .line 3271
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v0, v4, v2

    .line 3272
    .restart local v0    # "scrapViews":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 3273
    .restart local v1    # "size":I
    if-lez v1, :cond_16

    .line 3274
    add-int/lit8 v3, v1, -0x1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    goto :goto_16
.end method

.method public markChildrenDirty()V
    .registers 8

    .prologue
    .line 3167
    iget v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1a

    .line 3168
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 3169
    .local v2, "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 3170
    .local v3, "scrapCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_c
    if-ge v0, v3, :cond_39

    .line 3171
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->forceLayout()V

    .line 3170
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    .line 3174
    .end local v0    # "i":I
    .end local v2    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v3    # "scrapCount":I
    :cond_1a
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    .line 3175
    .local v4, "typeCount":I
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1d
    if-ge v0, v4, :cond_39

    .line 3176
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v2, v5, v0

    .line 3177
    .restart local v2    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 3178
    .restart local v3    # "scrapCount":I
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_28
    if-ge v1, v3, :cond_36

    .line 3179
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->forceLayout()V

    .line 3178
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 3175
    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 3183
    .end local v1    # "j":I
    .end local v2    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v3    # "scrapCount":I
    .end local v4    # "typeCount":I
    :cond_39
    return-void
.end method

.method reclaimScrapViews(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 3384
    .local p1, "views":Ljava/util/List;, "Ljava/util/List<Landroid/view/View;>;"
    iget v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_b

    .line 3385
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    invoke-interface {p1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3394
    :cond_a
    return-void

    .line 3387
    :cond_b
    iget v3, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    .line 3388
    .local v3, "viewTypeCount":I
    iget-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    .line 3389
    .local v2, "scrapViews":[Ljava/util/ArrayList;, "[Ljava/util/ArrayList<Landroid/view/View;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_10
    if-ge v0, v3, :cond_a

    .line 3390
    aget-object v1, v2, v0

    .line 3391
    .local v1, "scrapPile":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3389
    add-int/lit8 v0, v0, 0x1

    goto :goto_10
.end method

.method scrapActiveViews()V
    .registers 12

    .prologue
    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 3319
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 3320
    .local v0, "activeViews":[Landroid/view/View;
    iget-object v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mRecyclerListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

    if-eqz v10, :cond_35

    move v2, v8

    .line 3321
    .local v2, "hasListener":Z
    :goto_9
    iget v10, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    if-le v10, v8, :cond_37

    move v4, v8

    .line 3323
    .local v4, "multipleScraps":Z
    :goto_e
    iget-object v5, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 3324
    .local v5, "scrapViews":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    array-length v1, v0

    .line 3325
    .local v1, "count":I
    add-int/lit8 v3, v1, -0x1

    .local v3, "i":I
    :goto_13
    if-ltz v3, :cond_4d

    .line 3326
    aget-object v6, v0, v3

    .line 3327
    .local v6, "victim":Landroid/view/View;
    if-eqz v6, :cond_32

    .line 3328
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;

    iget v7, v8, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$LayoutParams;->viewType:I

    .line 3330
    .local v7, "whichScrap":I
    const/4 v8, 0x0

    aput-object v8, v0, v3

    .line 3332
    invoke-virtual {p0, v7}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->shouldRecycleViewType(I)Z

    move-result v8

    if-nez v8, :cond_39

    .line 3334
    const/4 v8, -0x2

    if-eq v7, v8, :cond_32

    .line 3335
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->this$0:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;

    invoke-static {v8, v6, v9}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;->access$1500(Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView;Landroid/view/View;Z)V

    .line 3325
    .end local v7    # "whichScrap":I
    :cond_32
    :goto_32
    add-int/lit8 v3, v3, -0x1

    goto :goto_13

    .end local v1    # "count":I
    .end local v2    # "hasListener":Z
    .end local v3    # "i":I
    .end local v4    # "multipleScraps":Z
    .end local v5    # "scrapViews":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v6    # "victim":Landroid/view/View;
    :cond_35
    move v2, v9

    .line 3320
    goto :goto_9

    .restart local v2    # "hasListener":Z
    :cond_37
    move v4, v9

    .line 3321
    goto :goto_e

    .line 3340
    .restart local v1    # "count":I
    .restart local v3    # "i":I
    .restart local v4    # "multipleScraps":Z
    .restart local v5    # "scrapViews":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .restart local v6    # "victim":Landroid/view/View;
    .restart local v7    # "whichScrap":I
    :cond_39
    if-eqz v4, :cond_3f

    .line 3341
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v5, v8, v7

    .line 3343
    :cond_3f
    invoke-virtual {v6}, Landroid/view/View;->onStartTemporaryDetach()V

    .line 3344
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3346
    if-eqz v2, :cond_32

    .line 3347
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mRecyclerListener:Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;

    invoke-interface {v8, v6}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecyclerListener;->onMovedToScrapHeap(Landroid/view/View;)V

    goto :goto_32

    .line 3358
    .end local v6    # "victim":Landroid/view/View;
    .end local v7    # "whichScrap":I
    :cond_4d
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->pruneScrapViews()V

    .line 3359
    return-void
.end method

.method setCacheColorHint(I)V
    .registers 12
    .param p1, "color"    # I

    .prologue
    .line 3402
    iget v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_1a

    .line 3403
    iget-object v4, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 3404
    .local v4, "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 3405
    .local v5, "scrapCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    if-ge v2, v5, :cond_39

    .line 3406
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    invoke-virtual {v8, p1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    .line 3405
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 3409
    .end local v2    # "i":I
    .end local v4    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v5    # "scrapCount":I
    :cond_1a
    iget v6, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    .line 3410
    .local v6, "typeCount":I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_1d
    if-ge v2, v6, :cond_39

    .line 3411
    iget-object v8, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    aget-object v4, v8, v2

    .line 3412
    .restart local v4    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 3413
    .restart local v5    # "scrapCount":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_28
    if-ge v3, v5, :cond_36

    .line 3414
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    invoke-virtual {v8, p1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    .line 3413
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    .line 3410
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 3419
    .end local v3    # "j":I
    .end local v4    # "scrap":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/View;>;"
    .end local v5    # "scrapCount":I
    .end local v6    # "typeCount":I
    :cond_39
    iget-object v0, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mActiveViews:[Landroid/view/View;

    .line 3420
    .local v0, "activeViews":[Landroid/view/View;
    array-length v1, v0

    .line 3421
    .local v1, "count":I
    const/4 v2, 0x0

    :goto_3d
    if-ge v2, v1, :cond_49

    .line 3422
    aget-object v7, v0, v2

    .line 3423
    .local v7, "victim":Landroid/view/View;
    if-eqz v7, :cond_46

    .line 3424
    invoke-virtual {v7, p1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    .line 3421
    :cond_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 3427
    .end local v7    # "victim":Landroid/view/View;
    :cond_49
    return-void
.end method

.method public setViewTypeCount(I)V
    .registers 6
    .param p1, "viewTypeCount"    # I

    .prologue
    .line 3153
    const/4 v2, 0x1

    if-ge p1, v2, :cond_b

    .line 3154
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Can\'t have a viewTypeCount < 1"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 3157
    :cond_b
    new-array v1, p1, [Ljava/util/ArrayList;

    .line 3158
    .local v1, "scrapViews":[Ljava/util/ArrayList;, "[Ljava/util/ArrayList<Landroid/view/View;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_e
    if-ge v0, p1, :cond_1a

    .line 3159
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    aput-object v2, v1, v0

    .line 3158
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 3161
    :cond_1a
    iput p1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mViewTypeCount:I

    .line 3162
    const/4 v2, 0x0

    aget-object v2, v1, v2

    iput-object v2, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mCurrentScrap:Ljava/util/ArrayList;

    .line 3163
    iput-object v1, p0, Lcom/samsung/musicplus/widget/list/horizontal/TwoWayAbsListView$RecycleBin;->mScrapViews:[Ljava/util/ArrayList;

    .line 3164
    return-void
.end method

.method public shouldRecycleViewType(I)Z
    .registers 3
    .param p1, "viewType"    # I

    .prologue
    .line 3186
    if-ltz p1, :cond_4

    const/4 v0, 0x1

    :goto_3
    return v0

    :cond_4
    const/4 v0, 0x0

    goto :goto_3
.end method
