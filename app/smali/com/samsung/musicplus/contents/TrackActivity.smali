.class public Lcom/samsung/musicplus/contents/TrackActivity;
.super Lcom/samsung/musicplus/MusicBaseActivity;
.source "TrackActivity.java"


# static fields
.field private static final CLASSNAME:Ljava/lang/String;

.field private static final MENU_SEARCH:I = 0x7f0a0113


# instance fields
.field private mKey:Ljava/lang/String;

.field private mList:I

.field private mTitle:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 23
    const-class v0, Lcom/samsung/musicplus/contents/TrackActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/contents/TrackActivity;->CLASSNAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lcom/samsung/musicplus/MusicBaseActivity;-><init>()V

    return-void
.end method

.method private receivePlayerState(Ljava/lang/String;)V
    .registers 6
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 45
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v0

    .line 46
    .local v0, "fg":Landroid/app/Fragment;
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/app/Fragment;->isResumed()Z

    move-result v1

    if-eqz v1, :cond_1c

    move-object v1, v0

    .line 47
    check-cast v1, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;

    invoke-interface {v1, p1}, Lcom/samsung/musicplus/widget/fragment/OnMusicFragmentInterface;->receivePlayerState(Ljava/lang/String;)V

    .line 49
    :cond_1c
    sget-object v2, Lcom/samsung/musicplus/contents/TrackActivity;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " updateAllViews(TAG_MUSIC_LIST) fragment :  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " fragment.isResumed ? "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v0, :cond_43

    const-string v1, "fragment is null"

    :goto_37
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    return-void

    .line 49
    :cond_43
    invoke-virtual {v0}, Landroid/app/Fragment;->isResumed()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_37
.end method

.method private setActionBar(ILjava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "list"    # I
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "title"    # Ljava/lang/String;

    .prologue
    .line 125
    if-eqz p3, :cond_a

    const-string v3, "<unknown>"

    invoke-virtual {v3, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 126
    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0e00c7

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ">"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 129
    :cond_2e
    const v3, 0x20004

    if-ne p1, v3, :cond_4b

    .line 130
    invoke-static {p2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 131
    .local v0, "plid":J
    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/ListUtils;->isUserMadePlayList(J)Z

    move-result v3

    if-nez v3, :cond_4b

    .line 132
    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/ListUtils;->getDefaultPlaylistName(J)I

    move-result v2

    .line 133
    .local v2, "resId":I
    if-eqz v2, :cond_4b

    .line 134
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/contents/TrackActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    .line 138
    .end local v0    # "plid":J
    .end local v2    # "resId":I
    :cond_4b
    invoke-virtual {p0, p3}, Lcom/samsung/musicplus/contents/TrackActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 139
    return-void
.end method


# virtual methods
.method protected launchQueryBrowser()V
    .registers 1

    .prologue
    .line 143
    invoke-super {p0}, Lcom/samsung/musicplus/MusicBaseActivity;->launchQueryBrowser()V

    .line 144
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const v3, 0x20001

    .line 55
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    const v2, 0x7f040056

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/contents/TrackActivity;->setContentView(I)V

    .line 58
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 59
    .local v0, "data":Landroid/os/Bundle;
    if-eqz p1, :cond_75

    .line 60
    const-string v2, "list_type"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    .line 61
    const-string v2, "keyword"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mKey:Ljava/lang/String;

    .line 62
    const-string v2, "track_title"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mTitle:Ljava/lang/String;

    .line 76
    :goto_2e
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 78
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    .line 79
    .local v1, "fg":Landroid/app/Fragment;
    if-nez v1, :cond_6b

    .line 81
    iget v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    iget-object v3, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mKey:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/samsung/musicplus/contents/ContentsFragmentFactory;->getNewInstance(ILjava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    .line 82
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v2

    const v3, 0x7f0a00f2

    iget v4, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v1, v4}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/FragmentTransaction;->commit()I

    .line 84
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Fragment;->setHasOptionsMenu(Z)V

    .line 86
    :cond_6b
    iget v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    iget-object v3, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mTitle:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v4}, Lcom/samsung/musicplus/contents/TrackActivity;->setActionBar(ILjava/lang/String;Ljava/lang/String;)V

    .line 87
    return-void

    .line 65
    .end local v1    # "fg":Landroid/app/Fragment;
    :cond_75
    if-eqz v0, :cond_90

    .line 66
    const-string v2, "list_type"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    .line 67
    const-string v2, "keyword"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mKey:Ljava/lang/String;

    .line 68
    const-string v2, "track_title"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mTitle:Ljava/lang/String;

    goto :goto_2e

    .line 70
    :cond_90
    iput v3, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    .line 71
    const-string v2, ""

    iput-object v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mKey:Ljava/lang/String;

    .line 72
    const v2, 0x7f0e0022

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/contents/TrackActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mTitle:Ljava/lang/String;

    goto :goto_2e
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 91
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f120001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 92
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    return v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 109
    const/16 v0, 0x54

    if-ne p1, v0, :cond_9

    .line 110
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->launchQueryBrowser()V

    .line 111
    const/4 v0, 0x0

    .line 113
    :goto_8
    return v0

    :cond_9
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_8
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 97
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_10

    .line 104
    :goto_7
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 99
    :pswitch_c
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/TrackActivity;->launchQueryBrowser()V

    goto :goto_7

    .line 97
    :pswitch_data_10
    .packed-switch 0x7f0a0113
        :pswitch_c
    .end packed-switch
.end method

.method protected onReceiveMediaState(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 35
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onReceiveMediaState(Landroid/content/Intent;)V

    .line 36
    return-void
.end method

.method protected onReceivePlayerState(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 40
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onReceivePlayerState(Landroid/content/Intent;)V

    .line 41
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/contents/TrackActivity;->receivePlayerState(Ljava/lang/String;)V

    .line 42
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 118
    const-string v0, "list_type"

    iget v1, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mList:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 119
    const-string v0, "keyword"

    iget-object v1, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mKey:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    const-string v0, "track_title"

    iget-object v1, p0, Lcom/samsung/musicplus/contents/TrackActivity;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-super {p0, p1}, Lcom/samsung/musicplus/MusicBaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 122
    return-void
.end method
