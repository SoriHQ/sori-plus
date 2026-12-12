.class public Lcom/samsung/musicplus/widget/tab/TabHostTab;
.super Lcom/samsung/musicplus/widget/tab/AbsTabController;
.source "TabHostTab.java"

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/tab/TabHostTab$DummyTabFactory;
    }
.end annotation


# static fields
.field private static final SUB_ACTIONBAR_DIM_ALPHA:F = 0.35f

.field private static final TAB_CONTENT_ID:I = 0x1020011


# instance fields
.field private mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

.field private mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;

.field private mFragment:Landroid/app/Fragment;

.field private mRootView:Landroid/view/View;

.field private mTabHost:Landroid/widget/TabHost;


# direct methods
.method public constructor <init>(Landroid/app/Fragment;)V
    .registers 5
    .param p1, "fragment"    # Landroid/app/Fragment;

    .prologue
    const/4 v1, 0x0

    .line 77
    invoke-virtual {p1}, Landroid/app/Fragment;->getChildFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;-><init>(Landroid/app/FragmentManager;)V

    .line 72
    iput-object v1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

    .line 74
    iput-object v1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;

    .line 78
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mFragment:Landroid/app/Fragment;

    .line 79
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mRootView:Landroid/view/View;

    .line 80
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mRootView:Landroid/view/View;

    const v1, 0x1020012

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    .line 81
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->setup()V

    .line 82
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, p0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 83
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 85
    new-instance v0, Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v1}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/tab/TabHostTabTalkBack;-><init>(Landroid/content/Context;Landroid/widget/TabHost;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    .line 86
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0200b8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

    .line 87
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0200b9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;

    .line 88
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/tab/TabHostTab;->setEnableTab(Z)V

    .line 89
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/tab/TabHostTab;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/TabHostTab;

    .prologue
    .line 39
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/TabHostTab;->scrollSelector()V

    return-void
.end method

.method private resetCurrnetTab(I)Z
    .registers 8
    .param p1, "value"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 276
    :try_start_2
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "mCurrentTab"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 277
    .local v0, "currentTabField":Ljava/lang/reflect/Field;
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 278
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, v4, p1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_17} :catch_22
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_17} :catch_2c

    .line 289
    .end local v0    # "currentTabField":Ljava/lang/reflect/Field;
    :goto_17
    return v2

    .line 279
    :catch_18
    move-exception v1

    .line 280
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    const-string v2, "MusicTab"

    const-string v4, "resetCurrnetTab() - NoSuchFieldException"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v3

    .line 281
    goto :goto_17

    .line 282
    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    :catch_22
    move-exception v1

    .line 283
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string v2, "MusicTab"

    const-string v4, "resetCurrnetTab() - IllegalArgumentException"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v3

    .line 284
    goto :goto_17

    .line 285
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_2c
    move-exception v1

    .line 286
    .local v1, "e":Ljava/lang/IllegalAccessException;
    const-string v2, "MusicTab"

    const-string v4, "resetCurrnetTab() - IllegalAccessException"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v3

    .line 287
    goto :goto_17
.end method

.method private scrollSelector()V
    .registers 7

    .prologue
    .line 254
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mRootView:Landroid/view/View;

    const v5, 0x7f0a00ba

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    .line 256
    .local v0, "scrollView":Landroid/widget/HorizontalScrollView;
    if-eqz v0, :cond_11

    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    if-nez v4, :cond_12

    .line 265
    :cond_11
    :goto_11
    return-void

    .line 259
    :cond_12
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 260
    .local v2, "w":I
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v1

    .line 261
    .local v1, "v":Landroid/view/View;
    if-eqz v1, :cond_11

    .line 262
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v5

    sub-int v5, v2, v5

    div-int/lit8 v5, v5, 0x2

    sub-int v3, v4, v5

    .line 263
    .local v3, "x":I
    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    goto :goto_11
.end method


# virtual methods
.method protected addTabInternal(I)V
    .registers 7
    .param p1, "tabId"    # I

    .prologue
    .line 100
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v2}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f040055

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 102
    .local v0, "tab":Landroid/view/View;
    const v2, 0x7f0a0105

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabName(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 103
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/TabHost$TabSpec;->setIndicator(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    .line 104
    .local v1, "tabSpec":Landroid/widget/TabHost$TabSpec;
    new-instance v2, Lcom/samsung/musicplus/widget/tab/TabHostTab$DummyTabFactory;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mFragment:Landroid/app/Fragment;

    invoke-virtual {v3}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/samsung/musicplus/widget/tab/TabHostTab$DummyTabFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    .line 105
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2, v1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 106
    return-void
.end method

.method public getSelectedTabPosition()I
    .registers 2

    .prologue
    .line 151
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    return v0
.end method

.method protected initTab()V
    .registers 2

    .prologue
    .line 95
    const v0, 0x7fffffff

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/tab/TabHostTab;->resetCurrnetTab(I)Z

    .line 96
    return-void
.end method

.method public onTabChanged(Ljava/lang/String;)V
    .registers 9
    .param p1, "tabId"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 201
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->findPosition(Ljava/lang/Integer;)I

    move-result v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getTabCount()I

    move-result v4

    invoke-virtual {v2, v3, v4, v5}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->setTabViewTts(IIZ)V

    .line 203
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    if-eqz v2, :cond_3a

    .line 204
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v3}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v3

    invoke-virtual {v2, v3, v5}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 238
    :goto_20
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    new-instance v3, Lcom/samsung/musicplus/widget/tab/TabHostTab$2;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/widget/tab/TabHostTab$2;-><init>(Lcom/samsung/musicplus/widget/tab/TabHostTab;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 247
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->findPosition(Ljava/lang/Integer;)I

    move-result v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getTabCount()I

    move-result v4

    invoke-virtual {v2, v3, v4, v6}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->setTabViewTts(IIZ)V

    .line 248
    return-void

    .line 206
    :cond_3a
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    .line 207
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    .line 210
    .local v1, "ft":Landroid/app/FragmentTransaction;
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    if-eqz v2, :cond_53

    .line 211
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    check-cast v2, Landroid/app/Fragment;

    invoke-virtual {v1, v2}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 215
    :cond_53
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 216
    .local v0, "fg":Landroid/app/Fragment;
    if-nez v0, :cond_8e

    .line 217
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getNewInstance(ILjava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 218
    invoke-virtual {v0, v6}, Landroid/app/Fragment;->setHasOptionsMenu(Z)V

    .line 219
    const v2, 0x1020011

    invoke-virtual {v1, v2, v0, p1}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 227
    :goto_71
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    instance-of v2, v2, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    if-eqz v2, :cond_7e

    .line 228
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    check-cast v2, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    invoke-interface {v2}, Lcom/samsung/musicplus/widget/tab/OnTabListener;->onTabUnselected()V

    .line 230
    :cond_7e
    instance-of v2, v0, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    if-eqz v2, :cond_88

    move-object v2, v0

    .line 231
    check-cast v2, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    invoke-interface {v2}, Lcom/samsung/musicplus/widget/tab/OnTabListener;->onTabSelected()V

    .line 234
    :cond_88
    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    .line 235
    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    goto :goto_20

    .line 224
    :cond_8e
    invoke-virtual {v1, v0}, Landroid/app/FragmentTransaction;->attach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    goto :goto_71
.end method

.method public removeAllTabs()V
    .registers 2

    .prologue
    .line 116
    invoke-super {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->removeAllTabs()V

    .line 117
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->clearAllTabs()V

    .line 118
    return-void
.end method

.method public removeTab(I)V
    .registers 4
    .param p1, "position"    # I

    .prologue
    .line 110
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->removeTab(I)V

    .line 111
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/widget/TabWidget;->getChildTabViewAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 112
    return-void
.end method

.method public setEnableTab(Z)V
    .registers 7
    .param p1, "enable"    # Z

    .prologue
    .line 166
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->setEnableTab(Z)V

    .line 168
    :try_start_3
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mRootView:Landroid/view/View;

    const v4, 0x7f0a00ba

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/HorizontalScrollView;

    .line 170
    .local v1, "scrollView":Landroid/widget/HorizontalScrollView;
    if-eqz v1, :cond_18

    .line 171
    new-instance v3, Lcom/samsung/musicplus/widget/tab/TabHostTab$1;

    invoke-direct {v3, p0, p1}, Lcom/samsung/musicplus/widget/tab/TabHostTab$1;-><init>(Lcom/samsung/musicplus/widget/tab/TabHostTab;Z)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 183
    :cond_18
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mRootView:Landroid/view/View;

    const v4, 0x1020013

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TabWidget;

    .line 184
    .local v2, "tabWidget":Landroid/widget/TabWidget;
    if-eqz v2, :cond_36

    .line 185
    invoke-virtual {v2, p1}, Landroid/widget/TabWidget;->setEnabled(Z)V

    .line 186
    if-eqz p1, :cond_37

    const/high16 v3, 0x3f800000    # 1.0f

    :goto_2c
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 187
    if-eqz p1, :cond_3b

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

    :goto_33
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 192
    .end local v1    # "scrollView":Landroid/widget/HorizontalScrollView;
    .end local v2    # "tabWidget":Landroid/widget/TabWidget;
    :cond_36
    :goto_36
    return-void

    .line 186
    .restart local v1    # "scrollView":Landroid/widget/HorizontalScrollView;
    .restart local v2    # "tabWidget":Landroid/widget/TabWidget;
    :cond_37
    const v3, 0x3eb33333    # 0.35f

    goto :goto_2c

    .line 187
    :cond_3b
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;
    :try_end_3d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3d} :catch_3e

    goto :goto_33

    .line 189
    .end local v1    # "scrollView":Landroid/widget/HorizontalScrollView;
    .end local v2    # "tabWidget":Landroid/widget/TabWidget;
    :catch_3e
    move-exception v0

    .line 190
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v3, "MusicTab"

    const-string v4, "setEnableTab() - IllegalArgumentException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_36
.end method

.method protected setTabSelected(I)V
    .registers 7
    .param p1, "position"    # I

    .prologue
    const v4, 0x7fffffff

    const/4 v3, -0x1

    .line 122
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    if-eqz v2, :cond_2b

    .line 128
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    .line 129
    .local v1, "widget":Landroid/widget/TabWidget;
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result v0

    .line 130
    .local v0, "oldFocusability":I
    const/high16 v2, 0x60000

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 134
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v2

    if-ne v2, v4, :cond_22

    .line 135
    invoke-direct {p0, v3}, Lcom/samsung/musicplus/widget/tab/TabHostTab;->resetCurrnetTab(I)Z

    .line 137
    :cond_22
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2, p1}, Landroid/widget/TabHost;->setCurrentTab(I)V

    .line 138
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    .line 147
    .end local v0    # "oldFocusability":I
    .end local v1    # "widget":Landroid/widget/TabWidget;
    :goto_2a
    return-void

    .line 142
    :cond_2b
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v2

    if-ne v2, v4, :cond_36

    .line 143
    invoke-direct {p0, v3}, Lcom/samsung/musicplus/widget/tab/TabHostTab;->resetCurrnetTab(I)Z

    .line 145
    :cond_36
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2, p1}, Landroid/widget/TabHost;->setCurrentTab(I)V

    goto :goto_2a
.end method

.method public setVisibleTab(Z)V
    .registers 5
    .param p1, "visible"    # Z

    .prologue
    .line 156
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->setVisibleTab(Z)V

    .line 157
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/TabHostTab;->mRootView:Landroid/view/View;

    const v2, 0x7f0a00ba

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    .line 159
    .local v0, "scrollView":Landroid/widget/HorizontalScrollView;
    if-eqz v0, :cond_16

    .line 160
    if-eqz p1, :cond_17

    const/4 v1, 0x0

    :goto_13
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 162
    :cond_16
    return-void

    .line 160
    :cond_17
    const/16 v1, 0x8

    goto :goto_13
.end method
