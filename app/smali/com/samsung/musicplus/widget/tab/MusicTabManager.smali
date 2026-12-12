.class public Lcom/samsung/musicplus/widget/tab/MusicTabManager;
.super Ljava/lang/Object;
.source "MusicTabManager.java"

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;,
        Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final mContainerId:I

.field private final mFragment:Landroid/app/Fragment;

.field private mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

.field private mLayoutInflater:Landroid/view/LayoutInflater;

.field private final mListener:Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;

.field private mPrevTab:Landroid/view/View;

.field private mPrevText:Ljava/lang/String;

.field private final mRootView:Landroid/view/View;

.field private final mTabHost:Landroid/widget/TabHost;

.field private mTabLists:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mTabSelectedTexts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mTabs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Fragment;Landroid/view/View;I)V
    .registers 6
    .param p1, "fragment"    # Landroid/app/Fragment;
    .param p2, "rootView"    # Landroid/view/View;
    .param p3, "containerId"    # I

    .prologue
    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const-string v0, "MusicTabManager"

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->TAG:Ljava/lang/String;

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabs:Ljava/util/HashMap;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    .line 111
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    .line 112
    instance-of v0, p1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;

    if-eqz v0, :cond_42

    .line 113
    check-cast p1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;

    .end local p1    # "fragment":Landroid/app/Fragment;
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mListener:Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;

    .line 117
    :goto_26
    iput-object p2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mRootView:Landroid/view/View;

    .line 118
    iput p3, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mContainerId:I

    .line 119
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mRootView:Landroid/view/View;

    const v1, 0x1020012

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    .line 120
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->setup()V

    .line 121
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, p0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 122
    return-void

    .line 115
    .restart local p1    # "fragment":Landroid/app/Fragment;
    :cond_42
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mListener:Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;

    goto :goto_26
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/MusicTabManager;

    .prologue
    .line 45
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->scrollSelector()V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)Landroid/widget/TabHost;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/MusicTabManager;

    .prologue
    .line 45
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/widget/tab/MusicTabManager;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/MusicTabManager;
    .param p1, "x1"    # Z

    .prologue
    .line 45
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->changeFocus(Z)V

    return-void
.end method

.method private addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V
    .registers 9
    .param p1, "tabSpec"    # Landroid/widget/TabHost$TabSpec;
    .param p3, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TabHost$TabSpec;",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .prologue
    .line 225
    .local p2, "clss":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo$DummyTabFactory;

    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v4}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo$DummyTabFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v3}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    .line 227
    invoke-virtual {p1}, Landroid/widget/TabHost$TabSpec;->getTag()Ljava/lang/String;

    move-result-object v2

    .line 228
    .local v2, "tag":Ljava/lang/String;
    new-instance v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    invoke-direct {v1, v2, p2, p3}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 233
    .local v1, "info":Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v3}, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v3

    iput-object v3, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    .line 234
    iget-object v3, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    if-eqz v3, :cond_41

    iget-object v3, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v3}, Landroid/app/Fragment;->isDetached()Z

    move-result v3

    if-nez v3, :cond_41

    .line 235
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v3}, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 236
    .local v0, "ft":Landroid/app/FragmentTransaction;
    iget-object v3, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v0, v3}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 237
    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 239
    .end local v0    # "ft":Landroid/app/FragmentTransaction;
    :cond_41
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabs:Ljava/util/HashMap;

    invoke-virtual {v3, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v3, p1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 241
    return-void
.end method

.method private addTabs([IILandroid/os/Bundle;[Ljava/lang/String;)V
    .registers 13
    .param p1, "tabs"    # [I
    .param p2, "index"    # I
    .param p3, "args"    # Landroid/os/Bundle;
    .param p4, "selectedTexts"    # [Ljava/lang/String;

    .prologue
    .line 179
    if-gez p2, :cond_3

    .line 180
    const/4 p2, 0x0

    .line 182
    :cond_3
    array-length v5, p1

    .line 188
    .local v5, "length":I
    const v0, 0x7fffffff

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->resetCurrnetTab(I)Z

    move-result v6

    .line 189
    .local v6, "doTrick":Z
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_c
    if-ge v7, v5, :cond_38

    .line 190
    aget v1, p1, v7

    if-nez p4, :cond_35

    const/4 v3, 0x0

    :goto_13
    add-int/lit8 v4, v7, 0x1

    move-object v0, p0

    move-object v2, p3

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->addTab(ILandroid/os/Bundle;Ljava/lang/String;II)V

    .line 191
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 192
    if-eqz v6, :cond_32

    if-ne p2, v7, :cond_32

    .line 195
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->resetCurrnetTab(I)Z

    .line 196
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->setCurrentTab(I)V

    .line 189
    :cond_32
    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    .line 190
    :cond_35
    aget-object v3, p4, v7

    goto :goto_13

    .line 199
    :cond_38
    if-nez v6, :cond_3d

    .line 201
    invoke-virtual {p0, p2}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->setCurrentTab(I)V

    .line 203
    :cond_3d
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    new-instance v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$1;-><init>(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->post(Ljava/lang/Runnable;)Z

    .line 210
    return-void
.end method

.method private changeFocus(Z)V
    .registers 4
    .param p1, "focusable"    # Z

    .prologue
    .line 578
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TabWidget;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1d

    .line 579
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setFocusable(Z)V

    .line 578
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 581
    :cond_1d
    return-void
.end method

.method private detachList(Ljava/lang/String;)V
    .registers 5
    .param p1, "listTag"    # Ljava/lang/String;

    .prologue
    .line 385
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v2}, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    .line 386
    .local v1, "fm":Landroid/app/FragmentManager;
    invoke-virtual {v1, p1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 387
    .local v0, "fg":Landroid/app/Fragment;
    if-eqz v0, :cond_17

    .line 388
    invoke-virtual {v1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 390
    :cond_17
    return-void
.end method

.method private getLastSelectedTabIndex([ILjava/lang/String;)I
    .registers 7
    .param p1, "tabs"    # [I
    .param p2, "list"    # Ljava/lang/String;

    .prologue
    .line 362
    array-length v0, p1

    .line 363
    .local v0, "count":I
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 364
    .local v2, "listType":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    if-ge v1, v0, :cond_14

    .line 365
    aget v3, p1, v1

    if-ne v3, v2, :cond_11

    .line 369
    .end local v1    # "i":I
    :goto_10
    return v1

    .line 364
    .restart local v1    # "i":I
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 369
    :cond_14
    const/4 v1, -0x1

    goto :goto_10
.end method

.method private getNewTabIndex(I)I
    .registers 3
    .param p1, "index"    # I

    .prologue
    .line 393
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getCurrentTab()I

    move-result v0

    .line 395
    .local v0, "currentTabIndex":I
    if-ne v0, p1, :cond_8

    .line 396
    const/4 v0, 0x0

    .line 400
    .end local v0    # "currentTabIndex":I
    :cond_7
    :goto_7
    return v0

    .line 397
    .restart local v0    # "currentTabIndex":I
    :cond_8
    if-ge p1, v0, :cond_7

    .line 398
    add-int/lit8 v0, v0, -0x1

    goto :goto_7
.end method

.method private resetCurrnetTab(I)Z
    .registers 8
    .param p1, "value"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 134
    :try_start_2
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "mCurrentTab"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 135
    .local v1, "f":Ljava/lang/reflect/Field;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 136
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1, v4, p1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_17} :catch_1b
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_17} :catch_1e

    .line 147
    .end local v1    # "f":Ljava/lang/reflect/Field;
    :goto_17
    return v2

    .line 137
    :catch_18
    move-exception v0

    .local v0, "e":Ljava/lang/NoSuchFieldException;
    move v2, v3

    .line 139
    goto :goto_17

    .line 140
    .end local v0    # "e":Ljava/lang/NoSuchFieldException;
    :catch_1b
    move-exception v0

    .local v0, "e":Ljava/lang/IllegalArgumentException;
    move v2, v3

    .line 142
    goto :goto_17

    .line 143
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1e
    move-exception v0

    .local v0, "e":Ljava/lang/IllegalAccessException;
    move v2, v3

    .line 145
    goto :goto_17
.end method

.method private scrollSelector()V
    .registers 10

    .prologue
    .line 540
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mRootView:Landroid/view/View;

    const v8, 0x7f0a00ba

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/HorizontalScrollView;

    .line 542
    .local v2, "scrollView":Landroid/widget/HorizontalScrollView;
    if-eqz v2, :cond_11

    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    if-nez v7, :cond_12

    .line 555
    :cond_11
    :goto_11
    return-void

    .line 545
    :cond_12
    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result v5

    .line 546
    .local v5, "w":I
    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v3

    .line 547
    .local v3, "scrollX":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v7}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v4

    .line 548
    .local v4, "v":Landroid/view/View;
    if-eqz v4, :cond_11

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    sub-int/2addr v7, v3

    if-ltz v7, :cond_30

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v7

    sub-int/2addr v7, v3

    if-le v7, v5, :cond_11

    .line 550
    :cond_30
    div-int/lit8 v1, v5, 0x2

    .line 551
    .local v1, "containerCenter":I
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    add-int v0, v7, v8

    .line 552
    .local v0, "buttonCenter":I
    sub-int v6, v0, v1

    .line 553
    .local v6, "x":I
    invoke-virtual {v2}, Landroid/widget/HorizontalScrollView;->getScrollY()I

    move-result v7

    invoke-virtual {v2, v6, v7}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    goto :goto_11
.end method

.method private selectTabText(Landroid/view/View;Ljava/lang/String;)V
    .registers 5
    .param p1, "tab"    # Landroid/view/View;
    .param p2, "selectedText"    # Ljava/lang/String;

    .prologue
    .line 496
    if-eqz p2, :cond_1a

    .line 497
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mPrevTab:Landroid/view/View;

    .line 498
    const v1, 0x7f0a0105

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 499
    .local v0, "text":Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mPrevText:Ljava/lang/String;

    .line 500
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 502
    .end local v0    # "text":Landroid/widget/TextView;
    :cond_1a
    return-void
.end method

.method private setTabView(Landroid/widget/TextView;Ljava/lang/CharSequence;II)V
    .registers 11
    .param p1, "label"    # Landroid/widget/TextView;
    .param p2, "tabName"    # Ljava/lang/CharSequence;
    .param p3, "position"    # I
    .param p4, "total"    # I

    .prologue
    const/4 v5, 0x0

    .line 293
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 294
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    const v1, 0x7f0e009a

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/app/Fragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 295
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p1, p2, v5}, Lcom/samsung/musicplus/util/UiUtils;->setTabTts(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;Z)V

    .line 296
    return-void
.end method

.method private unselectTabText(Landroid/view/View;Ljava/lang/String;)V
    .registers 5
    .param p1, "tab"    # Landroid/view/View;
    .param p2, "unselectedText"    # Ljava/lang/String;

    .prologue
    .line 505
    if-eqz p2, :cond_e

    .line 506
    const v1, 0x7f0a0105

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 507
    .local v0, "text":Landroid/widget/TextView;
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 509
    .end local v0    # "text":Landroid/widget/TextView;
    :cond_e
    return-void
.end method


# virtual methods
.method public addTab(ILandroid/os/Bundle;)V
    .registers 9
    .param p1, "listType"    # I
    .param p2, "args"    # Landroid/os/Bundle;

    .prologue
    .line 252
    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getTabCount()I

    move-result v0

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getTabCount()I

    move-result v0

    add-int/lit8 v5, v0, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->addTab(ILandroid/os/Bundle;Ljava/lang/String;II)V

    .line 253
    return-void
.end method

.method public addTab(ILandroid/os/Bundle;Ljava/lang/String;II)V
    .registers 13
    .param p1, "listType"    # I
    .param p2, "args"    # Landroid/os/Bundle;
    .param p3, "selectedText"    # Ljava/lang/String;
    .param p4, "position"    # I
    .param p5, "total"    # I

    .prologue
    .line 265
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLayoutInflater:Landroid/view/LayoutInflater;

    if-nez v4, :cond_10

    .line 269
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v4}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 272
    :cond_10
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLayoutInflater:Landroid/view/LayoutInflater;

    const v5, 0x7f040055

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 273
    .local v1, "tab":Landroid/view/View;
    const v4, 0x7f0a0105

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 274
    .local v0, "label":Landroid/widget/TextView;
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/widget/TabHost$TabSpec;->setIndicator(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    .line 275
    .local v3, "tabSpec":Landroid/widget/TabHost$TabSpec;
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabName(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 277
    .local v2, "tabName":Ljava/lang/String;
    invoke-direct {p0, v0, v2, p4, p5}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->setTabView(Landroid/widget/TextView;Ljava/lang/CharSequence;II)V

    .line 279
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    if-nez p3, :cond_54

    .end local v2    # "tabName":Ljava/lang/String;
    :goto_42
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 280
    const-class v4, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;

    invoke-direct {p0, v3, v4, p2}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 281
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    return-void

    .restart local v2    # "tabName":Ljava/lang/String;
    :cond_54
    move-object v2, p3

    .line 279
    goto :goto_42
.end method

.method public getCurrentContent()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 218
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    if-eqz v0, :cond_9

    .line 219
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v0, v0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    .line 221
    :goto_8
    return-object v0

    :cond_9
    const/4 v0, 0x0

    goto :goto_8
.end method

.method public getCurrentTab()I
    .registers 2

    .prologue
    .line 418
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    return v0
.end method

.method public getIndex([ILjava/lang/String;)I
    .registers 4
    .param p1, "tabs"    # [I
    .param p2, "tag"    # Ljava/lang/String;

    .prologue
    .line 376
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getLastSelectedTabIndex([ILjava/lang/String;)I

    move-result v0

    .line 377
    .local v0, "index":I
    if-gez v0, :cond_a

    .line 378
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->detachList(Ljava/lang/String;)V

    .line 379
    const/4 v0, 0x0

    .line 381
    :cond_a
    return v0
.end method

.method public getLastSelectedTab()Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;
    .registers 2

    .prologue
    .line 422
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    return-object v0
.end method

.method public getTabCount()I
    .registers 2

    .prologue
    .line 426
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public onFocusChange(Landroid/view/View;Z)V
    .registers 3
    .param p1, "arg0"    # Landroid/view/View;
    .param p2, "arg1"    # Z

    .prologue
    .line 575
    return-void
.end method

.method public onTabChanged(Ljava/lang/String;)V
    .registers 9
    .param p1, "tabId"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v3, 0x0

    .line 438
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabs:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    .line 439
    .local v1, "newTab":Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    if-eq v2, v1, :cond_b6

    .line 440
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v2}, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 441
    .local v0, "ft":Landroid/app/FragmentTransaction;
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    if-eqz v2, :cond_4a

    .line 442
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v2, v2, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    if-eqz v2, :cond_47

    .line 444
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v2, v2, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v0, v2}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 445
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mPrevTab:Landroid/view/View;

    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mPrevText:Ljava/lang/String;

    invoke-direct {p0, v2, v4}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->unselectTabText(Landroid/view/View;Ljava/lang/String;)V

    .line 446
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mPrevTab:Landroid/view/View;

    invoke-static {v2, v4, v5}, Lcom/samsung/musicplus/util/UiUtils;->setTabTextEffect(Landroid/content/Context;Landroid/view/View;Z)V

    .line 447
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mPrevTab:Landroid/view/View;

    invoke-static {v2, v4, v3, v5}, Lcom/samsung/musicplus/util/UiUtils;->setTabTts(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;Z)V

    .line 449
    :cond_47
    invoke-direct {p0, v5}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->changeFocus(Z)V

    .line 451
    :cond_4a
    if-eqz v1, :cond_b1

    .line 452
    iget-object v2, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    if-nez v2, :cond_c9

    .line 453
    iget-object v2, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->tag:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2, v3}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getNewInstance(ILjava/lang/String;)Landroid/app/Fragment;

    move-result-object v2

    iput-object v2, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    .line 459
    iget v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mContainerId:I

    iget-object v4, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    iget-object v5, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2, v4, v5}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 468
    :goto_69
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mListener:Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;

    if-eqz v2, :cond_79

    .line 469
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mListener:Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    if-nez v2, :cond_cf

    move-object v2, v3

    :goto_74
    iget-object v5, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-interface {v4, p1, v2, v5}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$OnMusicTabChangedListener;->onTabChanged(Ljava/lang/String;Landroid/app/Fragment;Landroid/app/Fragment;)V

    .line 473
    :cond_79
    iget-object v2, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v2, v6}, Landroid/app/Fragment;->setHasOptionsMenu(Z)V

    .line 474
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v4

    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getCurrentTab()I

    move-result v5

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v4, v2}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->selectTabText(Landroid/view/View;Ljava/lang/String;)V

    .line 475
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v4

    invoke-static {v2, v4, v6}, Lcom/samsung/musicplus/util/UiUtils;->setTabTextEffect(Landroid/content/Context;Landroid/view/View;Z)V

    .line 477
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v4

    invoke-static {v2, v4, v3, v6}, Lcom/samsung/musicplus/util/UiUtils;->setTabTts(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;Z)V

    .line 480
    :cond_b1
    iput-object v1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    .line 481
    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 484
    .end local v0    # "ft":Landroid/app/FragmentTransaction;
    :cond_b6
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->scrollSelector()V

    .line 485
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$3;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$3;-><init>(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)V

    const-wide/16 v4, 0x12c

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 493
    return-void

    .line 465
    .restart local v0    # "ft":Landroid/app/FragmentTransaction;
    :cond_c9
    iget-object v2, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v0, v2}, Landroid/app/FragmentTransaction;->attach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    goto :goto_69

    .line 469
    :cond_cf
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v2, v2, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    goto :goto_74
.end method

.method public refreshTab([ILjava/lang/String;)V
    .registers 4
    .param p1, "tabs"    # [I
    .param p2, "listType"    # Ljava/lang/String;

    .prologue
    .line 336
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->refreshTab([ILjava/lang/String;[Ljava/lang/String;)V

    .line 337
    return-void
.end method

.method public refreshTab([ILjava/lang/String;[Ljava/lang/String;)V
    .registers 5
    .param p1, "tabs"    # [I
    .param p2, "listType"    # Ljava/lang/String;
    .param p3, "selectedTexts"    # [Ljava/lang/String;

    .prologue
    .line 347
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->removeAllTab()V

    .line 348
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getLastSelectedTabIndex([ILjava/lang/String;)I

    move-result v0

    invoke-virtual {p0, p1, v0, p3}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->setTab([II[Ljava/lang/String;)V

    .line 349
    return-void
.end method

.method public removeAllTab()V
    .registers 2

    .prologue
    .line 355
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->clearAllTabs()V

    .line 356
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabs:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 357
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 358
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 359
    return-void
.end method

.method public removeTab(I)V
    .registers 10
    .param p1, "index"    # I

    .prologue
    .line 304
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    .line 305
    .local v0, "count":I
    add-int/lit8 v7, v0, -0x1

    new-array v6, v7, [I

    .line 306
    .local v6, "tabs":[I
    add-int/lit8 v7, v0, -0x1

    new-array v5, v7, [Ljava/lang/String;

    .line 307
    .local v5, "selectedTexts":[Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getNewTabIndex(I)I

    move-result v2

    .line 308
    .local v2, "newTabIndex":I
    const/4 v3, 0x0

    .line 310
    .local v3, "position":I
    const/4 v1, 0x0

    .local v1, "i":I
    move v4, v3

    .end local v3    # "position":I
    .local v4, "position":I
    :goto_15
    if-ge v1, v0, :cond_41

    .line 311
    if-ne v1, p1, :cond_1e

    move v3, v4

    .line 310
    .end local v4    # "position":I
    .restart local v3    # "position":I
    :goto_1a
    add-int/lit8 v1, v1, 0x1

    move v4, v3

    .end local v3    # "position":I
    .restart local v4    # "position":I
    goto :goto_15

    .line 315
    :cond_1e
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_30

    .line 316
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    aput-object v7, v5, v4

    .line 319
    :cond_30
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "position":I
    .restart local v3    # "position":I
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v6, v4

    goto :goto_1a

    .line 321
    .end local v3    # "position":I
    .restart local v4    # "position":I
    :cond_41
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v7}, Landroid/widget/TabHost;->clearAllTabs()V

    .line 322
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabs:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->clear()V

    .line 323
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->clear()V

    .line 324
    iget-object v7, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->clear()V

    .line 326
    invoke-virtual {p0, v6, v2, v5}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->setTab([II[Ljava/lang/String;)V

    .line 327
    return-void
.end method

.method public setCurrentTab(I)V
    .registers 6
    .param p1, "index"    # I

    .prologue
    .line 404
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, p1}, Landroid/widget/TabHost;->setCurrentTab(I)V

    .line 407
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    new-instance v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$2;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$2;-><init>(Lcom/samsung/musicplus/widget/tab/MusicTabManager;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TabHost;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 415
    return-void
.end method

.method public setCurrentTabText(ILjava/lang/String;)V
    .registers 7
    .param p1, "listType"    # I
    .param p2, "selectedText"    # Ljava/lang/String;

    .prologue
    .line 527
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabLists:Ljava/util/List;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->getCurrentTab()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 529
    .local v0, "tabListType":I
    if-eqz p2, :cond_26

    if-ne v0, p1, :cond_26

    .line 530
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0a0105

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 532
    .local v1, "view":Landroid/widget/TextView;
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    .end local v1    # "view":Landroid/widget/TextView;
    :cond_26
    return-void
.end method

.method public setSelectedText(ILjava/lang/String;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "selectedText"    # Ljava/lang/String;

    .prologue
    .line 518
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->mTabSelectedTexts:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 519
    return-void
.end method

.method public setTab([II)V
    .registers 4
    .param p1, "tabs"    # [I
    .param p2, "index"    # I

    .prologue
    const/4 v0, 0x0

    .line 151
    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->setTab([IILandroid/os/Bundle;[Ljava/lang/String;)V

    .line 152
    return-void
.end method

.method public setTab([IILandroid/os/Bundle;[Ljava/lang/String;)V
    .registers 7
    .param p1, "tabs"    # [I
    .param p2, "index"    # I
    .param p3, "args"    # Landroid/os/Bundle;
    .param p4, "selectedTexts"    # [Ljava/lang/String;

    .prologue
    .line 159
    if-nez p4, :cond_7

    .line 160
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->addTabs([IILandroid/os/Bundle;[Ljava/lang/String;)V

    .line 168
    :goto_6
    return-void

    .line 162
    :cond_7
    array-length v0, p1

    array-length v1, p4

    if-eq v0, v1, :cond_13

    .line 163
    const-string v0, "MusicTabManager"

    const-string v1, "setTab() : Do not match the length of tabs and selectedTexts!!!"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 166
    :cond_13
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->addTabs([IILandroid/os/Bundle;[Ljava/lang/String;)V

    goto :goto_6
.end method

.method public setTab([II[Ljava/lang/String;)V
    .registers 5
    .param p1, "tabs"    # [I
    .param p2, "index"    # I
    .param p3, "selectedTexts"    # [Ljava/lang/String;

    .prologue
    .line 155
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/samsung/musicplus/widget/tab/MusicTabManager;->setTab([IILandroid/os/Bundle;[Ljava/lang/String;)V

    .line 156
    return-void
.end method
