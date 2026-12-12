.class public Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;
.super Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;
.source "ActionBarTabTalkBack.java"


# instance fields
.field private final mActionBar:Landroid/app/ActionBar;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/app/ActionBar;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "bar"    # Landroid/app/ActionBar;

    .prologue
    .line 18
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;-><init>(Landroid/content/Context;)V

    .line 19
    iput-object p2, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    .line 20
    new-instance v0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack$1;-><init>(Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;)V

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->setAccessibilityEventRunnable(Ljava/lang/Runnable;)V

    .line 27
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;

    .prologue
    .line 13
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->sendAccessibilityEventActionView()V

    return-void
.end method

.method private sendAccessibilityEventActionView()V
    .registers 6

    .prologue
    .line 70
    :try_start_0
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "mActionView"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 71
    .local v2, "f":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 72
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 73
    .local v0, "actionView":Landroid/view/View;
    if-eqz v0, :cond_1f

    .line 74
    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->sendAccessibilityEvent(I)V
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_1f} :catch_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_1f} :catch_29
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_1f} :catch_32

    .line 83
    .end local v0    # "actionView":Landroid/view/View;
    .end local v2    # "f":Ljava/lang/reflect/Field;
    :cond_1f
    :goto_1f
    return-void

    .line 76
    :catch_20
    move-exception v1

    .line 77
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    const-string v3, "MusicTabTalkBack"

    const-string v4, "getActionActionView() - NoSuchFieldException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f

    .line 78
    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    :catch_29
    move-exception v1

    .line 79
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string v3, "MusicTabTalkBack"

    const-string v4, "getActionActionView() - IllegalArgumentException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f

    .line 80
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_32
    move-exception v1

    .line 81
    .local v1, "e":Ljava/lang/IllegalAccessException;
    const-string v3, "MusicTabTalkBack"

    const-string v4, "getActionActionView() - IllegalAccessException"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f
.end method


# virtual methods
.method public getSelectedTabTts(Landroid/app/ActionBar$Tab;)Ljava/lang/String;
    .registers 5
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;

    .prologue
    .line 64
    invoke-virtual {p1}, Landroid/app/ActionBar$Tab;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/ActionBar$Tab;->getPosition()I

    move-result v1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v2}, Landroid/app/ActionBar;->getTabCount()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->getSelectedTabTts(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUnselectedTabTts(Landroid/app/ActionBar$Tab;)Ljava/lang/String;
    .registers 5
    .param p1, "tab"    # Landroid/app/ActionBar$Tab;

    .prologue
    .line 52
    invoke-virtual {p1}, Landroid/app/ActionBar$Tab;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/ActionBar$Tab;->getPosition()I

    move-result v1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v2}, Landroid/app/ActionBar;->getTabCount()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->getUnselectedTabTts(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setTabsTts(I)V
    .registers 6
    .param p1, "position"    # I

    .prologue
    .line 31
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/tab/AbsTabTalkBack;->setTabsTts(I)V

    .line 32
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v3}, Landroid/app/ActionBar;->getTabCount()I

    move-result v2

    .line 33
    .local v2, "tabCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_a
    if-ge v0, v2, :cond_1c

    .line 34
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v3, v0}, Landroid/app/ActionBar;->getTabAt(I)Landroid/app/ActionBar$Tab;

    move-result-object v1

    .line 35
    .local v1, "tab":Landroid/app/ActionBar$Tab;
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->getUnselectedTabTts(Landroid/app/ActionBar$Tab;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/ActionBar$Tab;->setContentDescription(Ljava/lang/CharSequence;)Landroid/app/ActionBar$Tab;

    .line 33
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 37
    .end local v1    # "tab":Landroid/app/ActionBar$Tab;
    :cond_1c
    const/4 v3, -0x1

    if-le p1, v3, :cond_2c

    .line 38
    iget-object v3, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->mActionBar:Landroid/app/ActionBar;

    invoke-virtual {v3, p1}, Landroid/app/ActionBar;->getTabAt(I)Landroid/app/ActionBar$Tab;

    move-result-object v1

    .line 39
    .restart local v1    # "tab":Landroid/app/ActionBar$Tab;
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->getSelectedTabTts(Landroid/app/ActionBar$Tab;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/ActionBar$Tab;->setContentDescription(Ljava/lang/CharSequence;)Landroid/app/ActionBar$Tab;

    .line 41
    .end local v1    # "tab":Landroid/app/ActionBar$Tab;
    :cond_2c
    return-void
.end method
