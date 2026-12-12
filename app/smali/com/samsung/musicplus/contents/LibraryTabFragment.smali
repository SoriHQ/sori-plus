.class public Lcom/samsung/musicplus/contents/LibraryTabFragment;
.super Lcom/samsung/musicplus/MusicBaseFragment;
.source "LibraryTabFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;
.implements Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Lcom/samsung/musicplus/base/list/IActionMode;


# static fields
.field private static final PREF_KEY_CURRENT_TAB:Ljava/lang/String; = "music_current_tab"

.field private static final SAVED_TAB_ID:Ljava/lang/String; = "tab_id"

.field private static final TAG:Ljava/lang/String; = "MusicList"


# instance fields
.field private mNeedUpdateTab:Z

.field private mPreferences:Landroid/content/SharedPreferences;

.field private mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 47
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseFragment;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mNeedUpdateTab:Z

    return-void
.end method

.method private buildTabIds()Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .prologue
    .line 143
    iget-object v5, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mPreferences:Landroid/content/SharedPreferences;

    const-string v6, "tab_menu_list"

    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTab()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 145
    .local v2, "listOrder":Ljava/lang/String;
    new-instance v3, Ljava/util/StringTokenizer;

    const-string v5, "|"

    invoke-direct {v3, v2, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    .local v3, "strToken":Ljava/util/StringTokenizer;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 148
    .local v4, "tabIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v0

    .line 149
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1d
    if-ge v1, v0, :cond_31

    .line 150
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 152
    :cond_31
    return-object v4
.end method

.method private initializeTabs(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, -0x1

    .line 116
    if-eqz p1, :cond_23

    .line 117
    const-string v1, "tab_id"

    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 123
    .local v0, "currentTabId":I
    :goto_9
    new-instance v1, Lcom/samsung/musicplus/widget/tab/TabHostTab;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/widget/tab/TabHostTab;-><init>(Landroid/app/Fragment;)V

    iput-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    .line 127
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-direct {p0}, Lcom/samsung/musicplus/contents/LibraryTabFragment;->buildTabIds()Ljava/util/ArrayList;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->initializeTabs(Ljava/util/ArrayList;)V

    .line 128
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->setTabSelcted(Ljava/lang/Integer;)V

    .line 129
    return-void

    .line 119
    .end local v0    # "currentTabId":I
    :cond_23
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mPreferences:Landroid/content/SharedPreferences;

    const-string v2, "music_current_tab"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .restart local v0    # "currentTabId":I
    goto :goto_9
.end method

.method private reinitializeTabs()V
    .registers 4

    .prologue
    .line 132
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v1}, Lcom/samsung/musicplus/widget/tab/ITabController;->getCurrentTabId()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 133
    .local v0, "currentTabId":I
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-direct {p0}, Lcom/samsung/musicplus/contents/LibraryTabFragment;->buildTabIds()Ljava/util/ArrayList;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->initializeTabs(Ljava/util/ArrayList;)V

    .line 134
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->setTabSelcted(Ljava/lang/Integer;)V

    .line 135
    return-void
.end method


# virtual methods
.method protected createMusicMenus()Lcom/samsung/musicplus/common/menu/AbstractMusicMenus;
    .registers 2

    .prologue
    .line 159
    const/4 v0, 0x0

    return-object v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 78
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "music_player_pref"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContextWrapper;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mPreferences:Landroid/content/SharedPreferences;

    .line 79
    iget-object v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 80
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/LibraryTabFragment;->initializeTabs(Landroid/os/Bundle;)V

    .line 81
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 82
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 67
    const v0, 0x7f04003c

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public onDestroy()V
    .registers 4

    .prologue
    .line 101
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 102
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "music_current_tab"

    iget-object v2, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->getCurrentTabId()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 103
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 104
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 105
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseFragment;->onDestroy()V

    .line 106
    return-void
.end method

.method public onFragmentWindowFocusChanged(Z)V
    .registers 2
    .param p1, "hasFocus"    # Z

    .prologue
    .line 174
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 110
    const-string v0, "tab_id"

    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v1}, Lcom/samsung/musicplus/widget/tab/ITabController;->getCurrentTabId()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 111
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 112
    return-void
.end method

.method public onServiceConnected()V
    .registers 2

    .prologue
    .line 178
    iget-object v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v0}, Lcom/samsung/musicplus/widget/tab/ITabController;->onServiceConnected()V

    .line 179
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 4
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 183
    const-string v0, "tab_menu_list"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 184
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mNeedUpdateTab:Z

    .line 186
    :cond_b
    return-void
.end method

.method public onStart()V
    .registers 3

    .prologue
    .line 86
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseFragment;->onStart()V

    .line 87
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mNeedUpdateTab:Z

    if-eqz v0, :cond_14

    .line 88
    const-string v0, "MusicList"

    const-string v1, "Tab pref changed, reinitialize tabs!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/LibraryTabFragment;->reinitializeTabs()V

    .line 90
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mNeedUpdateTab:Z

    .line 92
    :cond_14
    return-void
.end method

.method public onStop()V
    .registers 1

    .prologue
    .line 96
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseFragment;->onStop()V

    .line 97
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 73
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 74
    return-void
.end method

.method public receivePlayerState(Ljava/lang/String;)V
    .registers 3
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 165
    const-string v0, "com.android.music.settingchanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 169
    :goto_8
    return-void

    .line 168
    :cond_9
    iget-object v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/widget/tab/ITabController;->receivePlayerState(Ljava/lang/String;)V

    goto :goto_8
.end method

.method public setActionModeEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .prologue
    .line 190
    iget-object v0, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-eqz v0, :cond_c

    .line 192
    iget-object v1, p0, Lcom/samsung/musicplus/contents/LibraryTabFragment;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-nez p1, :cond_d

    const/4 v0, 0x1

    :goto_9
    invoke-interface {v1, v0}, Lcom/samsung/musicplus/widget/tab/ITabController;->setEnableTab(Z)V

    .line 197
    :cond_c
    return-void

    .line 192
    :cond_d
    const/4 v0, 0x0

    goto :goto_9
.end method
