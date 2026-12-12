.class public Lcom/samsung/musicplus/widget/tab/ActionBarTab;
.super Lcom/samsung/musicplus/widget/tab/AbsTabController;
.source "ActionBarTab.java"

# interfaces
.implements Landroid/app/ActionBar$TabListener;


# static fields
.field private static final SUB_ACTIONBAR_DIM_ALPHA:F = 0.35f


# instance fields
.field private mActionBar:Landroid/app/ActionBar;

.field private mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

.field private mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/app/FragmentManager;Landroid/app/ActionBar;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "fm"    # Landroid/app/FragmentManager;
    .param p3, "bar"    # Landroid/app/ActionBar;

    .prologue
    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/widget/tab/AbsTabController;-><init>(Landroid/app/FragmentManager;)V

    .line 31
    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

    .line 33
    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;

    .line 37
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mContext:Landroid/content/Context;

    .line 38
    iput-object p3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    .line 41
    new-instance v0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-direct {v0, v1, v2}, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;-><init>(Landroid/content/Context;Landroid/app/ActionBar;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    .line 42
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0200b8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

    .line 43
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0200b9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;

    .line 44
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->setEnableTab(Z)V

    .line 45
    return-void
.end method

.method private setHasEmbeddedTabs(Z)V
    .registers 9
    .param p1, "hasEmbeddedTabs"    # Z

    .prologue
    .line 184
    :try_start_0
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setHasEmbeddedTabs"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 186
    .local v1, "setHasEmbeddedTabs":Ljava/lang/reflect/Method;
    if-eqz v1, :cond_29

    .line 187
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 188
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_29
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_29} :catch_2a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_29} :catch_33
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_29} :catch_3c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_29} :catch_45

    .line 199
    .end local v1    # "setHasEmbeddedTabs":Ljava/lang/reflect/Method;
    :cond_29
    :goto_29
    return-void

    .line 190
    :catch_2a
    move-exception v0

    .line 191
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    const-string v2, "MusicTab"

    const-string v3, "setHasEmbeddedTabs() - NoSuchMethodException"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 192
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :catch_33
    move-exception v0

    .line 193
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v2, "MusicTab"

    const-string v3, "setHasEmbeddedTabs() - IllegalArgumentException"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 194
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_3c
    move-exception v0

    .line 195
    .local v0, "e":Ljava/lang/IllegalAccessException;
    const-string v2, "MusicTab"

    const-string v3, "setHasEmbeddedTabs() - IllegalAccessException"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 196
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :catch_45
    move-exception v0

    .line 197
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    const-string v2, "MusicTab"

    const-string v3, "setHasEmbeddedTabs() - InvocationTargetException"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29
.end method


# virtual methods
.method protected addTabInternal(I)V
    .registers 4
    .param p1, "tabId"    # I

    .prologue
    .line 55
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v1}, Landroid/app/ActionBar;->newTab()Landroid/app/ActionBar$Tab;

    move-result-object v0

    .line 56
    .local v0, "tab":Landroid/app/ActionBar$Tab;
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabName(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar$Tab;->setText(I)Landroid/app/ActionBar$Tab;

    .line 57
    invoke-virtual {v0, p0}, Landroid/app/ActionBar$Tab;->setTabListener(Landroid/app/ActionBar$TabListener;)Landroid/app/ActionBar$Tab;

    .line 58
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->addTab(Landroid/app/ActionBar$Tab;)V

    .line 59
    return-void
.end method

.method public getSelectedTabPosition()I
    .registers 2

    .prologue
    .line 83
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v0}, Landroid/app/ActionBar;->getSelectedNavigationIndex()I

    move-result v0

    return v0
.end method

.method protected initTab()V
    .registers 2

    .prologue
    .line 49
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->setHasEmbeddedTabs(Z)V

    .line 50
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->setStackedTabMaxWidth()V

    .line 51
    return-void
.end method

.method public onTabReselected(Landroid/app/ActionBar$Tab;Landroid/app/FragmentTransaction;)V
    .registers 3
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;
    .param p2, "ft"    # Landroid/app/FragmentTransaction;

    .prologue
    .line 174
    return-void
.end method

.method public onTabSelected(Landroid/app/ActionBar$Tab;Landroid/app/FragmentTransaction;)V
    .registers 7
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;
    .param p2, "ft"    # Landroid/app/FragmentTransaction;

    .prologue
    .line 134
    invoke-virtual {p1}, Landroid/app/ActionBar$Tab;->getPosition()I

    move-result v1

    .line 135
    .local v1, "position":I
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    if-eqz v2, :cond_18

    .line 136
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 153
    :cond_e
    :goto_e
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    invoke-virtual {v2, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->getSelectedTabTts(Landroid/app/ActionBar$Tab;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/app/ActionBar$Tab;->setContentDescription(Ljava/lang/CharSequence;)Landroid/app/ActionBar$Tab;

    .line 154
    return-void

    .line 138
    :cond_18
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getTabId(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    .line 139
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 140
    .local v0, "fg":Landroid/app/Fragment;
    if-nez v0, :cond_59

    .line 141
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getNewInstance(ILjava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 142
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/Fragment;->setHasOptionsMenu(Z)V

    .line 143
    const v2, 0x7f0a00bb

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2, v0, v3}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 147
    :goto_49
    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    .line 149
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    instance-of v2, v2, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    if-eqz v2, :cond_e

    .line 150
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    check-cast v2, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    invoke-interface {v2}, Lcom/samsung/musicplus/widget/tab/OnTabListener;->onTabSelected()V

    goto :goto_e

    .line 145
    :cond_59
    invoke-virtual {p2, v0}, Landroid/app/FragmentTransaction;->attach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    goto :goto_49
.end method

.method public onTabUnselected(Landroid/app/ActionBar$Tab;Landroid/app/FragmentTransaction;)V
    .registers 4
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;
    .param p2, "ft"    # Landroid/app/FragmentTransaction;

    .prologue
    .line 158
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    if-eqz v0, :cond_e

    .line 168
    :cond_4
    :goto_4
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->getUnselectedTabTts(Landroid/app/ActionBar$Tab;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar$Tab;->setContentDescription(Ljava/lang/CharSequence;)Landroid/app/ActionBar$Tab;

    .line 169
    return-void

    .line 161
    :cond_e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    if-eqz v0, :cond_1b

    .line 162
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    check-cast v0, Lcom/samsung/musicplus/widget/tab/OnTabListener;

    invoke-interface {v0}, Lcom/samsung/musicplus/widget/tab/OnTabListener;->onTabUnselected()V

    .line 164
    :cond_1b
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    if-eqz v0, :cond_4

    .line 165
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    check-cast v0, Landroid/app/Fragment;

    invoke-virtual {p2, v0}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    goto :goto_4
.end method

.method public removeAllTabs()V
    .registers 2

    .prologue
    .line 69
    invoke-super {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->removeAllTabs()V

    .line 70
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v0}, Landroid/app/ActionBar;->removeAllTabs()V

    .line 71
    return-void
.end method

.method public removeTab(I)V
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 63
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->removeTab(I)V

    .line 64
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->removeTabAt(I)V

    .line 65
    return-void
.end method

.method public setEnableTab(Z)V
    .registers 7
    .param p1, "enable"    # Z

    .prologue
    .line 107
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->setEnableTab(Z)V

    .line 109
    :try_start_3
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "mTabScrollView"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 110
    .local v2, "tabScrollViewFiled":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 111
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 112
    .local v1, "tabScrollView":Landroid/view/View;
    if-eqz v1, :cond_30

    .line 116
    invoke-virtual {v1, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 118
    if-eqz p1, :cond_31

    const/high16 v3, 0x3f800000    # 1.0f

    :goto_24
    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 120
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    if-eqz p1, :cond_35

    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBarSubBackground:Landroid/graphics/drawable/Drawable;

    :goto_2d
    invoke-virtual {v4, v3}, Landroid/app/ActionBar;->setStackedBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 130
    .end local v1    # "tabScrollView":Landroid/view/View;
    .end local v2    # "tabScrollViewFiled":Ljava/lang/reflect/Field;
    :cond_30
    :goto_30
    return-void

    .line 118
    .restart local v1    # "tabScrollView":Landroid/view/View;
    .restart local v2    # "tabScrollViewFiled":Ljava/lang/reflect/Field;
    :cond_31
    const v3, 0x3eb33333    # 0.35f

    goto :goto_24

    .line 120
    :cond_35
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBarSubDimBackground:Landroid/graphics/drawable/Drawable;
    :try_end_37
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_37} :catch_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_37} :catch_41
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_37} :catch_4a

    goto :goto_2d

    .line 123
    .end local v1    # "tabScrollView":Landroid/view/View;
    .end local v2    # "tabScrollViewFiled":Ljava/lang/reflect/Field;
    :catch_38
    move-exception v0

    .line 124
    .local v0, "e":Ljava/lang/NoSuchFieldException;
    const-string v3, "MusicTab"

    const-string v4, "setEnableTab() - NoSuchFieldException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    .line 125
    .end local v0    # "e":Ljava/lang/NoSuchFieldException;
    :catch_41
    move-exception v0

    .line 126
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v3, "MusicTab"

    const-string v4, "setEnableTab() - IllegalArgumentException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    .line 127
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_4a
    move-exception v0

    .line 128
    .local v0, "e":Ljava/lang/IllegalAccessException;
    const-string v3, "MusicTab"

    const-string v4, "setEnableTab() - IllegalAccessException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30
.end method

.method public setStackedTabMaxWidth()V
    .registers 7

    .prologue
    .line 208
    :try_start_0
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "mTabScrollView"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 209
    .local v3, "tabScrollViewFiled":Ljava/lang/reflect/Field;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 210
    iget-object v4, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 212
    .local v1, "scrollingTabContainerView":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "mStackedTabMaxWidth"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 214
    .local v2, "stackedTabMaxWidthFiled":Ljava/lang/reflect/Field;
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 215
    const v4, 0x186a0

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_2a} :catch_2b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_2a} :catch_34
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_2a} :catch_3d

    .line 223
    .end local v1    # "scrollingTabContainerView":Ljava/lang/Object;
    .end local v2    # "stackedTabMaxWidthFiled":Ljava/lang/reflect/Field;
    .end local v3    # "tabScrollViewFiled":Ljava/lang/reflect/Field;
    :goto_2a
    return-void

    .line 216
    :catch_2b
    move-exception v0

    .line 217
    .local v0, "e":Ljava/lang/NoSuchFieldException;
    const-string v4, "MusicTab"

    const-string v5, "setStackedTabMaxWidth() - NoSuchFieldException"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    .line 218
    .end local v0    # "e":Ljava/lang/NoSuchFieldException;
    :catch_34
    move-exception v0

    .line 219
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v4, "MusicTab"

    const-string v5, "setStackedTabMaxWidth() - IllegalArgumentException"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    .line 220
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_3d
    move-exception v0

    .line 221
    .local v0, "e":Ljava/lang/IllegalAccessException;
    const-string v4, "MusicTab"

    const-string v5, "setStackedTabMaxWidth() - IllegalAccessException"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a
.end method

.method protected setTabSelected(I)V
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 75
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v0}, Landroid/app/ActionBar;->getNavigationItemCount()I

    move-result v0

    if-ge v0, p1, :cond_9

    .line 79
    :goto_8
    return-void

    .line 78
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v0, p1}, Landroid/app/ActionBar;->setSelectedNavigationItem(I)V

    goto :goto_8
.end method

.method public setVisibleTab(Z)V
    .registers 7
    .param p1, "visible"    # Z

    .prologue
    .line 88
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->setVisibleTab(Z)V

    .line 90
    :try_start_3
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "mTabScrollView"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 91
    .local v2, "tabScrollViewFiled":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 92
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTab;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 93
    .local v1, "tabScrollView":Landroid/view/View;
    if-eqz v1, :cond_23

    .line 94
    if-eqz p1, :cond_24

    const/4 v3, 0x0

    :goto_20
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_23
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_23} :catch_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_23} :catch_30
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_23} :catch_39

    .line 103
    .end local v1    # "tabScrollView":Landroid/view/View;
    .end local v2    # "tabScrollViewFiled":Ljava/lang/reflect/Field;
    :cond_23
    :goto_23
    return-void

    .line 94
    .restart local v1    # "tabScrollView":Landroid/view/View;
    .restart local v2    # "tabScrollViewFiled":Ljava/lang/reflect/Field;
    :cond_24
    const/16 v3, 0x8

    goto :goto_20

    .line 96
    .end local v1    # "tabScrollView":Landroid/view/View;
    .end local v2    # "tabScrollViewFiled":Ljava/lang/reflect/Field;
    :catch_27
    move-exception v0

    .line 97
    .local v0, "e":Ljava/lang/NoSuchFieldException;
    const-string v3, "MusicTab"

    const-string v4, "setVisibleTab() - NoSuchFieldException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 98
    .end local v0    # "e":Ljava/lang/NoSuchFieldException;
    :catch_30
    move-exception v0

    .line 99
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v3, "MusicTab"

    const-string v4, "setVisibleTab() - IllegalArgumentException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 100
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_39
    move-exception v0

    .line 101
    .local v0, "e":Ljava/lang/IllegalAccessException;
    const-string v3, "MusicTab"

    const-string v4, "setVisibleTab() - IllegalAccessException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23
.end method
