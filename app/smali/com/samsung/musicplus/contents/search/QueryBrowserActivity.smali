.class public Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;
.super Lcom/samsung/musicplus/MusicBaseActivity;
.source "QueryBrowserActivity.java"

# interfaces
.implements Landroid/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;
    }
.end annotation


# instance fields
.field private mFragment:Landroid/app/Fragment;

.field private mSearchView:Landroid/widget/SearchView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 44
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;-><init>()V

    .line 190
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;)Lcom/samsung/musicplus/player/MiniPlayer;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;

    .prologue
    .line 44
    invoke-virtual {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->getMiniPlayer()Lcom/samsung/musicplus/player/MiniPlayer;

    move-result-object v0

    return-object v0
.end method

.method private setActionBar(Landroid/view/View;)V
    .registers 6
    .param p1, "customView"    # Landroid/view/View;

    .prologue
    const/4 v3, -0x1

    .line 151
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 152
    .local v0, "bar":Landroid/app/ActionBar;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    .line 153
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    .line 155
    new-instance v1, Landroid/app/ActionBar$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/app/ActionBar$LayoutParams;-><init>(II)V

    .line 156
    .local v1, "lp":Landroid/app/ActionBar$LayoutParams;
    invoke-virtual {v0, p1, v1}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    .line 157
    return-void
.end method

.method private setKeyPadListener()V
    .registers 3

    .prologue
    .line 136
    const v1, 0x7f0a00f1

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/widget/DispatchKeyRelativeLayout;

    .line 137
    .local v0, "searchMain":Lcom/samsung/musicplus/widget/DispatchKeyRelativeLayout;
    if-eqz v0, :cond_13

    .line 138
    new-instance v1, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$1;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;)V

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/widget/DispatchKeyRelativeLayout;->setListener(Lcom/samsung/musicplus/widget/DispatchKeyRelativeLayout$KeyPadDisplayListener;)V

    .line 148
    :cond_13
    return-void
.end method

.method private setSearchView()V
    .registers 3

    .prologue
    .line 160
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->getCustomView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a00f5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SearchView;

    iput-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mSearchView:Landroid/widget/SearchView;

    .line 161
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mSearchView:Landroid/widget/SearchView;

    invoke-virtual {v0, p0}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    .line 162
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mSearchView:Landroid/widget/SearchView;

    new-instance v1, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$2;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$2;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setOnCloseListener(Landroid/widget/SearchView$OnCloseListener;)V

    .line 168
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mSearchView:Landroid/widget/SearchView;

    invoke-virtual {v0}, Landroid/widget/SearchView;->onActionViewExpanded()V

    .line 169
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    instance-of v0, v0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;

    if-eqz v0, :cond_36

    .line 170
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    check-cast v0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;

    iget-object v1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mSearchView:Landroid/widget/SearchView;

    invoke-interface {v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;->setSearchView(Landroid/widget/SearchView;)V

    .line 172
    :cond_36
    return-void
.end method


# virtual methods
.method protected makeMiniPlayer()V
    .registers 1

    .prologue
    .line 131
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->makeMiniPlayer()V

    .line 132
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->setKeyPadListener()V

    .line 133
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 17
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 52
    invoke-super/range {p0 .. p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    .line 55
    .local v4, "i":Landroid/content/Intent;
    if-nez v4, :cond_9f

    const/4 v0, 0x0

    .line 56
    .local v0, "action":Ljava/lang/String;
    :goto_a
    const/4 v6, 0x0

    .line 57
    .local v6, "keyWord":Ljava/lang/String;
    const v7, 0x20024

    .line 59
    .local v7, "listType":I
    if-eqz v4, :cond_d8

    const-string v11, "android.intent.action.MEDIA_SEARCH"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d8

    .line 60
    const-string v11, "android.intent.extra.focus"

    invoke-virtual {v4, v11}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 61
    .local v3, "focus":Ljava/lang/String;
    const-string v11, "android.intent.extra.artist"

    invoke-virtual {v4, v11}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 62
    .local v2, "artist":Ljava/lang/String;
    const-string v11, "android.intent.extra.album"

    invoke-virtual {v4, v11}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 63
    .local v1, "album":Ljava/lang/String;
    const-string v11, "android.intent.extra.title"

    invoke-virtual {v4, v11}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 64
    .local v9, "title":Ljava/lang/String;
    if-eqz v3, :cond_3d

    .line 65
    const-string v11, "audio/"

    invoke-virtual {v3, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_a5

    if-eqz v9, :cond_a5

    .line 66
    move-object v6, v9

    .line 88
    .end local v1    # "album":Ljava/lang/String;
    .end local v2    # "artist":Ljava/lang/String;
    .end local v3    # "focus":Ljava/lang/String;
    .end local v9    # "title":Ljava/lang/String;
    :cond_3d
    :goto_3d
    const v11, 0x7f040050

    invoke-virtual {p0, v11}, Landroid/app/Activity;->setContentView(I)V

    .line 89
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v11

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v11

    iput-object v11, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    .line 91
    iget-object v11, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    if-nez v11, :cond_73

    .line 93
    invoke-static {v7, v6}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getNewInstance(ILjava/lang/String;)Landroid/app/Fragment;

    move-result-object v11

    iput-object v11, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    .line 94
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v11

    invoke-virtual {v11}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v11

    const v12, 0x7f0a00f2

    iget-object v13, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v13, v14}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v11

    invoke-virtual {v11}, Landroid/app/FragmentTransaction;->commit()I

    .line 98
    :cond_73
    const-string v11, "layout_inflater"

    invoke-virtual {p0, v11}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/LayoutInflater;

    .line 100
    .local v5, "inflator":Landroid/view/LayoutInflater;
    const v11, 0x7f040053

    const/4 v12, 0x0

    invoke-virtual {v5, v11, v12}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v10

    .line 101
    .local v10, "v":Landroid/view/View;
    invoke-direct {p0, v10}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->setActionBar(Landroid/view/View;)V

    .line 102
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->setSearchView()V

    .line 104
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v8

    .line 105
    .local v8, "lp":Landroid/view/WindowManager$LayoutParams;
    iget v11, v8, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v11, v11, -0x1001

    iput v11, v8, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 106
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v11

    invoke-virtual {v11, v8}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 107
    return-void

    .line 55
    .end local v0    # "action":Ljava/lang/String;
    .end local v5    # "inflator":Landroid/view/LayoutInflater;
    .end local v6    # "keyWord":Ljava/lang/String;
    .end local v7    # "listType":I
    .end local v8    # "lp":Landroid/view/WindowManager$LayoutParams;
    .end local v10    # "v":Landroid/view/View;
    :cond_9f
    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a

    .line 67
    .restart local v0    # "action":Ljava/lang/String;
    .restart local v1    # "album":Ljava/lang/String;
    .restart local v2    # "artist":Ljava/lang/String;
    .restart local v3    # "focus":Ljava/lang/String;
    .restart local v6    # "keyWord":Ljava/lang/String;
    .restart local v7    # "listType":I
    .restart local v9    # "title":Ljava/lang/String;
    :cond_a5
    const-string v11, "vnd.android.cursor.item/album"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_cb

    .line 68
    if-eqz v1, :cond_3d

    .line 69
    move-object v6, v1

    .line 70
    if-eqz v2, :cond_3d

    .line 71
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_3d

    .line 74
    :cond_cb
    const-string v11, "vnd.android.cursor.item/artist"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3d

    .line 75
    if-eqz v2, :cond_3d

    .line 76
    move-object v6, v2

    goto/16 :goto_3d

    .line 81
    .end local v1    # "album":Ljava/lang/String;
    .end local v2    # "artist":Ljava/lang/String;
    .end local v3    # "focus":Ljava/lang/String;
    .end local v9    # "title":Ljava/lang/String;
    :cond_d8
    if-eqz v4, :cond_3d

    .line 82
    const-string v11, "keyword"

    invoke-virtual {v4, v11}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 83
    const-string v11, "list_type"

    const v12, 0x20024

    invoke-virtual {v4, v11, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    goto/16 :goto_3d
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 5
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 111
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    packed-switch v1, :pswitch_data_34

    .line 126
    :cond_7
    :goto_7
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v1

    return v1

    .line 116
    :pswitch_c
    const-string v1, "input_method"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 117
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 118
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 119
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_7

    .line 111
    nop

    :pswitch_data_34
    .packed-switch 0x102002c
        :pswitch_c
    .end packed-switch
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .registers 3
    .param p1, "newText"    # Ljava/lang/String;

    .prologue
    .line 184
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    instance-of v0, v0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;

    if-eqz v0, :cond_d

    .line 185
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mFragment:Landroid/app/Fragment;

    check-cast v0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;

    invoke-interface {v0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;->onQueryTextChanged(Ljava/lang/String;)V

    .line 187
    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .registers 5
    .param p1, "query"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 176
    const-string v1, "input_method"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 177
    .local v0, "imm":Landroid/view/inputmethod/InputMethodManager;
    iget-object v1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserActivity;->mSearchView:Landroid/widget/SearchView;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 178
    return v2
.end method
