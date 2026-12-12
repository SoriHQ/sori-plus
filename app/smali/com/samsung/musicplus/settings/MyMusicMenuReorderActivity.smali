.class public Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;
.super Lcom/samsung/musicplus/MusicBaseActivity;
.source "MyMusicMenuReorderActivity.java"


# static fields
.field public static final EXTRA_TAB_MENU:Ljava/lang/String; = "TabMenuReorder"


# instance fields
.field private mIsChagnedItem:Z

.field private mListView:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 12
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;-><init>()V

    .line 18
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mIsChagnedItem:Z

    return-void
.end method

.method private initListView(Z)V
    .registers 6
    .param p1, "tabMenu"    # Z

    .prologue
    const/4 v3, -0x1

    .line 39
    new-instance v1, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-direct {v1, p0, p1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mListView:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    .line 40
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mListView:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 41
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    invoke-direct {v0, v3, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 43
    .local v0, "containerParams":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mListView:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    return-void
.end method

.method private saveListOrder()V
    .registers 2

    .prologue
    .line 64
    iget-boolean v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mIsChagnedItem:Z

    if-eqz v0, :cond_12

    .line 65
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mListView:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->saveReorderMenu()V

    .line 66
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mListView:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-virtual {v0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->saveActiveMenu()V

    .line 67
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 71
    :goto_11
    return-void

    .line 69
    :cond_12
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_11
.end method


# virtual methods
.method public enableDoneButton(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .prologue
    .line 47
    iput-boolean p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mIsChagnedItem:Z

    .line 48
    return-void
.end method

.method public onBackPressed()V
    .registers 1

    .prologue
    .line 52
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->saveListOrder()V

    .line 53
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 22
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 23
    const v3, 0x7f04004e

    invoke-virtual {p0, v3}, Landroid/app/Activity;->setContentView(I)V

    .line 25
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 26
    .local v0, "data":Landroid/os/Bundle;
    const-string v3, "TabMenuReorder"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 28
    .local v2, "tabMenu":Z
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->initListView(Z)V

    .line 29
    const v3, 0x7f0a00ea

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 30
    .local v1, "reorderList":Landroid/view/ViewGroup;
    iget-object v3, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->mListView:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 31
    if-eqz v2, :cond_32

    .line 32
    const v3, 0x7f0e0020

    invoke-virtual {p0, v3}, Landroid/app/Activity;->setTitle(I)V

    .line 36
    :goto_31
    return-void

    .line 34
    :cond_32
    const v3, 0x7f0e0021

    invoke-virtual {p0, v3}, Landroid/app/Activity;->setTitle(I)V

    goto :goto_31
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 57
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_c

    .line 58
    invoke-direct {p0}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderActivity;->saveListOrder()V

    .line 60
    :cond_c
    const/4 v0, 0x0

    return v0
.end method
