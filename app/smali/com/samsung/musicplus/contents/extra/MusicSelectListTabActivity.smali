.class public Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;
.super Lcom/samsung/musicplus/MusicBaseActivity;
.source "MusicSelectListTabActivity.java"

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;
.implements Landroid/view/View$OnFocusChangeListener;


# static fields
.field private static final SAVED_TAB_INDEX:Ljava/lang/String; = "index"

.field private static final TABS:[I


# instance fields
.field private mHeaderMode:I

.field private mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

.field private mListMode:I

.field private mPlaylistId:J

.field private mPrevTab:Landroid/view/View;

.field private mTabHost:Landroid/widget/TabHost;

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
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 63
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->TABS:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x20001
        0x10002
        0x10003
        0x10007
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 46
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;-><init>()V

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabs:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    .prologue
    .line 46
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->scrollSelector()V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)Landroid/widget/TabHost;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    .prologue
    .line 46
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;
    .param p1, "x1"    # Z

    .prologue
    .line 46
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->changeFocus(Z)V

    return-void
.end method

.method private addTab(Landroid/widget/TabHost;III)V
    .registers 16
    .param p1, "tabHost"    # Landroid/widget/TabHost;
    .param p2, "list"    # I
    .param p3, "position"    # I
    .param p4, "total"    # I

    .prologue
    const/4 v10, 0x0

    .line 183
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    const v8, 0x7f040055

    invoke-virtual {v7, v8, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 184
    .local v3, "tab":Landroid/view/View;
    const v7, 0x7f0a0105

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 185
    .local v2, "label":Landroid/widget/TextView;
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;

    move-result-object v7

    new-instance v8, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo$DummyTabFactory;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo$DummyTabFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v8}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    move-result-object v5

    .line 187
    .local v5, "tabSpec":Landroid/widget/TabHost$TabSpec;
    invoke-static {p2}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTabName(I)I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    .line 189
    .local v4, "tabName":Ljava/lang/CharSequence;
    invoke-direct {p0, v2, v4, p3, p4}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->setTabView(Landroid/widget/TextView;Ljava/lang/CharSequence;II)V

    .line 191
    invoke-virtual {v5}, Landroid/widget/TabHost$TabSpec;->getTag()Ljava/lang/String;

    move-result-object v6

    .line 192
    .local v6, "tag":Ljava/lang/String;
    new-instance v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    const-class v7, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-direct {v1, v6, v7, v10}, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 197
    .local v1, "info":Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v7

    iput-object v7, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    .line 198
    iget-object v7, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    if-eqz v7, :cond_6a

    iget-object v7, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v7}, Landroid/app/Fragment;->isDetached()Z

    move-result v7

    if-eqz v7, :cond_6a

    .line 199
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    .line 200
    .local v0, "ft":Landroid/app/FragmentTransaction;
    iget-object v7, v1, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v0, v7}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 201
    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    .line 203
    .end local v0    # "ft":Landroid/app/FragmentTransaction;
    :cond_6a
    iget-object v7, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabs:Ljava/util/HashMap;

    invoke-virtual {v7, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    invoke-virtual {p1, v5}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 205
    return-void
.end method

.method private addTabs([II)V
    .registers 9
    .param p1, "tabs"    # [I
    .param p2, "index"    # I

    .prologue
    const v3, 0x7fffffff

    .line 90
    if-ne p2, v3, :cond_6

    .line 91
    const/4 p2, 0x0

    .line 93
    :cond_6
    array-length v2, p1

    .line 99
    .local v2, "length":I
    invoke-direct {p0, v3}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->resetCurrnetTab(I)Z

    move-result v0

    .line 100
    .local v0, "doTrick":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    if-ge v1, v2, :cond_32

    .line 101
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    aget v4, p1, v1

    add-int/lit8 v5, v1, 0x1

    invoke-direct {p0, v3, v4, v5, v2}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->addTab(Landroid/widget/TabHost;III)V

    .line 102
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v3}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, p0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 103
    if-eqz v0, :cond_2f

    if-ne p2, v1, :cond_2f

    .line 106
    const/4 v3, -0x1

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->resetCurrnetTab(I)Z

    .line 107
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->setCurrentTab(I)V

    .line 100
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 110
    :cond_32
    if-nez v0, :cond_37

    .line 112
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->setCurrentTab(I)V

    .line 114
    :cond_37
    iget-object v3, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    new-instance v4, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$1;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$1;-><init>(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 121
    return-void
.end method

.method private changeFocus(Z)V
    .registers 4
    .param p1, "focusable"    # Z

    .prologue
    .line 323
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->TABS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_16

    .line 324
    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setFocusable(Z)V

    .line 323
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 326
    :cond_16
    return-void
.end method

.method private resetCurrnetTab(I)Z
    .registers 8
    .param p1, "value"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 133
    :try_start_2
    iget-object v4, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "mCurrentTab"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 134
    .local v1, "f":Ljava/lang/reflect/Field;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 135
    iget-object v4, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1, v4, p1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_17} :catch_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_17} :catch_1b
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_17} :catch_1e

    .line 146
    .end local v1    # "f":Ljava/lang/reflect/Field;
    :goto_17
    return v2

    .line 136
    :catch_18
    move-exception v0

    .local v0, "e":Ljava/lang/NoSuchFieldException;
    move v2, v3

    .line 138
    goto :goto_17

    .line 139
    .end local v0    # "e":Ljava/lang/NoSuchFieldException;
    :catch_1b
    move-exception v0

    .local v0, "e":Ljava/lang/IllegalArgumentException;
    move v2, v3

    .line 141
    goto :goto_17

    .line 142
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1e
    move-exception v0

    .local v0, "e":Ljava/lang/IllegalAccessException;
    move v2, v3

    .line 144
    goto :goto_17
.end method

.method private scrollSelector()V
    .registers 10

    .prologue
    .line 303
    const v7, 0x7f0a00ba

    invoke-virtual {p0, v7}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/HorizontalScrollView;

    .line 304
    .local v2, "scrollView":Landroid/widget/HorizontalScrollView;
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 305
    .local v5, "w":I
    invoke-virtual {v2}, Landroid/view/View;->getScrollX()I

    move-result v3

    .line 306
    .local v3, "scrollX":I
    iget-object v7, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v7}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v4

    .line 307
    .local v4, "v":Landroid/view/View;
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    sub-int/2addr v7, v3

    if-ltz v7, :cond_25

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v7

    sub-int/2addr v7, v3

    if-le v7, v5, :cond_3c

    .line 309
    :cond_25
    div-int/lit8 v1, v5, 0x2

    .line 310
    .local v1, "containerCenter":I
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    add-int v0, v7, v8

    .line 311
    .local v0, "buttonCenter":I
    sub-int v6, v0, v1

    .line 312
    .local v6, "x":I
    invoke-virtual {v2}, Landroid/view/View;->getScrollY()I

    move-result v7

    invoke-virtual {v2, v6, v7}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    .line 314
    .end local v0    # "buttonCenter":I
    .end local v1    # "containerCenter":I
    .end local v6    # "x":I
    :cond_3c
    return-void
.end method

.method private setCurrentTab(I)V
    .registers 6
    .param p1, "index"    # I

    .prologue
    .line 150
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, p1}, Landroid/widget/TabHost;->setCurrentTab(I)V

    .line 153
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    new-instance v1, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$2;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$2;-><init>(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 161
    return-void
.end method

.method private setTabView(Landroid/widget/TextView;Ljava/lang/CharSequence;II)V
    .registers 10
    .param p1, "label"    # Landroid/widget/TextView;
    .param p2, "tabName"    # Ljava/lang/CharSequence;
    .param p3, "position"    # I
    .param p4, "total"    # I

    .prologue
    const/4 v4, 0x0

    .line 216
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    const v0, 0x7f0e009a

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    const/4 v2, 0x1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 218
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2, v4}, Lcom/samsung/musicplus/util/UiUtils;->setTabTts(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;Z)V

    .line 219
    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 165
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 167
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$3;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$3;-><init>(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 174
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x0

    .line 69
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 70
    const v2, 0x7f04004c

    invoke-virtual {p0, v2}, Landroid/app/Activity;->setContentView(I)V

    .line 71
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 73
    .local v0, "data":Landroid/os/Bundle;
    const-string v2, "playlist_id"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mPlaylistId:J

    .line 74
    const-string v2, "list_mode"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mListMode:I

    .line 75
    const-string v2, "header_mode"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mHeaderMode:I

    .line 77
    const v2, 0x1020012

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TabHost;

    iput-object v2, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    .line 78
    iget-object v2, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2}, Landroid/widget/TabHost;->setup()V

    .line 79
    iget-object v2, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v2, p0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 81
    if-eqz p1, :cond_4d

    .line 82
    const-string v2, "index"

    invoke-virtual {p1, v2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 83
    .local v1, "index":I
    sget-object v2, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->TABS:[I

    invoke-direct {p0, v2, v1}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->addTabs([II)V

    .line 87
    .end local v1    # "index":I
    :goto_4c
    return-void

    .line 85
    :cond_4d
    sget-object v2, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->TABS:[I

    invoke-direct {p0, v2, v4}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->addTabs([II)V

    goto :goto_4c
.end method

.method public onFocusChange(Landroid/view/View;Z)V
    .registers 3
    .param p1, "arg0"    # Landroid/view/View;
    .param p2, "arg1"    # Z

    .prologue
    .line 320
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 178
    const-string v0, "index"

    iget-object v1, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 179
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 180
    return-void
.end method

.method public onTabChanged(Ljava/lang/String;)V
    .registers 13
    .param p1, "tabId"    # Ljava/lang/String;

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x1

    const/4 v7, 0x0

    .line 227
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 297
    :goto_9
    return-void

    .line 231
    :cond_a
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabs:Ljava/util/HashMap;

    invoke-virtual {v5, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    .line 232
    .local v3, "newTab":Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    if-eq v5, v3, :cond_b3

    .line 233
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    .line 234
    .local v1, "ft":Landroid/app/FragmentTransaction;
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    if-eqz v5, :cond_66

    .line 235
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v5, v5, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->tag:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 236
    .local v2, "list":I
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v5, v5, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    if-eqz v5, :cond_4d

    .line 237
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v5, v5, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v1, v5}, Landroid/app/FragmentTransaction;->detach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    .line 238
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mPrevTab:Landroid/view/View;

    invoke-static {v5, v6, v7}, Lcom/samsung/musicplus/util/UiUtils;->setTabTextEffect(Landroid/content/Context;Landroid/view/View;Z)V

    .line 239
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mPrevTab:Landroid/view/View;

    invoke-static {v5, v6, v10, v7}, Lcom/samsung/musicplus/util/UiUtils;->setTabTts(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;Z)V

    .line 242
    :cond_4d
    const v5, 0x20001

    if-ne v2, v5, :cond_c7

    .line 243
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v5, v5, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    instance-of v5, v5, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    if-eqz v5, :cond_63

    .line 245
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    iget-object v5, v5, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    check-cast v5, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    invoke-virtual {v5}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->resetSelectedId()V

    .line 267
    :cond_63
    :goto_63
    invoke-direct {p0, v7}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->changeFocus(Z)V

    .line 270
    .end local v2    # "list":I
    :cond_66
    if-eqz v3, :cond_ae

    .line 271
    iget-object v5, v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->tag:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 272
    .restart local v2    # "list":I
    iget-object v5, v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    if-nez v5, :cond_e7

    .line 273
    iget v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mListMode:I

    iget v6, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mHeaderMode:I

    iget-wide v7, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mPlaylistId:J

    invoke-static {v2, v5, v6, v7, v8}, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;->getNewInstance(IIIJ)Landroid/app/Fragment;

    move-result-object v5

    iput-object v5, v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    .line 275
    const v5, 0x1020011

    iget-object v6, v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    iget-object v7, v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->tag:Ljava/lang/String;

    invoke-virtual {v1, v5, v6, v7}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    .line 279
    :goto_8c
    iget-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v5}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mPrevTab:Landroid/view/View;

    .line 280
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v6}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v6

    invoke-static {v5, v6, v9}, Lcom/samsung/musicplus/util/UiUtils;->setTabTextEffect(Landroid/content/Context;Landroid/view/View;Z)V

    .line 282
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v6}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v6

    invoke-static {v5, v6, v10, v9}, Lcom/samsung/musicplus/util/UiUtils;->setTabTts(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;Z)V

    .line 285
    .end local v2    # "list":I
    :cond_ae
    iput-object v3, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->mLastTab:Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;

    .line 286
    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commit()I

    .line 288
    .end local v1    # "ft":Landroid/app/FragmentTransaction;
    :cond_b3
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->scrollSelector()V

    .line 289
    new-instance v5, Landroid/os/Handler;

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    new-instance v6, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$4;

    invoke-direct {v6, p0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$4;-><init>(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)V

    const-wide/16 v7, 0x12c

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_9

    .line 248
    .restart local v1    # "ft":Landroid/app/FragmentTransaction;
    .restart local v2    # "list":I
    :cond_c7
    invoke-static {v2}, Lcom/samsung/musicplus/util/ListUtils;->getSubTrackList(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 249
    .local v4, "subList":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 250
    .local v0, "fg":Landroid/app/Fragment;
    instance-of v5, v0, Lcom/samsung/musicplus/contents/extra/SelectionListFragment;

    if-eqz v5, :cond_63

    .line 253
    :try_start_db
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v5, v4, v6}, Landroid/app/FragmentManager;->popBackStackImmediate(Ljava/lang/String;I)Z
    :try_end_e3
    .catch Ljava/lang/IllegalStateException; {:try_start_db .. :try_end_e3} :catch_e4

    goto :goto_63

    .line 255
    :catch_e4
    move-exception v5

    goto/16 :goto_63

    .line 277
    .end local v0    # "fg":Landroid/app/Fragment;
    .end local v4    # "subList":Ljava/lang/String;
    :cond_e7
    iget-object v5, v3, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;->fragment:Landroid/app/Fragment;

    invoke-virtual {v1, v5}, Landroid/app/FragmentTransaction;->attach(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    goto :goto_8c
.end method
