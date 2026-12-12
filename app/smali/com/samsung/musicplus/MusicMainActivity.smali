.class public Lcom/samsung/musicplus/MusicMainActivity;
.super Lcom/samsung/musicplus/MusicBaseActivity;
.source "MusicMainActivity.java"

# interfaces
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Lcom/samsung/musicplus/base/list/IActionMode;


# static fields
.field private static final MENU_SEARCH:I = 0x7f0a0113

.field private static final PREF_KEY_CURRENT_TAB:Ljava/lang/String; = "music_current_tab"

.field private static final SAVED_TAB_ID:Ljava/lang/String; = "tab_id"

.field private static final TAG:Ljava/lang/String; = "MusicList"

.field public static final TRACK_LAUNCH:Ljava/lang/String; = "track_launch"

.field private static final VERIFICATION_LOG_TAG:Ljava/lang/String; = "VerificationLog"


# instance fields
.field private mLibraryTabFragment:Landroid/app/Fragment;

.field private mNeedUpdateTab:Z

.field private mPreferences:Landroid/content/SharedPreferences;

.field private mResId:I

.field private mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 61
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;-><init>()V

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mNeedUpdateTab:Z

    .line 317
    const v0, 0x7f0a00af

    iput v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mResId:I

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
    .line 225
    iget-object v5, p0, Lcom/samsung/musicplus/MusicMainActivity;->mPreferences:Landroid/content/SharedPreferences;

    const-string v6, "tab_menu_list"

    invoke-static {}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultTab()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 227
    .local v2, "listOrder":Ljava/lang/String;
    new-instance v3, Ljava/util/StringTokenizer;

    const-string v5, "|"

    invoke-direct {v3, v2, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    .local v3, "strToken":Ljava/util/StringTokenizer;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 230
    .local v4, "tabIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v0

    .line 231
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1d
    if-ge v1, v0, :cond_31

    .line 232
    invoke-virtual {v3}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 231
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 234
    :cond_31
    return-object v4
.end method

.method private initializeTabs(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, -0x1

    .line 194
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 195
    .local v0, "bar":Landroid/app/ActionBar;
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setNavigationMode(I)V

    .line 198
    if-eqz p1, :cond_33

    .line 199
    const-string v2, "tab_id"

    invoke-virtual {p1, v2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 205
    .local v1, "currentTabId":I
    :goto_11
    new-instance v2, Lcom/samsung/musicplus/widget/tab/ActionBarTab;

    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v4

    invoke-direct {v2, v3, v4, v0}, Lcom/samsung/musicplus/widget/tab/ActionBarTab;-><init>(Landroid/content/Context;Landroid/app/FragmentManager;Landroid/app/ActionBar;)V

    iput-object v2, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    .line 209
    iget-object v2, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-direct {p0}, Lcom/samsung/musicplus/MusicMainActivity;->buildTabIds()Ljava/util/ArrayList;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/samsung/musicplus/widget/tab/ITabController;->initializeTabs(Ljava/util/ArrayList;)V

    .line 210
    iget-object v2, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/samsung/musicplus/widget/tab/ITabController;->setTabSelcted(Ljava/lang/Integer;)V

    .line 211
    return-void

    .line 201
    .end local v1    # "currentTabId":I
    :cond_33
    iget-object v2, p0, Lcom/samsung/musicplus/MusicMainActivity;->mPreferences:Landroid/content/SharedPreferences;

    const-string v3, "music_current_tab"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .restart local v1    # "currentTabId":I
    goto :goto_11
.end method

.method private initializeUi(Landroid/os/Bundle;)V
    .registers 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const v2, 0x7f0a00b9

    .line 163
    const/4 v0, 0x1

    packed-switch v0, :pswitch_data_54

    .line 188
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Do not support the selected tab type (= 1)."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :pswitch_f
    const-string v0, "music_player_pref"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/MusicMainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mPreferences:Landroid/content/SharedPreferences;

    .line 166
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 171
    const v0, 0x7f04003b

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicMainActivity;->setContentView(I)V

    .line 173
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/MusicMainActivity;->initializeTabs(Landroid/os/Bundle;)V

    .line 191
    :cond_26
    :goto_26
    return-void

    .line 177
    :pswitch_27
    const v0, 0x7f040038

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicMainActivity;->setContentView(I)V

    .line 179
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/FragmentManager;->findFragmentById(I)Landroid/app/Fragment;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    .line 181
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    if-nez v0, :cond_26

    .line 182
    new-instance v0, Lcom/samsung/musicplus/contents/LibraryTabFragment;

    invoke-direct {v0}, Lcom/samsung/musicplus/contents/LibraryTabFragment;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    .line 183
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    invoke-virtual {v0, v2, v1}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    goto :goto_26

    .line 163
    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_f
        :pswitch_27
    .end packed-switch
.end method

.method private launchTrackActivity(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;

    .prologue
    .line 349
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/contents/TrackActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 350
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "list_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 351
    const-string v1, "keyword"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 352
    const-string v1, "track_title"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 353
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicMainActivity;->startActivity(Landroid/content/Intent;)V

    .line 354
    return-void
.end method

.method private reinitializeTabs()V
    .registers 4

    .prologue
    .line 214
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v1}, Lcom/samsung/musicplus/widget/tab/ITabController;->getCurrentTabId()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 215
    .local v0, "currentTabId":I
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-direct {p0}, Lcom/samsung/musicplus/MusicMainActivity;->buildTabIds()Ljava/util/ArrayList;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->initializeTabs(Ljava/util/ArrayList;)V

    .line 216
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->setTabSelcted(Ljava/lang/Integer;)V

    .line 217
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const v4, 0x20001

    .line 91
    const-string v2, "VerificationLog"

    const-string v3, "onCreate"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->isGateEnable()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 93
    const-string v2, "GATE"

    const-string v3, "<GATE-M> MUSICPLAYER_OPENED </GATE-M>"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :cond_17
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 96
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/MusicMainActivity;->initializeUi(Landroid/os/Bundle;)V

    .line 98
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 99
    .local v0, "intent":Landroid/content/Intent;
    const-string v2, "extra_type"

    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 100
    .local v1, "type":I
    const-string v2, "track_launch"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 101
    if-ne v1, v4, :cond_36

    .line 102
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->launchPlayerActivity(Landroid/app/Activity;)V

    .line 108
    :cond_35
    :goto_35
    return-void

    .line 104
    :cond_36
    const-string v2, "extra_keyword"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "extra_name"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/samsung/musicplus/MusicMainActivity;->launchTrackActivity(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_35
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 6
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 239
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f120001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 241
    invoke-static {p0}, Lcom/samsung/musicplus/util/VZCloudUtils;->hasVZCloudpkg(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 242
    const/4 v0, 0x0

    const v1, 0x7f0a001a

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p1, v0, v1, v2, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 245
    :cond_19
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onDestroy()V
    .registers 4

    .prologue
    .line 141
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-eqz v1, :cond_21

    .line 142
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 143
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "music_current_tab"

    iget-object v2, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v2}, Lcom/samsung/musicplus/widget/tab/ITabController;->getCurrentTabId()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 144
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 145
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 148
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_21
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->isGateEnable()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 149
    const-string v1, "GATE"

    const-string v2, "<GATE-M> MUSICPLAYER_CLOSED </GATE-M>"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    :cond_2e
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onDestroy()V

    .line 152
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 275
    const/16 v0, 0x54

    if-ne p1, v0, :cond_9

    .line 276
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->launchQueryBrowser()V

    .line 277
    const/4 v0, 0x0

    .line 279
    :goto_8
    return v0

    :cond_9
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_8
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v0, 0x1

    .line 258
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    sparse-switch v1, :sswitch_data_18

    .line 270
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_c
    return v0

    .line 261
    :sswitch_d
    const-string v1, "com.vcast.mediamanager.ACTION_MUSIC"

    invoke-static {p0, v1}, Lcom/samsung/musicplus/util/VZCloudUtils;->launchVZCloud(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_c

    .line 265
    :sswitch_13
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->launchQueryBrowser()V

    goto :goto_c

    .line 258
    nop

    :sswitch_data_18
    .sparse-switch
        0x7f0a001a -> :sswitch_d
        0x7f0a0113 -> :sswitch_13
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 3
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 251
    const v0, 0x7f0a001a

    invoke-static {p0, p1, v0}, Lcom/samsung/musicplus/util/VZCloudUtils;->prepareOptionsMenu(Landroid/content/Context;Landroid/view/Menu;I)V

    .line 253
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method protected onReceivePlayerState(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 296
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onReceivePlayerState(Landroid/content/Intent;)V

    .line 297
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    instance-of v1, v1, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    if-eqz v1, :cond_14

    .line 300
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    check-cast v1, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;->receivePlayerState(Ljava/lang/String;)V

    .line 303
    :cond_14
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-eqz v1, :cond_24

    .line 304
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 306
    .local v0, "action":Ljava/lang/String;
    const-string v1, "com.android.music.settingchanged"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 311
    .end local v0    # "action":Ljava/lang/String;
    :cond_24
    :goto_24
    return-void

    .line 309
    .restart local v0    # "action":Ljava/lang/String;
    :cond_25
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v1, v0}, Lcom/samsung/musicplus/widget/tab/ITabController;->receivePlayerState(Ljava/lang/String;)V

    goto :goto_24
.end method

.method protected onResume()V
    .registers 3

    .prologue
    .line 122
    const-string v0, "VerificationLog"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onResume()V

    .line 124
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 156
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-eqz v0, :cond_13

    .line 157
    const-string v0, "tab_id"

    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v1}, Lcom/samsung/musicplus/widget/tab/ITabController;->getCurrentTabId()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 159
    :cond_13
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 160
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 4
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .prologue
    .line 284
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    .line 285
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    instance-of v0, v0, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    if-eqz v0, :cond_10

    .line 286
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    check-cast v0, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    invoke-interface {v0}, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;->onServiceConnected()V

    .line 289
    :cond_10
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-eqz v0, :cond_19

    .line 290
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    invoke-interface {v0}, Lcom/samsung/musicplus/widget/tab/ITabController;->onServiceConnected()V

    .line 292
    :cond_19
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 4
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 358
    const-string v0, "tab_menu_list"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 359
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mNeedUpdateTab:Z

    .line 361
    :cond_b
    return-void
.end method

.method protected onStart()V
    .registers 3

    .prologue
    .line 112
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onStart()V

    .line 113
    iget-boolean v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mNeedUpdateTab:Z

    if-eqz v0, :cond_14

    .line 114
    const-string v0, "MusicList"

    const-string v1, "Tab pref changed, reinitialize tabs!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicMainActivity;->reinitializeTabs()V

    .line 116
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mNeedUpdateTab:Z

    .line 118
    :cond_14
    return-void
.end method

.method protected onStop()V
    .registers 1

    .prologue
    .line 128
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->onStop()V

    .line 129
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 4
    .param p1, "hasFocus"    # Z

    .prologue
    .line 133
    if-eqz p1, :cond_9

    .line 134
    const-string v0, "VerificationLog"

    const-string v1, "Executed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    :cond_9
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onWindowFocusChanged(Z)V

    .line 137
    return-void
.end method

.method public setActionModeEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .prologue
    .line 365
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    instance-of v0, v0, Lcom/samsung/musicplus/base/list/IActionMode;

    if-eqz v0, :cond_d

    .line 366
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mLibraryTabFragment:Landroid/app/Fragment;

    check-cast v0, Lcom/samsung/musicplus/base/list/IActionMode;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/base/list/IActionMode;->setActionModeEnabled(Z)V

    .line 369
    :cond_d
    iget-object v0, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-eqz v0, :cond_19

    .line 371
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mTabController:Lcom/samsung/musicplus/widget/tab/ITabController;

    if-nez p1, :cond_1a

    const/4 v0, 0x1

    :goto_16
    invoke-interface {v1, v0}, Lcom/samsung/musicplus/widget/tab/ITabController;->setEnableTab(Z)V

    .line 376
    :cond_19
    return-void

    .line 371
    :cond_1a
    const/4 v0, 0x0

    goto :goto_16
.end method

.method public setMiniPlayer(I)V
    .registers 2
    .param p1, "resId"    # I

    .prologue
    .line 314
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/MusicMainActivity;->setMiniPlayerLayout(I)V

    .line 315
    return-void
.end method

.method protected setMiniPlayerLayout(I)V
    .registers 5
    .param p1, "resId"    # I

    .prologue
    .line 325
    iget v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mResId:I

    if-ne v1, p1, :cond_8

    .line 326
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->setMiniPlayerLayout(I)V

    .line 346
    :cond_7
    :goto_7
    return-void

    .line 329
    :cond_8
    iput p1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mResId:I

    .line 331
    const/4 v0, 0x0

    .line 332
    .local v0, "isVisible":Z
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mMiniPlayerRoot:Landroid/view/View;

    if-eqz v1, :cond_21

    .line 333
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mMiniPlayerRoot:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_32

    const/4 v0, 0x1

    .line 334
    :goto_18
    if-eqz v0, :cond_21

    .line 335
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mMiniPlayerRoot:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 338
    :cond_21
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->releaseMiniPlayer()V

    .line 339
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->setMiniPlayerLayout(I)V

    .line 341
    iget-object v1, p0, Lcom/samsung/musicplus/MusicMainActivity;->mMiniPlayerRoot:Landroid/view/View;

    if-eqz v1, :cond_7

    .line 344
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicMainActivity;->makeMiniPlayer()V

    .line 345
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/MusicMainActivity;->setMiniPlayerVisible(Z)V

    goto :goto_7

    .line 333
    :cond_32
    const/4 v0, 0x0

    goto :goto_18
.end method
