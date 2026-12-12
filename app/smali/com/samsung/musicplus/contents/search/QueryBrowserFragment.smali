.class public Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
.super Lcom/samsung/musicplus/widget/fragment/CommonListFragment;
.source "QueryBrowserFragment.java"

# interfaces
.implements Lcom/samsung/musicplus/contents/search/QueryBrowserActivity$QueryTextChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$ContentsChangeHandler;,
        Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;
    }
.end annotation


# static fields
.field private static final MIME_TYPE_ALBUM:I = 0x2

.field private static final MIME_TYPE_ARTIST:I = 0x1

.field private static final MIME_TYPE_NOT_SUPPORT:I = -0x1

.field private static final MIME_TYPE_SONG:I = 0x3

.field protected static final RESTART_LOADER:I = 0xb

.field private static final TAG:Ljava/lang/String; = "MusicList"

.field private static sSavedMimeTypeIndex:Landroid/util/SparseIntArray;


# instance fields
.field private mId:J

.field private mIsContentChanged:Z

.field private mIsQueyTextChanged:Z

.field private mIsStart:Z

.field private mIsUnknown:Z

.field mLoaderHandler:Landroid/os/Handler;

.field private mObserver:Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;

.field private mQueryText:Ljava/lang/String;

.field private mSearchView:Landroid/widget/SearchView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 186
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->sSavedMimeTypeIndex:Landroid/util/SparseIntArray;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 60
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;-><init>()V

    .line 80
    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsUnknown:Z

    .line 88
    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsContentChanged:Z

    .line 177
    new-instance v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;)V

    iput-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mLoaderHandler:Landroid/os/Handler;

    .line 544
    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    .prologue
    .line 60
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->restartLoader()V

    return-void
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Ljava/lang/String;)I
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 60
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getMimeTypeNum(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    .prologue
    .line 60
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsStart:Z

    return v0
.end method

.method static synthetic access$1202(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
    .param p1, "x1"    # Z

    .prologue
    .line 60
    iput-boolean p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsContentChanged:Z

    return p1
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/database/Cursor;)Ljava/lang/String;
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
    .param p1, "x1"    # Landroid/database/Cursor;

    .prologue
    .line 60
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getMimeType(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # Landroid/database/Cursor;

    .prologue
    .line 60
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getArtistName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    .prologue
    .line 60
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsUnknown:Z

    return v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # Landroid/database/Cursor;

    .prologue
    .line 60
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getAlbumName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Ljava/lang/String;)Z
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 60
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->isTrackType(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # Landroid/database/Cursor;

    .prologue
    .line 60
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getSongName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$900()Landroid/util/SparseIntArray;
    .registers 1

    .prologue
    .line 60
    sget-object v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->sSavedMimeTypeIndex:Landroid/util/SparseIntArray;

    return-object v0
.end method

.method private getAlbumName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;

    .prologue
    .line 386
    const-string v2, "album"

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 387
    .local v1, "name":Ljava/lang/String;
    move-object v0, v1

    .line 388
    .local v0, "displayname":Ljava/lang/String;
    if-eqz v1, :cond_15

    const-string v2, "<unknown>"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 389
    :cond_15
    const v2, 0x7f0e00c8

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 391
    :cond_1c
    return-object v0
.end method

.method private getAllListAndPosition(J)Lcom/samsung/musicplus/util/ListUtils$SongList;
    .registers 12
    .param p1, "newAudioId"    # J

    .prologue
    const/4 v8, 0x0

    .line 309
    const v0, 0x20001

    invoke-static {v0, v8}, Lcom/samsung/musicplus/util/ListUtils;->getMusicListInfo(ILjava/lang/String;)Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    move-result-object v0

    iget-object v7, v0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 311
    .local v7, "queryArgs":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    const/4 v6, 0x0

    .line 313
    .local v6, "cursor":Landroid/database/Cursor;
    :try_start_b
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, v7, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    iget-object v2, v7, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->projection:[Ljava/lang/String;

    iget-object v3, v7, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v4, v7, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    iget-object v5, v7, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_20
    .catchall {:try_start_b .. :try_end_20} :catchall_33

    move-result-object v6

    .line 315
    if-nez v6, :cond_29

    .line 320
    if-eqz v6, :cond_28

    .line 321
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 324
    :cond_28
    :goto_28
    return-object v8

    .line 318
    :cond_29
    :try_start_29
    invoke-static {v6, p1, p2}, Lcom/samsung/musicplus/util/ListUtils;->getListIdForCursor(Landroid/database/Cursor;J)Lcom/samsung/musicplus/util/ListUtils$SongList;
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_33

    move-result-object v8

    .line 320
    .local v8, "song":Lcom/samsung/musicplus/util/ListUtils$SongList;
    if-eqz v6, :cond_28

    .line 321
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_28

    .line 320
    .end local v8    # "song":Lcom/samsung/musicplus/util/ListUtils$SongList;
    :catchall_33
    move-exception v0

    if-eqz v6, :cond_39

    .line 321
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_39
    throw v0
.end method

.method private getArtistName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;

    .prologue
    .line 375
    const-string v2, "artist"

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 376
    .local v1, "name":Ljava/lang/String;
    move-object v0, v1

    .line 377
    .local v0, "displayname":Ljava/lang/String;
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsUnknown:Z

    .line 378
    if-eqz v1, :cond_18

    const-string v2, "<unknown>"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 379
    :cond_18
    const v2, 0x7f0e00c9

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 380
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsUnknown:Z

    .line 382
    :cond_22
    return-object v0
.end method

.method private getMimeType(Landroid/database/Cursor;)Ljava/lang/String;
    .registers 4
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 349
    const-string v1, "mime_type"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 350
    .local v0, "mimeType":Ljava/lang/String;
    if-nez v0, :cond_e

    .line 351
    const-string v0, "audio/"

    .line 353
    :cond_e
    return-object v0
.end method

.method private getMimeTypeNum(Ljava/lang/String;)I
    .registers 3
    .param p1, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 364
    const-string v0, "artist"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 365
    const/4 v0, 0x1

    .line 371
    :goto_9
    return v0

    .line 366
    :cond_a
    const-string v0, "album"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 367
    const/4 v0, 0x2

    goto :goto_9

    .line 368
    :cond_14
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->isTrackType(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 369
    const/4 v0, 0x3

    goto :goto_9

    .line 371
    :cond_1c
    const/4 v0, -0x1

    goto :goto_9
.end method

.method public static getNewInstance(Ljava/lang/String;)Landroid/app/Fragment;
    .registers 5
    .param p0, "key"    # Ljava/lang/String;

    .prologue
    .line 91
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 92
    .local v0, "data":Landroid/os/Bundle;
    const-string v2, "list"

    const v3, 0x20024

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 93
    const-string v2, "key"

    invoke-virtual {v0, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    new-instance v1, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;

    invoke-direct {v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;-><init>()V

    .line 95
    .local v1, "fg":Landroid/app/Fragment;
    invoke-virtual {v1, v0}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    .line 96
    return-object v1
.end method

.method private getSongName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "c"    # Landroid/database/Cursor;

    .prologue
    .line 395
    const-string v0, "title"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getTitleString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "c"    # Landroid/database/Cursor;
    .param p2, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 336
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 338
    .local v0, "context":Landroid/content/Context;
    const-string v2, "artist"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 339
    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getArtistName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v1

    .line 345
    .local v1, "title":Ljava/lang/String;
    :goto_14
    return-object v1

    .line 340
    .end local v1    # "title":Ljava/lang/String;
    :cond_15
    const-string v2, "album"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 341
    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getAlbumName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "title":Ljava/lang/String;
    goto :goto_14

    .line 343
    .end local v1    # "title":Ljava/lang/String;
    :cond_22
    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getSongName(Landroid/content/Context;Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "title":Ljava/lang/String;
    goto :goto_14
.end method

.method private getTrackListType(Ljava/lang/String;)I
    .registers 3
    .param p1, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 262
    const-string v0, "artist"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 263
    const v0, 0x20003

    .line 265
    :goto_b
    return v0

    :cond_c
    const v0, 0x20002

    goto :goto_b
.end method

.method private isTrackType(Ljava/lang/String;)Z
    .registers 3
    .param p1, "mimeType"    # Ljava/lang/String;

    .prologue
    .line 399
    const-string v0, "audio/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "application/ogg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "application/x-ogg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method private launchTrackActivity(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p1, "c"    # Landroid/database/Cursor;
    .param p2, "mimeType"    # Ljava/lang/String;
    .param p3, "keyWord"    # Ljava/lang/String;

    .prologue
    .line 269
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 270
    .local v0, "a":Landroid/app/Activity;
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lcom/samsung/musicplus/contents/TrackActivity;

    invoke-direct {v1, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 271
    .local v1, "i":Landroid/content/Intent;
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getTitleString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 272
    .local v3, "title":Ljava/lang/String;
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getTrackListType(Ljava/lang/String;)I

    move-result v2

    .line 273
    .local v2, "listType":I
    const-string v4, "list_type"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 274
    const-string v4, "keyword"

    invoke-virtual {v1, v4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 275
    const-string v4, "track_title"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 276
    invoke-virtual {p0, v1}, Landroid/app/Fragment;->startActivity(Landroid/content/Intent;)V

    .line 277
    return-void
.end method

.method private restartLoader()V
    .registers 4

    .prologue
    .line 218
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->updateListInfo()Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    .line 219
    invoke-virtual {p0}, Landroid/app/Fragment;->getLoaderManager()Landroid/app/LoaderManager;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroid/app/LoaderManager$LoaderCallbacks;)Landroid/content/Loader;

    .line 220
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsContentChanged:Z

    .line 221
    return-void
.end method

.method private setMimeTypeIndex(Landroid/database/Cursor;)V
    .registers 7
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 189
    if-eqz p1, :cond_8

    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_9

    .line 211
    :cond_8
    :goto_8
    return-void

    .line 192
    :cond_9
    sget-object v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->sSavedMimeTypeIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v4}, Landroid/util/SparseIntArray;->clear()V

    .line 193
    const/4 v2, -0x1

    .line 194
    .local v2, "position":I
    const-string v0, ""

    .line 195
    .local v0, "mimeType":Ljava/lang/String;
    const/4 v1, -0x1

    .line 196
    .local v1, "mimeTypeNum":I
    const/4 v3, -0x1

    .line 197
    .local v3, "savedMimeType":I
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 199
    :cond_19
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getMimeType(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v0

    .line 200
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getMimeTypeNum(Ljava/lang/String;)I

    move-result v1

    .line 201
    if-gez v1, :cond_2a

    .line 209
    :cond_23
    :goto_23
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-nez v4, :cond_19

    goto :goto_8

    .line 204
    :cond_2a
    if-eq v1, v3, :cond_23

    .line 205
    invoke-interface {p1}, Landroid/database/Cursor;->getPosition()I

    move-result v2

    .line 206
    sget-object v4, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->sSavedMimeTypeIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v4, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 207
    move v3, v1

    goto :goto_23
.end method

.method private setQuery(Landroid/widget/SearchView;Ljava/lang/String;)V
    .registers 4
    .param p1, "search"    # Landroid/widget/SearchView;
    .param p2, "query"    # Ljava/lang/String;

    .prologue
    .line 571
    if-nez p1, :cond_3

    .line 577
    :cond_2
    :goto_2
    return-void

    .line 574
    :cond_3
    if-eqz p2, :cond_2

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 575
    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/widget/SearchView;->setQuery(Ljava/lang/CharSequence;Z)V

    goto :goto_2
.end method

.method private startMusicActivity([JI)V
    .registers 10
    .param p1, "list"    # [J
    .param p2, "position"    # I

    .prologue
    .line 280
    if-nez p1, :cond_3

    .line 299
    :cond_2
    :goto_2
    return-void

    .line 283
    :cond_3
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 284
    .local v0, "a":Landroid/app/Activity;
    new-instance v3, Landroid/content/Intent;

    const-class v5, Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {v3, v0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 285
    .local v3, "i":Landroid/content/Intent;
    const/high16 v5, 0x4000000

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 286
    const/high16 v5, 0x10000000

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 288
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getCurrentAudioId()J

    move-result-wide v1

    .line 289
    .local v1, "currentId":J
    const v4, 0x20001

    .line 290
    .local v4, "listType":I
    iget-wide v5, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mId:J

    cmp-long v5, v1, v5

    if-nez v5, :cond_2d

    iget-wide v5, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mId:J

    invoke-static {v4, v5, v6}, Lcom/samsung/musicplus/util/ServiceUtils;->isSameSong(IJ)Z

    move-result v5

    if-nez v5, :cond_3c

    .line 291
    :cond_2d
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v4, v6, p1, p2}, Lcom/samsung/musicplus/util/ServiceUtils;->openList(Landroid/content/Context;ILjava/lang/String;[JI)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 298
    :cond_3c
    invoke-virtual {p0, v3}, Landroid/app/Fragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_2
.end method


# virtual methods
.method protected createAdapter()Landroid/widget/CursorAdapter;
    .registers 7

    .prologue
    .line 144
    new-instance v0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    const v3, 0x7f040026

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$QueryBrowserAdapter;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Landroid/content/Context;ILandroid/database/Cursor;I)V

    return-object v0
.end method

.method public getQueryText()Ljava/lang/String;
    .registers 2

    .prologue
    .line 214
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    return-object v0
.end method

.method public getTitleString(I)Ljava/lang/String;
    .registers 5
    .param p1, "position"    # I

    .prologue
    .line 329
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v2

    invoke-interface {v2, p1}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 330
    .local v0, "c":Landroid/database/Cursor;
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getMimeType(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v1

    .line 331
    .local v1, "mimeType":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getTitleString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, 0x0

    .line 108
    iput-boolean v3, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsQueyTextChanged:Z

    .line 109
    new-instance v0, Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;

    new-instance v1, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$ContentsChangeHandler;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$ContentsChangeHandler;-><init>(Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;Lcom/samsung/musicplus/contents/search/QueryBrowserFragment$1;)V

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mObserver:Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;

    .line 110
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mObserver:Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 112
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 113
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mSearchView:Landroid/widget/SearchView;

    if-eqz v0, :cond_2d

    .line 114
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mSearchView:Landroid/widget/SearchView;

    iget-object v1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->setQuery(Landroid/widget/SearchView;Ljava/lang/String;)V

    .line 116
    :cond_2d
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 167
    invoke-super {p0, p1}, Landroid/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 168
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_22

    .line 169
    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00bc

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 170
    .local v0, "backgroundView":Landroid/widget/ImageView;
    if-eqz v0, :cond_22

    .line 171
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 172
    const v1, 0x7f0200c8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 175
    .end local v0    # "backgroundView":Landroid/widget/ImageView;
    :cond_22
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 101
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onCreate(Landroid/os/Bundle;)V

    .line 102
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setHasOptionsMenu(Z)V

    .line 103
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    .line 104
    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .registers 4
    .param p1, "menu"    # Landroid/view/ContextMenu;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .prologue
    .line 259
    return-void
.end method

.method public onDestroy()V
    .registers 3

    .prologue
    .line 135
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onDestroy()V

    .line 136
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mObserver:Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;

    if-eqz v0, :cond_19

    .line 137
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mObserver:Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;->cancel()V

    .line 138
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mObserver:Lcom/samsung/musicplus/widget/content/ContentAsyncQueryHandler$ContentChangeObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 140
    :cond_19
    return-void
.end method

.method public onListItemClick(Landroid/widget/AbsListView;Landroid/view/View;IJ)V
    .registers 13
    .param p1, "l"    # Landroid/widget/AbsListView;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J

    .prologue
    .line 225
    iput-wide p4, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mId:J

    .line 226
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getListAdapter()Landroid/widget/ListAdapter;

    move-result-object v5

    invoke-interface {v5, p3}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;

    .line 227
    .local v0, "c":Landroid/database/Cursor;
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getMimeType(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v3

    .line 229
    .local v3, "mimeType":Ljava/lang/String;
    const-string v5, "artist"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26

    .line 233
    const-string v1, "_id"

    .line 235
    .local v1, "columnName":Ljava/lang/String;
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 236
    .local v2, "keyWord":Ljava/lang/String;
    invoke-direct {p0, v0, v3, v2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->launchTrackActivity(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    .end local v1    # "columnName":Ljava/lang/String;
    .end local v2    # "keyWord":Ljava/lang/String;
    :cond_25
    :goto_25
    return-void

    .line 237
    :cond_26
    const-string v5, "album"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 241
    const-string v1, "_id"

    .line 243
    .restart local v1    # "columnName":Ljava/lang/String;
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 244
    .restart local v2    # "keyWord":Ljava/lang/String;
    invoke-direct {p0, v0, v3, v2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->launchTrackActivity(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_25

    .line 246
    .end local v1    # "columnName":Ljava/lang/String;
    .end local v2    # "keyWord":Ljava/lang/String;
    :cond_3c
    if-ltz p3, :cond_25

    const-wide/16 v5, 0x0

    cmp-long v5, p4, v5

    if-ltz v5, :cond_25

    .line 247
    invoke-direct {p0, p4, p5}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->getAllListAndPosition(J)Lcom/samsung/musicplus/util/ListUtils$SongList;

    move-result-object v4

    .line 248
    .local v4, "song":Lcom/samsung/musicplus/util/ListUtils$SongList;
    if-eqz v4, :cond_25

    .line 249
    iget-object v5, v4, Lcom/samsung/musicplus/util/ListUtils$SongList;->list:[J

    iget v6, v4, Lcom/samsung/musicplus/util/ListUtils$SongList;->position:I

    invoke-direct {p0, v5, v6}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->startMusicActivity([JI)V

    goto :goto_25
.end method

.method public onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V
    .registers 5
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
    .line 150
    .local p1, "loader":Landroid/content/Loader;, "Landroid/content/Loader<Landroid/database/Cursor;>;"
    invoke-virtual {p0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->getListView()Landroid/widget/ListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 151
    iget v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mList:I

    invoke-virtual {p1}, Landroid/content/Loader;->getId()I

    move-result v1

    if-ne v0, v1, :cond_3c

    .line 152
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v0, p2}, Landroid/widget/CursorAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    .line 153
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->setMimeTypeIndex(Landroid/database/Cursor;)V

    .line 154
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setListShown(Z)V

    .line 155
    iget-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mAdapter:Landroid/widget/CursorAdapter;

    invoke-virtual {v0}, Landroid/widget/CursorAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_3c

    .line 156
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    :cond_32
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsQueyTextChanged:Z

    if-nez v0, :cond_3d

    .line 157
    const v0, 0x7f0e00a8

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyView(I)V

    .line 163
    :cond_3c
    :goto_3c
    return-void

    .line 159
    :cond_3d
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget v1, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mNoItemTextId:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/fragment/ListFragment;->setEmptyViewTextOnly(Ljava/lang/CharSequence;)V

    goto :goto_3c
.end method

.method public bridge synthetic onLoadFinished(Landroid/content/Loader;Ljava/lang/Object;)V
    .registers 3
    .param p1, "x0"    # Landroid/content/Loader;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 60
    check-cast p2, Landroid/database/Cursor;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->onLoadFinished(Landroid/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onQueryTextChanged(Ljava/lang/String;)V
    .registers 4
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 558
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    .line 559
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->mKey:Ljava/lang/String;

    .line 560
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsQueyTextChanged:Z

    .line 561
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mLoaderHandler:Landroid/os/Handler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 562
    return-void
.end method

.method public onStart()V
    .registers 2

    .prologue
    .line 120
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onStart()V

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsStart:Z

    .line 122
    iget-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsContentChanged:Z

    if-eqz v0, :cond_d

    .line 123
    invoke-direct {p0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->restartLoader()V

    .line 125
    :cond_d
    return-void
.end method

.method public onStop()V
    .registers 2

    .prologue
    .line 129
    invoke-super {p0}, Lcom/samsung/musicplus/widget/fragment/CommonListFragment;->onStop()V

    .line 130
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mIsStart:Z

    .line 131
    return-void
.end method

.method public setSearchView(Landroid/widget/SearchView;)V
    .registers 3
    .param p1, "view"    # Landroid/widget/SearchView;

    .prologue
    .line 566
    iput-object p1, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mSearchView:Landroid/widget/SearchView;

    .line 567
    iget-object v0, p0, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->mQueryText:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/contents/search/QueryBrowserFragment;->setQuery(Landroid/widget/SearchView;Ljava/lang/String;)V

    .line 568
    return-void
.end method
