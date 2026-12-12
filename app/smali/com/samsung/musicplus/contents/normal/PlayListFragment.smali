.class public Lcom/samsung/musicplus/contents/normal/PlayListFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;
.source "PlayListFragment.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTrackAdapter;,
        Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;
    }
.end annotation


# static fields
.field private static final MENU_ADD_TRACKS:I = 0x7f0a012a

.field private static final PREF_KEY_PLAYLIST_VIEW_TYPE:Ljava/lang/String; = "playlist_view_type"


# instance fields
.field private mCountOfDefaultPlaylists:I

.field private mPlaylistId:J

.field private mPlaylistToBeRestored:[I

.field private mViewMode:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 63
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;-><init>()V

    .line 711
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .prologue
    .line 63
    iget v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mCountOfDefaultPlaylists:I

    return v0
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .prologue
    .line 63
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    return v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .prologue
    .line 63
    iget v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mViewMode:I

    return v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .prologue
    .line 63
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    return v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .prologue
    .line 63
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    return v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)[I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .prologue
    .line 63
    iget-object v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistToBeRestored:[I

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/contents/normal/PlayListFragment;)J
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/normal/PlayListFragment;

    .prologue
    .line 63
    iget-wide v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    return-wide v0
.end method

.method private addSongViaTabSelector(J)V
    .registers 6
    .param p1, "playlistId"    # J

    .prologue
    .line 264
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 265
    .local v0, "i":Landroid/content/Intent;
    const-wide/16 v1, -0xb

    cmp-long v1, p1, v1

    if-nez v1, :cond_22

    .line 266
    const-string v1, "list_mode"

    const/16 v2, 0x14

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 274
    :goto_18
    const-string v1, "header_mode"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 275
    invoke-virtual {p0, v0}, Landroid/app/Fragment;->startActivity(Landroid/content/Intent;)V

    .line 276
    return-void

    .line 268
    :cond_22
    const-string v1, "list_mode"

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 270
    const-string v1, "playlist_id"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    goto :goto_18
.end method

.method private getPlaylistOrder()[I
    .registers 9

    .prologue
    .line 396
    iget-object v5, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPreferences:Landroid/content/SharedPreferences;

    const-string v6, "playlist_menu_list"

    const-string v7, "-11|-12|-13|-14"

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 398
    .local v3, "playlistOrder":Ljava/lang/String;
    new-instance v4, Ljava/util/StringTokenizer;

    const-string v5, "|"

    invoke-direct {v4, v3, v5}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    .local v4, "strToken":Ljava/util/StringTokenizer;
    invoke-virtual {v4}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v0

    .line 400
    .local v0, "count":I
    new-array v2, v0, [I

    .line 402
    .local v2, "playlist":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_18
    if-ge v1, v0, :cond_2f

    .line 403
    invoke-virtual {v4}, Ljava/util/StringTokenizer;->nextElement()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v2, v1

    .line 402
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 405
    :cond_2f
    return-object v2
.end method

.method private makeAddToPlaylistItem(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 9
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 308
    new-instance v3, Landroid/database/MatrixCursor;

    sget-object v4, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_PROJECTION:[Ljava/lang/String;

    invoke-direct {v3, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 309
    .local v3, "playListCursor":Landroid/database/MatrixCursor;
    sget-object v4, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_PROJECTION:[Ljava/lang/String;

    array-length v2, v4

    .line 310
    .local v2, "length":I
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 312
    .local v1, "context":Landroid/content/Context;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 313
    .local v0, "addtoPlaylist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v4, -0x10

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 314
    const v4, 0x7f0e0010

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 315
    const-string v4, "@"

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    invoke-virtual {v3, v0}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    .line 317
    new-instance v4, Landroid/database/MergeCursor;

    const/4 v5, 0x2

    new-array v5, v5, [Landroid/database/Cursor;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    const/4 v6, 0x1

    aput-object v3, v5, v6

    invoke-direct {v4, v5}, Landroid/database/MergeCursor;-><init>([Landroid/database/Cursor;)V

    return-object v4
.end method

.method private makePlayListDefaultItems(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 16
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 325
    new-instance v7, Landroid/database/MatrixCursor;

    sget-object v11, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_PROJECTION:[Ljava/lang/String;

    invoke-direct {v7, v11}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 326
    .local v7, "playListCursor":Landroid/database/MatrixCursor;
    sget-object v11, Lcom/samsung/musicplus/util/ListUtils;->PLAY_LIST_PROJECTION:[Ljava/lang/String;

    array-length v4, v11

    .line 327
    .local v4, "length":I
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 328
    .local v0, "context":Landroid/content/Context;
    iget v11, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    const/high16 v12, 0x40000

    and-int/2addr v11, v12

    iput v11, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mViewMode:I

    .line 329
    iget v11, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mViewMode:I

    const/high16 v12, 0x40000

    if-eq v11, v12, :cond_3f

    .line 331
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 332
    .local v2, "defaultPlaylists":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v11, -0xf

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 333
    const v11, 0x7f0e002e

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 334
    const-string v11, "@"

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 335
    invoke-virtual {v7, v2}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    .line 338
    .end local v2    # "defaultPlaylists":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :cond_3f
    iget-object v11, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistToBeRestored:[I

    array-length v1, v11

    .line 339
    .local v1, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_43
    if-ge v3, v1, :cond_d4

    .line 340
    iget-object v11, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistToBeRestored:[I

    aget v11, v11, v3

    packed-switch v11, :pswitch_data_116

    .line 339
    :goto_4c
    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    .line 342
    :pswitch_4f
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 343
    .local v8, "quickList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v11, -0xb

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 344
    const v11, 0x7f0e002a

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 345
    const-string v11, "@"

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 346
    invoke-virtual {v7, v8}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    goto :goto_4c

    .line 349
    .end local v8    # "quickList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :pswitch_70
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 350
    .local v5, "mostPlayedkList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v11, -0xc

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    const v11, 0x7f0e002b

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 352
    const-string v11, "@"

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 353
    invoke-virtual {v7, v5}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    goto :goto_4c

    .line 356
    .end local v5    # "mostPlayedkList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :pswitch_91
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 357
    .local v10, "recentlyPlayedkList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v11, -0xd

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 358
    const v11, 0x7f0e002c

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 359
    const-string v11, "@"

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 360
    invoke-virtual {v7, v10}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    goto :goto_4c

    .line 363
    .end local v10    # "recentlyPlayedkList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :pswitch_b2
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 364
    .local v9, "recentlyAddedkList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v11, -0xe

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 365
    const v11, 0x7f0e002d

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 366
    const-string v11, "@"

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 367
    invoke-virtual {v7, v9}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    goto/16 :goto_4c

    .line 374
    .end local v9    # "recentlyAddedkList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :cond_d4
    iget v11, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mViewMode:I

    const/high16 v12, 0x40000

    if-eq v11, v12, :cond_fa

    .line 376
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 377
    .local v6, "myPlaylists":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const-wide/16 v11, -0xf

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 378
    const v11, 0x7f0e002f

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 379
    const-string v11, "@"

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 380
    invoke-virtual {v7, v6}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    .line 383
    .end local v6    # "myPlaylists":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :cond_fa
    invoke-virtual {v7}, Landroid/database/MatrixCursor;->getCount()I

    move-result v11

    iput v11, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mCountOfDefaultPlaylists:I

    .line 384
    iget v11, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    iget v12, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mCountOfDefaultPlaylists:I

    add-int/2addr v11, v12

    iput v11, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    .line 385
    new-instance v11, Landroid/database/MergeCursor;

    const/4 v12, 0x2

    new-array v12, v12, [Landroid/database/Cursor;

    const/4 v13, 0x0

    aput-object v7, v12, v13

    const/4 v13, 0x1

    aput-object p1, v12, v13

    invoke-direct {v11, v12}, Landroid/database/MergeCursor;-><init>([Landroid/database/Cursor;)V

    return-object v11

    .line 340
    :pswitch_data_116
    .packed-switch -0xe
        :pswitch_b2
        :pswitch_91
        :pswitch_70
        :pswitch_4f
    .end packed-switch
.end method

.method private prepareTabOptionMenu(Landroid/view/Menu;)V
    .registers 8
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 242
    const v3, 0x7f0a012e

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 243
    .local v0, "createPlaylist":Landroid/view/MenuItem;
    const v3, 0x7f0a0118

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 244
    .local v1, "delete":Landroid/view/MenuItem;
    const v3, 0x7f0a0117

    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 245
    .local v2, "remove":Landroid/view/MenuItem;
    if-eqz v0, :cond_1c

    .line 246
    invoke-interface {v0, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 249
    :cond_1c
    if-eqz v1, :cond_27

    .line 250
    invoke-virtual {p0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->getNumberOfItmes()I

    move-result v3

    if-lez v3, :cond_2d

    .line 251
    invoke-interface {v1, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 257
    :cond_27
    :goto_27
    if-eqz v2, :cond_2c

    .line 258
    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 261
    :cond_2c
    return-void

    .line 253
    :cond_2d
    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_27
.end method

.method private prepareTrackOptionMenu(Landroid/view/Menu;J)V
    .registers 15
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "plid"    # J

    .prologue
    const v10, 0x7f0a0130

    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 181
    iget v6, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {p0, v6}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getListSongCount(I)I

    move-result v2

    .line 184
    .local v2, "count":I
    const v6, 0x7f0a0118

    invoke-interface {p1, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 185
    .local v3, "delete":Landroid/view/MenuItem;
    if-eqz v3, :cond_17

    .line 186
    invoke-interface {v3, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 191
    :cond_17
    const v6, 0x7f0a0117

    invoke-interface {p1, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 192
    .local v5, "remove":Landroid/view/MenuItem;
    iget-wide v6, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    long-to-int v6, v6

    packed-switch v6, :pswitch_data_84

    .line 209
    :goto_24
    invoke-static {p2, p3}, Lcom/samsung/musicplus/util/ListUtils;->isUserMadePlayList(J)Z

    move-result v6

    if-eqz v6, :cond_72

    .line 210
    const v6, 0x7f0a0116

    invoke-interface {p1, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 212
    .local v4, "editItem":Landroid/view/MenuItem;
    if-eqz v4, :cond_36

    .line 213
    invoke-interface {v4, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 215
    :cond_36
    if-lez v2, :cond_6e

    .line 216
    invoke-interface {v5, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 221
    :goto_3b
    if-le v2, v8, :cond_47

    .line 222
    const v6, 0x7f0a0131

    invoke-interface {p1, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 223
    .local v1, "changeOrder":Landroid/view/MenuItem;
    invoke-interface {v1, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 235
    .end local v1    # "changeOrder":Landroid/view/MenuItem;
    .end local v4    # "editItem":Landroid/view/MenuItem;
    :cond_47
    :goto_47
    const v6, 0x7f0a012a

    invoke-interface {p1, v6}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 236
    .local v0, "addItem":Landroid/view/MenuItem;
    if-eqz v0, :cond_5d

    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lcom/samsung/musicplus/util/ListUtils;->hasNoSongs(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_5d

    .line 237
    invoke-interface {v0, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 239
    :cond_5d
    return-void

    .line 194
    .end local v0    # "addItem":Landroid/view/MenuItem;
    :pswitch_5e
    const v6, 0x7f0e000c

    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 198
    :pswitch_64
    if-lez v2, :cond_6a

    .line 199
    invoke-interface {v5, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_24

    .line 201
    :cond_6a
    invoke-interface {v5, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_24

    .line 218
    .restart local v4    # "editItem":Landroid/view/MenuItem;
    :cond_6e
    invoke-interface {v5, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_3b

    .line 227
    .end local v4    # "editItem":Landroid/view/MenuItem;
    :cond_72
    if-lez v2, :cond_7c

    .line 228
    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v6

    invoke-interface {v6, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_47

    .line 230
    :cond_7c
    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v6

    invoke-interface {v6, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_47

    .line 192
    :pswitch_data_84
    .packed-switch -0xe
        :pswitch_64
        :pswitch_64
        :pswitch_64
        :pswitch_5e
    .end packed-switch
.end method


# virtual methods
.method protected addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;
    .registers 4
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 280
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    .line 281
    .local v0, "isTrack":Z
    if-eqz v0, :cond_d

    .line 282
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v1

    .line 287
    :goto_c
    return-object v1

    .line 284
    :cond_d
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->makeAddToPlaylistItem(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v1

    invoke-super {p0, v1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->addOtherView(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1

    .line 285
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    .line 286
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->makePlayListDefaultItems(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1

    move-object v1, p1

    .line 287
    goto :goto_c
.end method

.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 7

    .prologue
    const v3, 0x7f04001d

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 119
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 120
    .local v2, "a":Landroid/app/Activity;
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 121
    new-instance v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;

    const v3, 0x7f040015

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;-><init>(Lcom/samsung/musicplus/contents/normal/PlayListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    .line 126
    :goto_1a
    return-object v0

    .line 123
    :cond_1b
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 124
    new-instance v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;-><init>(Lcom/samsung/musicplus/contents/normal/PlayListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    goto :goto_1a

    .line 126
    :cond_2a
    new-instance v0, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTrackAdapter;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTrackAdapter;-><init>(Lcom/samsung/musicplus/contents/normal/PlayListFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    goto :goto_1a
.end method

.method protected createMusicMenus()Lcom/samsung/musicplus/common/menu/AbstractMusicMenus;
    .registers 2

    .prologue
    .line 74
    new-instance v0, Lcom/samsung/musicplus/contents/menu/PlayListMenus;

    invoke-direct {v0}, Lcom/samsung/musicplus/contents/menu/PlayListMenus;-><init>()V

    return-object v0
.end method

.method protected getAudioIds([J[I)[J
    .registers 8
    .param p1, "selectedItemIds"    # [J
    .param p2, "positions"    # [I

    .prologue
    .line 483
    if-nez p2, :cond_6

    .line 484
    const/4 v3, 0x0

    new-array v0, v3, [J

    .line 492
    :cond_5
    return-object v0

    .line 487
    :cond_6
    array-length v2, p2

    .line 488
    .local v2, "length":I
    new-array v0, v2, [J

    .line 489
    .local v0, "audioIds":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    if-ge v1, v2, :cond_5

    .line 490
    aget v3, p2, v1

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getAudioId(I)J

    move-result-wide v3

    aput-wide v3, v0, v1

    .line 489
    add-int/lit8 v1, v1, 0x1

    goto :goto_a
.end method

.method protected getNumberOfItmes()I
    .registers 3

    .prologue
    .line 438
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mCountOfData:I

    iget v1, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mCountOfDefaultPlaylists:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method protected getPrefKey()Ljava/lang/String;
    .registers 2

    .prologue
    .line 742
    const-string v0, "playlist_view_type"

    return-object v0
.end method

.method protected initializeList()V
    .registers 4

    .prologue
    .line 413
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a0062

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 414
    .local v0, "header":Landroid/view/View;
    if-eqz v0, :cond_19

    .line 415
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 416
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 421
    :cond_19
    :goto_19
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->initializeList()V

    .line 422
    return-void

    .line 418
    :cond_1d
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_19
.end method

.method protected isShowNumberView(I)Z
    .registers 3
    .param p1, "count"    # I

    .prologue
    .line 447
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 448
    const/4 v0, 0x1

    .line 450
    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public onActionItemClicked(Landroid/view/MenuItem;[J[I)V
    .registers 12
    .param p1, "item"    # Landroid/view/MenuItem;
    .param p2, "selectedItemIds"    # [J
    .param p3, "selectedPositions"    # [I

    .prologue
    const/4 v6, 0x0

    .line 527
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_62

    .line 555
    :cond_8
    :pswitch_8
    invoke-virtual {p0, p2, p3}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->getAudioIds([J[I)[J

    move-result-object v7

    .line 556
    .local v7, "audioIds":[J
    invoke-super {p0, p1, v7, p3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onActionItemClicked(Landroid/view/MenuItem;[J[I)V

    .line 557
    .end local v7    # "audioIds":[J
    :goto_f
    return-void

    .line 529
    :pswitch_10
    new-instance v0, Lcom/samsung/musicplus/dialog/EditTitleDialog;

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    const/16 v2, 0x8

    aget-wide v3, p2, v6

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/musicplus/dialog/EditTitleDialog;-><init>(IILjava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v2, "edit_title"

    invoke-virtual {v0, v1, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 531
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->finishActionMode()V

    goto :goto_f

    .line 535
    :pswitch_2c
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 536
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onActionItemClicked(Landroid/view/MenuItem;[J[I)V

    goto :goto_f

    .line 542
    :cond_38
    :pswitch_38
    new-instance v0, Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    move-object v4, p2

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;-><init>(Landroid/app/Activity;J[J[JZ)V

    new-array v1, v6, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 544
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->finishActionMode()V

    goto :goto_f

    .line 547
    :pswitch_56
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isPlaylistTabContent(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 548
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onActionItemClicked(Landroid/view/MenuItem;[J[I)V

    goto :goto_f

    .line 527
    :pswitch_data_62
    .packed-switch 0x7f0a0112
        :pswitch_2c
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_10
        :pswitch_38
        :pswitch_56
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 86
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 88
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPreferences:Landroid/content/SharedPreferences;

    .line 89
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 90
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->getPlaylistOrder()[I

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistToBeRestored:[I

    .line 92
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    if-eqz v0, :cond_24

    .line 93
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    .line 95
    :cond_24
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .registers 7
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "inflater"    # Landroid/view/MenuInflater;

    .prologue
    .line 99
    iget-wide v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_10

    iget-wide v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    const-wide/16 v2, -0xb

    cmp-long v0, v0, v2

    if-nez v0, :cond_1e

    .line 100
    :cond_10
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f120006

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 102
    :cond_1e
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/MusicBaseFragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 103
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .prologue
    .line 142
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 143
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onDestroy()V

    .line 144
    return-void
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 9
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 148
    iget-boolean v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mIsPause:Z

    if-eqz v0, :cond_5

    .line 162
    :goto_4
    return-void

    .line 151
    :cond_5
    const-wide/16 v0, -0x10

    cmp-long v0, p4, v0

    if-nez v0, :cond_1d

    .line 152
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {p0}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;->makePlaylist(Landroid/content/Context;ILandroid/app/FragmentManager;)V

    goto :goto_4

    .line 157
    :cond_1d
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/ListUtils;->isUserPlaylistTrack(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 159
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setPlayListByForce(Z)V

    .line 161
    :cond_2b
    invoke-super/range {p0 .. p5}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V

    goto :goto_4
.end method

.method public onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
    .registers 6
    .param p2, "data"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Loader",
            "<",
            "Landroid/database/Cursor;",
            ">;",
            "Landroid/database/Cursor;",
            ")V"
        }
    .end annotation

    .prologue
    .line 131
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    instance-of v1, v1, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;

    if-eqz v1, :cond_19

    .line 132
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f0a005f

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 133
    .local v0, "view":Landroid/widget/ListView;
    if-eqz v0, :cond_19

    .line 134
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 137
    .end local v0    # "view":Landroid/widget/ListView;
    :cond_19
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    .line 138
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 63
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 107
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_12

    .line 114
    :goto_7
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonToggleViewListFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0

    .line 109
    :pswitch_c
    iget-wide v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->addSongViaTabSelector(J)V

    goto :goto_7

    .line 107
    :pswitch_data_12
    .packed-switch 0x7f0a012a
        :pswitch_c
    .end packed-switch
.end method

.method public onPrepareActionMode(Landroid/view/Menu;)V
    .registers 12
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const v9, 0x7f0a0117

    const/4 v8, 0x0

    .line 497
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v3

    .line 498
    .local v3, "lv":Landroid/widget/AbsListView;
    if-nez v3, :cond_12

    .line 499
    const-string v4, "MusicUiList"

    const-string v5, "Called onPrepareActionMode() but listView is null yet."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    :goto_11
    return-void

    .line 503
    :cond_12
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->hasSelectedItem(Landroid/widget/AbsListView;)Z

    move-result v1

    .line 504
    .local v1, "hasSelectedItem":Z
    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->isSelectedOneItem(Landroid/widget/AbsListView;)Z

    move-result v2

    .line 506
    .local v2, "isSelectedOne":Z
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->isDeleteMode()Z

    move-result v4

    if-nez v4, :cond_3c

    .line 507
    iget v4, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v4}, Lcom/samsung/musicplus/util/ListUtils;->isTab(I)Z

    move-result v4

    if-eqz v4, :cond_40

    .line 508
    const v4, 0x7f0a0115

    invoke-interface {p1, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    invoke-interface {v4, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 509
    const v4, 0x7f0a0116

    invoke-interface {p1, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    invoke-interface {v4, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 522
    :cond_3c
    :goto_3c
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonSelectionListFragment;->onPrepareActionMode(Landroid/view/Menu;)V

    goto :goto_11

    .line 511
    :cond_40
    const v4, 0x7f0a0118

    invoke-interface {p1, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 512
    .local v0, "delete":Landroid/view/MenuItem;
    if-eqz v0, :cond_4c

    .line 513
    invoke-interface {v0, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 515
    :cond_4c
    iget-wide v4, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    const-wide/16 v6, -0xb

    cmp-long v4, v4, v6

    if-nez v4, :cond_5c

    .line 516
    invoke-interface {p1, v9}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    invoke-interface {v4, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_3c

    .line 518
    :cond_5c
    invoke-interface {p1, v9}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    invoke-interface {v4, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_3c
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 4
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 292
    const-string v0, "playlist_menu_list"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 293
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->getPlaylistOrder()[I

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistToBeRestored:[I

    .line 298
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->updateListInfo()Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    .line 299
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->dispatchReCreateLoader()V

    .line 301
    :cond_14
    return-void
.end method

.method protected prepareOptionMenu(Landroid/view/Menu;)V
    .registers 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 172
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->prepareOptionMenu(Landroid/view/Menu;)V

    .line 173
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 174
    iget-wide v0, p0, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->mPlaylistId:J

    invoke-direct {p0, p1, v0, v1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->prepareTrackOptionMenu(Landroid/view/Menu;J)V

    .line 178
    :goto_10
    return-void

    .line 176
    :cond_11
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/normal/PlayListFragment;->prepareTabOptionMenu(Landroid/view/Menu;)V

    goto :goto_10
.end method

.method public receivePlayerState(Ljava/lang/String;)V
    .registers 4
    .param p1, "action"    # Ljava/lang/String;

    .prologue
    .line 465
    const-string v1, "com.android.music.metachanged"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isTrack(I)Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string v1, "com.android.music.playstatechanged"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 471
    :cond_18
    iget-object v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    instance-of v1, v1, Lcom/samsung/musicplus/contents/normal/PlayListFragment$PlayListTabAdapter;

    if-eqz v1, :cond_27

    .line 472
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getAbsListView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 473
    .local v0, "mListView":Landroid/widget/AbsListView;
    if-eqz v0, :cond_27

    .line 474
    invoke-virtual {v0}, Landroid/widget/AbsListView;->invalidateViews()V

    .line 477
    .end local v0    # "mListView":Landroid/widget/AbsListView;
    :cond_27
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->receivePlayerState(Ljava/lang/String;)V

    .line 479
    :cond_2a
    return-void
.end method

.method protected setHeaderView()V
    .registers 1

    .prologue
    .line 168
    return-void
.end method

.method protected setNumberOfTextView(Landroid/widget/TextView;Landroid/content/Context;I)V
    .registers 7
    .param p1, "text"    # Landroid/widget/TextView;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "count"    # I

    .prologue
    .line 455
    if-lez p3, :cond_6

    .line 456
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->setNumberOfTextView(Landroid/widget/TextView;Landroid/content/Context;I)V

    .line 461
    :goto_5
    return-void

    .line 458
    :cond_6
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e00ad

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 459
    .local v0, "number":Ljava/lang/String;
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5
.end method

.method protected toggleHeaderAndShuffle(Z)V
    .registers 5
    .param p1, "visible"    # Z

    .prologue
    .line 426
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_7

    .line 434
    :cond_6
    :goto_6
    return-void

    .line 428
    :cond_7
    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-static {v1}, Lcom/samsung/musicplus/util/ListUtils;->isGridType(I)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 429
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a0062

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 430
    .local v0, "view":Landroid/view/View;
    if-eqz v0, :cond_6

    .line 431
    if-eqz p1, :cond_23

    const/4 v1, 0x0

    :goto_1f
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    :cond_23
    const/16 v1, 0x8

    goto :goto_1f
.end method
