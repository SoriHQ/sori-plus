.class public abstract Lcom/samsung/musicplus/widget/fragment/ListFragment;
.super Lcom/samsung/musicplus/MusicBaseFragment;
.source "ListFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;


# static fields
.field public static final MUSIC_GRID_VIEW:I = 0x1

.field public static final MUSIC_LIST_VIEW:I


# instance fields
.field private mAdapter:Landroid/widget/ListAdapter;

.field private mEmptyViewStub:Landroid/view/View;

.field private final mHandler:Landroid/os/Handler;

.field private mHasOption:Z

.field private final mInvalidator:Ljava/lang/Runnable;

.field private mListContainer:Landroid/view/View;

.field private mListShown:Z

.field private mListView:Landroid/widget/AbsListView;

.field private mNoItemBackgroundView:Landroid/widget/ImageView;

.field private mNoItemImageView:Landroid/widget/ImageView;

.field private mNoItemTextView:Landroid/widget/TextView;

.field private final mOnClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private final mOnLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

.field private mProgressContainer:Landroid/view/View;

.field private final mRequestFocus:Ljava/lang/Runnable;

.field private mViewType:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 91
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseFragment;-><init>()V

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mHandler:Landroid/os/Handler;

    .line 51
    new-instance v0, Lcom/samsung/musicplus/widget/fragment/ListFragment$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment$1;-><init>(Lcom/samsung/musicplus/widget/fragment/ListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mRequestFocus:Ljava/lang/Runnable;

    .line 58
    new-instance v0, Lcom/samsung/musicplus/widget/fragment/ListFragment$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment$2;-><init>(Lcom/samsung/musicplus/widget/fragment/ListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mOnClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 65
    new-instance v0, Lcom/samsung/musicplus/widget/fragment/ListFragment$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment$3;-><init>(Lcom/samsung/musicplus/widget/fragment/ListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mOnLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    .line 435
    iput v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mViewType:I

    .line 523
    new-instance v0, Lcom/samsung/musicplus/widget/fragment/ListFragment$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment$4;-><init>(Lcom/samsung/musicplus/widget/fragment/ListFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mInvalidator:Ljava/lang/Runnable;

    .line 537
    iput-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mHasOption:Z

    .line 92
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/fragment/ListFragment;)Landroid/widget/AbsListView;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/fragment/ListFragment;

    .prologue
    .line 47
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/widget/fragment/ListFragment;)Landroid/widget/ListAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/fragment/ListFragment;

    .prologue
    .line 47
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method private ensureGrid()V
    .registers 6

    .prologue
    .line 405
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    instance-of v3, v3, Lcom/samsung/musicplus/widget/list/MusicGridView;

    if-eqz v3, :cond_7

    .line 429
    :goto_6
    return-void

    .line 409
    :cond_7
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 410
    .local v2, "root":Landroid/view/ViewGroup;
    if-nez v2, :cond_17

    .line 411
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Content view not yet created"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 414
    :cond_17
    const v3, 0x7f0a0060

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 415
    .local v1, "rawGridViewStub":Landroid/view/View;
    instance-of v3, v1, Landroid/view/ViewStub;

    if-eqz v3, :cond_27

    .line 416
    check-cast v1, Landroid/view/ViewStub;

    .end local v1    # "rawGridViewStub":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 419
    :cond_27
    const v3, 0x7f0a0072

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 420
    .local v0, "rawGridView":Landroid/view/View;
    instance-of v3, v0, Lcom/samsung/musicplus/widget/list/MusicGridView;

    if-nez v3, :cond_3a

    .line 421
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Content has view with id attribute \'R.id.grid\' that is not a MusicGridView class"

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 425
    :cond_3a
    check-cast v0, Landroid/widget/AbsListView;

    .end local v0    # "rawGridView":Landroid/view/View;
    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    .line 427
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    iget-object v4, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mOnClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v3, v4}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 428
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    iget-object v4, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mOnLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {v3, v4}, Landroid/widget/AdapterView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    goto :goto_6
.end method

.method private ensureList()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 372
    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    instance-of v2, v2, Lcom/samsung/musicplus/widget/list/MusicListView;

    if-eqz v2, :cond_8

    .line 402
    :goto_7
    return-void

    .line 376
    :cond_8
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 377
    .local v1, "root":Landroid/view/ViewGroup;
    if-nez v1, :cond_18

    .line 378
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Content view not yet created"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 381
    :cond_18
    const v2, 0x7f0a005d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    .line 382
    const v2, 0x7f0a005e

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    .line 383
    const v2, 0x7f0a005f

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 384
    .local v0, "rawListView":Landroid/view/View;
    instance-of v2, v0, Lcom/samsung/musicplus/widget/list/MusicListView;

    if-nez v2, :cond_3d

    .line 385
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Content has view with id attribute \'R.id.list\' that is not a MusicListView class"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 389
    :cond_3d
    check-cast v0, Landroid/widget/AbsListView;

    .end local v0    # "rawListView":Landroid/view/View;
    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    .line 391
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListShown:Z

    .line 392
    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mOnClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 393
    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mOnLongClickListener:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/AdapterView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 394
    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    if-nez v2, :cond_5d

    .line 397
    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    if-eqz v2, :cond_5d

    .line 398
    invoke-direct {p0, v4, v4}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setListShown(ZZ)V

    .line 401
    :cond_5d
    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mRequestFocus:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_7
.end method

.method private setEmptyViewIcon()V
    .registers 3

    .prologue
    .line 268
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0044

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemImageView:Landroid/widget/ImageView;

    .line 269
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemImageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 270
    return-void
.end method

.method private setListShown(ZZ)V
    .registers 9
    .param p1, "shown"    # Z
    .param p2, "animate"    # Z

    .prologue
    const v5, 0x10a0001

    const/high16 v4, 0x10a0000

    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 324
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListShown:Z

    if-ne v0, p1, :cond_d

    .line 357
    :goto_c
    return-void

    .line 328
    :cond_d
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    if-nez v0, :cond_19

    .line 329
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can\'t be used with a custom content view"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 331
    :cond_19
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListShown:Z

    .line 332
    if-eqz p1, :cond_4f

    .line 333
    if-eqz p2, :cond_44

    .line 334
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 336
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 342
    :goto_39
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 343
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_c

    .line 339
    :cond_44
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 340
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    goto :goto_39

    .line 345
    :cond_4f
    if-eqz p2, :cond_76

    .line 346
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 348
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 354
    :goto_6b
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 355
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_c

    .line 351
    :cond_76
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 352
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    goto :goto_6b
.end method


# virtual methods
.method public getAbsListView()Landroid/widget/AbsListView;
    .registers 2

    .prologue
    .line 476
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    return-object v0
.end method

.method public getListAdapter()Landroid/widget/ListAdapter;
    .registers 2

    .prologue
    .line 363
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public getListContainer()Landroid/view/ViewGroup;
    .registers 2

    .prologue
    .line 480
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getListView()Landroid/widget/ListView;
    .registers 2

    .prologue
    .line 491
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->ensureList()V

    .line 492
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    check-cast v0, Lcom/samsung/musicplus/widget/list/MusicListView;

    return-object v0
.end method

.method public getProgressContainer()Landroid/view/ViewGroup;
    .registers 2

    .prologue
    .line 484
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getSelectedItemId()J
    .registers 3

    .prologue
    .line 218
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->ensureList()V

    .line 219
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemId()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSelectedItemPosition()I
    .registers 2

    .prologue
    .line 210
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->ensureList()V

    .line 211
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v0

    return v0
.end method

.method public getViewCount()I
    .registers 2

    .prologue
    .line 467
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getCount()I

    move-result v0

    return v0
.end method

.method public getViewType()I
    .registers 2

    .prologue
    .line 463
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mViewType:I

    return v0
.end method

.method protected invalidateAllViews()V
    .registers 5

    .prologue
    .line 509
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    if-eqz v0, :cond_1a

    .line 510
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    if-eqz v0, :cond_1a

    .line 513
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mInvalidator:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 514
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mInvalidator:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 517
    :cond_1a
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 96
    if-eqz p1, :cond_e

    const-string v0, "hasOptionMenu"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 97
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setHasOptionsMenu(Z)V

    .line 99
    :cond_e
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseFragment;->onCreate(Landroid/os/Bundle;)V

    .line 100
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 104
    const v0, 0x7f04000b

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onDestroyView()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 130
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mRequestFocus:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 131
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    if-eqz v0, :cond_11

    .line 132
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, v2}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 134
    :cond_11
    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    .line 135
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListShown:Z

    .line 136
    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListContainer:Landroid/view/View;

    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mProgressContainer:Landroid/view/View;

    .line 137
    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mEmptyViewStub:Landroid/view/View;

    .line 138
    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemImageView:Landroid/widget/ImageView;

    .line 139
    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemTextView:Landroid/widget/TextView;

    .line 140
    iput-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemBackgroundView:Landroid/widget/ImageView;

    .line 141
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseFragment;->onDestroyView()V

    .line 142
    return-void
.end method

.method public onFragmentWindowFocusChanged(Z)V
    .registers 2
    .param p1, "hasFocus"    # Z

    .prologue
    .line 548
    return-void
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 6
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 162
    return-void
.end method

.method public onListItemLongClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)Z
    .registers 7
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 175
    const/4 v0, 0x0

    return v0
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 146
    const-string v0, "hasOptionMenu"

    iget-boolean v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mHasOption:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 147
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 148
    return-void
.end method

.method public onStop()V
    .registers 2

    .prologue
    .line 118
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    if-eqz v0, :cond_d

    .line 120
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    check-cast v0, Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/list/TrackListAdapter;->stopUpdateView()V

    .line 122
    :cond_d
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseFragment;->onStop()V

    .line 123
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 112
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 113
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->ensureList()V

    .line 114
    return-void
.end method

.method public receivePlayerState(Ljava/lang/String;)V
    .registers 3
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 497
    const-string v0, "com.android.music.playstatechanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->isTalkBackEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 503
    :cond_12
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->invalidateAllViews()V

    .line 506
    :cond_15
    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .registers 6
    .param p1, "adapter"    # Landroid/widget/ListAdapter;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 182
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v3, :cond_2c

    move v0, v1

    .line 183
    .local v0, "hadAdapter":Z
    :goto_7
    iput-object p1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mAdapter:Landroid/widget/ListAdapter;

    .line 184
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    if-eqz v3, :cond_2b

    .line 185
    iget-object v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v3, p1}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 186
    iget-boolean v3, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListShown:Z

    if-nez v3, :cond_26

    if-nez v0, :cond_26

    .line 189
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    if-eqz v3, :cond_23

    move v2, v1

    :cond_23
    invoke-direct {p0, v1, v2}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setListShown(ZZ)V

    .line 191
    :cond_26
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {p0, v1}, Landroid/app/Fragment;->registerForContextMenu(Landroid/view/View;)V

    .line 193
    :cond_2b
    return-void

    .end local v0    # "hadAdapter":Z
    :cond_2c
    move v0, v2

    .line 182
    goto :goto_7
.end method

.method protected setEmptyView(I)V
    .registers 4
    .param p1, "noItemTextId"    # I

    .prologue
    .line 228
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 229
    .local v0, "noItemText":Ljava/lang/CharSequence;
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewText(Ljava/lang/CharSequence;)V

    .line 230
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewIcon()V

    .line 231
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewNoBackground()V

    .line 232
    return-void
.end method

.method protected setEmptyView(Ljava/lang/CharSequence;)V
    .registers 2
    .param p1, "noItemText"    # Ljava/lang/CharSequence;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 241
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewText(Ljava/lang/CharSequence;)V

    .line 242
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewIcon()V

    .line 243
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewNoBackground()V

    .line 244
    return-void
.end method

.method protected setEmptyViewNoBackground()V
    .registers 3

    .prologue
    .line 273
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a00bc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemBackgroundView:Landroid/widget/ImageView;

    .line 274
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemBackgroundView:Landroid/widget/ImageView;

    if-eqz v0, :cond_1a

    .line 275
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemBackgroundView:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 277
    :cond_1a
    return-void
.end method

.method protected setEmptyViewText(Ljava/lang/CharSequence;)V
    .registers 5
    .param p1, "noItemText"    # Ljava/lang/CharSequence;

    .prologue
    .line 254
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 255
    .local v0, "root":Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mEmptyViewStub:Landroid/view/View;

    if-nez v1, :cond_20

    .line 256
    const v1, 0x7f0a0061

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mEmptyViewStub:Landroid/view/View;

    .line 257
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mEmptyViewStub:Landroid/view/View;

    instance-of v1, v1, Landroid/view/ViewStub;

    if-eqz v1, :cond_20

    .line 258
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mEmptyViewStub:Landroid/view/View;

    check-cast v1, Landroid/view/ViewStub;

    invoke-virtual {v1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 262
    :cond_20
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mEmptyViewStub:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/AdapterView;->setEmptyView(Landroid/view/View;)V

    .line 263
    const v1, 0x7f0a0045

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemTextView:Landroid/widget/TextView;

    .line 264
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemTextView:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    return-void
.end method

.method protected setEmptyViewTextOnly(Ljava/lang/CharSequence;)V
    .registers 4
    .param p1, "noItemText"    # Ljava/lang/CharSequence;

    .prologue
    .line 280
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_b

    .line 281
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mNoItemImageView:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 283
    :cond_b
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewText(Ljava/lang/CharSequence;)V

    .line 284
    return-void
.end method

.method public setHasOptionsMenu(Z)V
    .registers 2
    .param p1, "hasMenu"    # Z

    .prologue
    .line 541
    invoke-super {p0, p1}, Landroid/app/Fragment;->setHasOptionsMenu(Z)V

    .line 542
    iput-boolean p1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mHasOption:Z

    .line 543
    return-void
.end method

.method public setListShown(Z)V
    .registers 3
    .param p1, "shown"    # Z

    .prologue
    .line 302
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setListShown(ZZ)V

    .line 303
    return-void
.end method

.method public setListShownNoAnimation(Z)V
    .registers 3
    .param p1, "shown"    # Z

    .prologue
    .line 310
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setListShown(ZZ)V

    .line 311
    return-void
.end method

.method public setSelection(I)V
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 202
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->ensureList()V

    .line 203
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, p1}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 204
    return-void
.end method

.method protected setViewType(I)V
    .registers 6
    .param p1, "viewType"    # I

    .prologue
    const/4 v3, 0x0

    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 443
    iput p1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mViewType:I

    .line 444
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mViewType:I

    if-nez v0, :cond_2a

    .line 445
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/MusicGridView;

    if-eqz v0, :cond_1a

    .line 446
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 447
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, v3}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 449
    :cond_1a
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->ensureList()V

    .line 450
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 459
    :goto_22
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mRequestFocus:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 460
    return-void

    .line 452
    :cond_2a
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/list/MusicListView;

    if-eqz v0, :cond_3a

    .line 453
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 454
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, v3}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 456
    :cond_3a
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->ensureGrid()V

    .line 457
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/ListFragment;->mListView:Landroid/widget/AbsListView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_22
.end method
