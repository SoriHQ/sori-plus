.class public abstract Lcom/samsung/musicplus/widget/tab/AbsTabController;
.super Ljava/lang/Object;
.source "AbsTabController.java"

# interfaces
.implements Lcom/samsung/musicplus/widget/tab/ITabController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;
    }
.end annotation


# static fields
.field public static final DEBUG:Z = true

.field private static final OFF_SCREEN_PAGE_LIMIT:I = 0x4

.field public static final TAG:Ljava/lang/String; = "MusicTab"


# instance fields
.field protected mCurrentContent:Ljava/lang/Object;

.field protected mCurrentTabId:Ljava/lang/Integer;

.field private final mFragmentManager:Landroid/app/FragmentManager;

.field private mFragments:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Landroid/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private final mPageSelectedRunnable:Ljava/lang/Runnable;

.field protected mPager:Landroid/support/v4/view/ViewPager;

.field private mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

.field private mPosition:I

.field private mTabIds:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;


# direct methods
.method public constructor <init>(Landroid/app/FragmentManager;)V
    .registers 3
    .param p1, "fm"    # Landroid/app/FragmentManager;

    .prologue
    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    .line 45
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragments:Landroid/util/SparseArray;

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mHandler:Landroid/os/Handler;

    .line 51
    new-instance v0, Lcom/samsung/musicplus/widget/tab/AbsTabController$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController$1;-><init>(Lcom/samsung/musicplus/widget/tab/AbsTabController;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPageSelectedRunnable:Ljava/lang/Runnable;

    .line 59
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragmentManager:Landroid/app/FragmentManager;

    .line 60
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/tab/AbsTabController;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/AbsTabController;

    .prologue
    .line 21
    iget v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPosition:I

    return v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/widget/tab/AbsTabController;)Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/AbsTabController;

    .prologue
    .line 21
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/widget/tab/AbsTabController;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/AbsTabController;

    .prologue
    .line 21
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/widget/tab/AbsTabController;)Landroid/util/SparseArray;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/AbsTabController;

    .prologue
    .line 21
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragments:Landroid/util/SparseArray;

    return-object v0
.end method

.method private final notifyDataSetChanged()V
    .registers 2

    .prologue
    .line 303
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    if-eqz v0, :cond_9

    .line 304
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    invoke-virtual {v0}, Landroid/support/v4/view/PagerAdapter;->notifyDataSetChanged()V

    .line 306
    :cond_9
    return-void
.end method


# virtual methods
.method public final addTab(Ljava/lang/Integer;)V
    .registers 4
    .param p1, "tabId"    # Ljava/lang/Integer;

    .prologue
    .line 100
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->notifyDataSetChanged()V

    .line 102
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->addTabInternal(I)V

    .line 103
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->findPosition(Ljava/lang/Integer;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->setTabsTts(I)V

    .line 104
    return-void
.end method

.method protected abstract addTabInternal(I)V
.end method

.method public enablePagerMode(Landroid/support/v4/view/ViewPager;)V
    .registers 4
    .param p1, "pager"    # Landroid/support/v4/view/ViewPager;

    .prologue
    .line 279
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    .line 280
    new-instance v0, Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragmentManager:Landroid/app/FragmentManager;

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;-><init>(Lcom/samsung/musicplus/widget/tab/AbsTabController;Landroid/app/FragmentManager;)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    .line 281
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 282
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 283
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 284
    return-void
.end method

.method protected final findPosition(Ljava/lang/Integer;)I
    .registers 3
    .param p1, "tabId"    # Ljava/lang/Integer;

    .prologue
    .line 232
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final getCurrentContent()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 204
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentContent:Ljava/lang/Object;

    return-object v0
.end method

.method public final getCurrentTabId()Ljava/lang/Integer;
    .registers 2

    .prologue
    .line 196
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mCurrentTabId:Ljava/lang/Integer;

    return-object v0
.end method

.method protected final getFragmentManager()Landroid/app/FragmentManager;
    .registers 2

    .prologue
    .line 316
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragmentManager:Landroid/app/FragmentManager;

    return-object v0
.end method

.method protected abstract getSelectedTabPosition()I
.end method

.method public final getTabCount()I
    .registers 2

    .prologue
    .line 212
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method protected final getTabId(I)Ljava/lang/Integer;
    .registers 3
    .param p1, "position"    # I

    .prologue
    .line 222
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method protected abstract initTab()V
.end method

.method public final initializeTabs(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 70
    .local p1, "tabIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->removeAllTabs()V

    .line 73
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->initTab()V

    .line 76
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    .line 77
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->notifyDataSetChanged()V

    .line 80
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 81
    .local v1, "tabId":I
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->addTabInternal(I)V

    goto :goto_11

    .line 83
    .end local v1    # "tabId":I
    :cond_25
    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->setTabsTts(I)V

    .line 84
    return-void
.end method

.method public onServiceConnected()V
    .registers 3

    .prologue
    .line 265
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getCurrentContent()Ljava/lang/Object;

    move-result-object v0

    .line 266
    .local v0, "o":Ljava/lang/Object;
    instance-of v1, v0, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    if-eqz v1, :cond_d

    .line 267
    check-cast v0, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    .end local v0    # "o":Ljava/lang/Object;
    invoke-interface {v0}, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;->onServiceConnected()V

    .line 269
    :cond_d
    return-void
.end method

.method public receivePlayerState(Ljava/lang/String;)V
    .registers 6
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 243
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    if-eqz v3, :cond_1f

    .line 244
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragments:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 245
    .local v2, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_b
    if-ge v0, v2, :cond_2c

    .line 246
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragments:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    .line 247
    .local v1, "o":Ljava/lang/Object;
    instance-of v3, v1, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    if-eqz v3, :cond_1c

    .line 248
    check-cast v1, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    .end local v1    # "o":Ljava/lang/Object;
    invoke-interface {v1, p1}, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;->receivePlayerState(Ljava/lang/String;)V

    .line 245
    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 252
    .end local v0    # "i":I
    .end local v2    # "size":I
    :cond_1f
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getCurrentContent()Ljava/lang/Object;

    move-result-object v1

    .line 253
    .restart local v1    # "o":Ljava/lang/Object;
    instance-of v3, v1, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    if-eqz v3, :cond_2c

    .line 254
    check-cast v1, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    .end local v1    # "o":Ljava/lang/Object;
    invoke-interface {v1, p1}, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;->receivePlayerState(Ljava/lang/String;)V

    .line 257
    :cond_2c
    return-void
.end method

.method protected removeAllTabs()V
    .registers 2

    .prologue
    .line 135
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 136
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->notifyDataSetChanged()V

    .line 137
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragments:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 138
    return-void
.end method

.method public removeTab(I)V
    .registers 4
    .param p1, "position"    # I

    .prologue
    .line 122
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTabIds:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 123
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->notifyDataSetChanged()V

    .line 124
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragments:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 125
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->getSelectedTabPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->setTabsTts(I)V

    .line 126
    return-void
.end method

.method public setEnableTab(Z)V
    .registers 3
    .param p1, "enable"    # Z

    .prologue
    .line 310
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;

    if-eqz v0, :cond_d

    .line 311
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    check-cast v0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/tab/MusicViewPager;->setSwipeable(Z)V

    .line 313
    :cond_d
    return-void
.end method

.method public final setTabSelcted(Ljava/lang/Integer;)V
    .registers 5
    .param p1, "tabId"    # Ljava/lang/Integer;

    .prologue
    .line 147
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->findPosition(Ljava/lang/Integer;)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPosition:I

    .line 148
    iget v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPosition:I

    if-gez v1, :cond_26

    .line 150
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragmentManager:Landroid/app/FragmentManager;

    invoke-virtual {p1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 151
    .local v0, "fg":Landroid/app/Fragment;
    if-eqz v0, :cond_23

    .line 152
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mFragmentManager:Landroid/app/FragmentManager;

    invoke-virtual {v1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 154
    :cond_23
    const/4 v1, 0x0

    iput v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPosition:I

    .line 157
    .end local v0    # "fg":Landroid/app/Fragment;
    :cond_26
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPagerAdapter:Lcom/samsung/musicplus/widget/tab/AbsTabController$MusicPagerAdapter;

    if-eqz v1, :cond_37

    .line 163
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPageSelectedRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 167
    :goto_31
    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mTalkBack:Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->speechCurrentTab()V

    .line 168
    return-void

    .line 165
    :cond_37
    iget v1, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPosition:I

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/tab/AbsTabController;->setTabSelected(I)V

    goto :goto_31
.end method

.method protected abstract setTabSelected(I)V
.end method

.method public setVisibleTab(Z)V
    .registers 3
    .param p1, "visible"    # Z

    .prologue
    .line 293
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;

    if-eqz v0, :cond_d

    .line 294
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/AbsTabController;->mPager:Landroid/support/v4/view/ViewPager;

    check-cast v0, Lcom/samsung/musicplus/widget/tab/MusicViewPager;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/tab/MusicViewPager;->setSwipeable(Z)V

    .line 296
    :cond_d
    return-void
.end method
