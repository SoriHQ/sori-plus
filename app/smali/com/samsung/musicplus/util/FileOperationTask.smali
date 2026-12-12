.class public Lcom/samsung/musicplus/util/FileOperationTask;
.super Landroid/os/AsyncTask;
.source "FileOperationTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/util/FileOperationTask$SmartFavoriteTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$AddToFavoriteTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$AddToNowPlayingTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$DeletePlaylistTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$AddToThisPlaylistTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$AddToPlaylistTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$ReorderTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$RemoveTask;,
        Lcom/samsung/musicplus/util/FileOperationTask$DeleteTask;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field private static final CLASSNAME:Ljava/lang/String;

.field private static final MAX_PLAYLIST_COUNT:I = 0x64

.field private static final MAX_PLAYLIST_ITEM:I = 0x3e8

.field private static final REORDER_NAME:Ljava/lang/String; = "Reorder playlist"

.field public static final REORDER_NAME_FOR_SEARCH:Ljava/lang/String; = "\'Reorder playlist\'"

.field private static sContentValuesCache:[Landroid/content/ContentValues;

.field public static sReorderPlayListId:J


# instance fields
.field protected final NO_NEED_TOAST:I

.field protected mActivity:Landroid/app/Activity;

.field protected mContext:Landroid/content/Context;

.field protected mFinish:Z

.field protected mIsSupportDelayedProgress:Z

.field protected mIsSupportProgress:Z

.field protected mLoadingProgress:Landroid/app/ProgressDialog;

.field protected mMessage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 41
    const-class v0, Lcom/samsung/musicplus/util/FileOperationTask;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/FileOperationTask;->CLASSNAME:Ljava/lang/String;

    .line 847
    const/4 v0, 0x0

    sput-object v0, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    .line 930
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/samsung/musicplus/util/FileOperationTask;->sReorderPlayListId:J

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .registers 5
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "finish"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 47
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mFinish:Z

    .line 51
    iput v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->NO_NEED_TOAST:I

    .line 55
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mIsSupportProgress:Z

    .line 57
    iput-boolean v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mIsSupportDelayedProgress:Z

    .line 70
    iput-object p1, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    .line 71
    iput-boolean p2, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mFinish:Z

    .line 72
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mContext:Landroid/content/Context;

    .line 73
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)I
    .registers 2
    .param p0, "x0"    # Landroid/content/Context;

    .prologue
    .line 39
    invoke-static {p0}, Lcom/samsung/musicplus/util/FileOperationTask;->getPlaylistCount(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/util/ArrayList;ZZ)V
    .registers 4
    .param p0, "x0"    # Landroid/content/Context;
    .param p1, "x1"    # Ljava/util/ArrayList;
    .param p2, "x2"    # Z
    .param p3, "x3"    # Z

    .prologue
    .line 39
    invoke-static {p0, p1, p2, p3}, Lcom/samsung/musicplus/util/FileOperationTask;->setFavorites(Landroid/content/Context;Ljava/util/ArrayList;ZZ)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;[J[JZ)I
    .registers 5
    .param p0, "x0"    # Landroid/content/Context;
    .param p1, "x1"    # [J
    .param p2, "x2"    # [J
    .param p3, "x3"    # Z

    .prologue
    .line 39
    invoke-static {p0, p1, p2, p3}, Lcom/samsung/musicplus/util/FileOperationTask;->setSmartFavorites(Landroid/content/Context;[J[JZ)I

    move-result v0

    return v0
.end method

.method public static addToPlaylistInternal(Landroid/content/Context;[JJ)I
    .registers 13
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "ids"    # [J
    .param p2, "playlistid"    # J

    .prologue
    .line 614
    sget-object v6, Lcom/samsung/musicplus/util/FileOperationTask;->CLASSNAME:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "addToPlaylistInternal play list id : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    const/4 v2, 0x0

    .line 616
    .local v2, "numinserted":I
    if-nez p1, :cond_23

    .line 619
    const-string v6, "MusicBase"

    const-string v7, "ListSelection null"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    :cond_22
    return v2

    .line 621
    :cond_23
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 622
    .local v3, "resolver":Landroid/content/ContentResolver;
    invoke-static {p2, p3}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v5

    .line 623
    .local v5, "uri":Landroid/net/Uri;
    array-length v4, p1

    .line 624
    .local v4, "size":I
    invoke-static {p0, p2, p3}, Lcom/samsung/musicplus/util/FileOperationTask;->getPlaylistSongCount(Landroid/content/Context;J)I

    move-result v0

    .line 625
    .local v0, "base":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_31
    if-ge v1, v4, :cond_22

    .line 626
    const/16 v6, 0x3e8

    invoke-static {p1, v1, v6, v0}, Lcom/samsung/musicplus/util/FileOperationTask;->makeInsertItems([JIII)V

    .line 627
    sget-object v6, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    invoke-static {v3, v5, v6}, Lcom/sori/shim/S;->ContentResolver_bulkInsert(Landroid/content/ContentResolver;Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result v6

    add-int/2addr v2, v6

    .line 625
    add-int/lit16 v1, v1, 0x3e8

    goto :goto_31
.end method

.method private clearPlaylist(Landroid/content/Context;J)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "plid"    # J

    .prologue
    const/4 v4, 0x0

    .line 712
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->CLASSNAME:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clearPlaylist play list id : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    invoke-static {p2, p3}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v0

    .line 714
    .local v0, "uri":Landroid/net/Uri;
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v0, v4, v4}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 715
    return-void
.end method

.method private doResult()V
    .registers 6

    .prologue
    .line 126
    iget-object v2, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mMessage:Ljava/lang/String;

    if-eqz v2, :cond_24

    .line 127
    iget-object v2, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mMessage:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 129
    .local v0, "toast":Landroid/widget/Toast;
    invoke-virtual {v0}, Landroid/widget/Toast;->getView()Landroid/view/View;

    move-result-object v2

    const v3, 0x102000b

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 130
    .local v1, "v":Landroid/widget/TextView;
    if-eqz v1, :cond_21

    .line 131
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 133
    :cond_21
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 135
    .end local v0    # "toast":Landroid/widget/Toast;
    .end local v1    # "v":Landroid/widget/TextView;
    :cond_24
    iget-boolean v2, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mIsSupportProgress:Z

    if-eqz v2, :cond_2f

    .line 136
    iget-boolean v2, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mIsSupportDelayedProgress:Z

    if-eqz v2, :cond_39

    .line 137
    invoke-direct {p0}, Lcom/samsung/musicplus/util/FileOperationTask;->hideLoadingDelayed()V

    .line 142
    :cond_2f
    :goto_2f
    iget-boolean v2, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mFinish:Z

    if-eqz v2, :cond_38

    .line 143
    iget-object v2, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->finish()V

    .line 145
    :cond_38
    return-void

    .line 139
    :cond_39
    invoke-virtual {p0}, Lcom/samsung/musicplus/util/FileOperationTask;->hideLoading()V

    goto :goto_2f
.end method

.method private static getCount(Landroid/content/Context;Landroid/net/Uri;)I
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 827
    const/4 v7, 0x0

    .line 828
    .local v7, "count":I
    const/4 v6, 0x0

    .line 830
    .local v6, "c":Landroid/database/Cursor;
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "count(*)"

    aput-object v3, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 834
    if-eqz v6, :cond_23

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 835
    const/4 v0, 0x0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getInt(I)I
    :try_end_22
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_22} :catch_29
    .catchall {:try_start_2 .. :try_end_22} :catchall_48

    move-result v7

    .line 840
    :cond_23
    if-eqz v6, :cond_28

    .line 841
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 844
    :cond_28
    :goto_28
    return v7

    .line 837
    :catch_29
    move-exception v8

    .line 838
    .local v8, "e":Ljava/lang/IllegalStateException;
    :try_start_2a
    sget-object v0, Lcom/samsung/musicplus/util/FileOperationTask;->CLASSNAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCount()--uri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catchall {:try_start_2a .. :try_end_42} :catchall_48

    .line 840
    if-eqz v6, :cond_28

    .line 841
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_28

    .line 840
    .end local v8    # "e":Ljava/lang/IllegalStateException;
    :catchall_48
    move-exception v0

    if-eqz v6, :cond_4e

    .line 841
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_4e
    throw v0
.end method

.method private static getPlaylistCount(Landroid/content/Context;)I
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 810
    sget-object v0, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p0, v0}, Lcom/samsung/musicplus/util/FileOperationTask;->getCount(Landroid/content/Context;Landroid/net/Uri;)I

    move-result v0

    return v0
.end method

.method protected static getPlaylistSongCount(Landroid/content/Context;J)I
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "playlistid"    # J

    .prologue
    .line 816
    invoke-static {p1, p2}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/samsung/musicplus/util/FileOperationTask;->getCount(Landroid/content/Context;Landroid/net/Uri;)I

    move-result v0

    return v0
.end method

.method private hideLoadingDelayed()V
    .registers 5

    .prologue
    .line 113
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/samsung/musicplus/util/FileOperationTask$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/util/FileOperationTask$1;-><init>(Lcom/samsung/musicplus/util/FileOperationTask;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 120
    return-void
.end method

.method private static makeInsertItems([JIII)V
    .registers 9
    .param p0, "ids"    # [J
    .param p1, "offset"    # I
    .param p2, "len"    # I
    .param p3, "base"    # I

    .prologue
    .line 858
    add-int v1, p1, p2

    array-length v2, p0

    if-le v1, v2, :cond_8

    .line 859
    array-length v1, p0

    sub-int p2, v1, p1

    .line 863
    :cond_8
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    if-eqz v1, :cond_11

    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    array-length v1, v1

    if-eq v1, p2, :cond_15

    .line 864
    :cond_11
    new-array v1, p2, [Landroid/content/ContentValues;

    sput-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    .line 867
    :cond_15
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_16
    if-ge v0, p2, :cond_4b

    .line 868
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    aget-object v1, v1, v0

    if-nez v1, :cond_27

    .line 869
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    aput-object v2, v1, v0

    .line 872
    :cond_27
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    aget-object v1, v1, v0

    const-string v2, "play_order"

    add-int v3, p3, p1

    add-int/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 874
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->sContentValuesCache:[Landroid/content/ContentValues;

    aget-object v1, v1, v0

    const-string v2, "audio_id"

    add-int v3, p1, v0

    aget-wide v3, p0, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 867
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 877
    :cond_4b
    return-void
.end method

.method public static moveItem(Landroid/content/Context;Landroid/content/ContentResolver;JII)V
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "res"    # Landroid/content/ContentResolver;
    .param p2, "playlistId"    # J
    .param p4, "from"    # I
    .param p5, "to"    # I

    .prologue
    .line 974
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-wide v1, Lcom/samsung/musicplus/util/FileOperationTask;->sReorderPlayListId:J

    invoke-static {v0, v1, v2, p4, p5}, Lcom/sori/shim/S;->Members_moveItem(Landroid/content/ContentResolver;JII)Z

    .line 977
    return-void
.end method

.method private static setFavorite(Landroid/content/Context;Ljava/lang/String;ZZ)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "favorite"    # Z
    .param p3, "showToast"    # Z

    .prologue
    .line 1005
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1006
    .local v0, "ids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1007
    invoke-static {p0, v0, p2, p3}, Lcom/samsung/musicplus/util/FileOperationTask;->setFavorites(Landroid/content/Context;Ljava/util/ArrayList;ZZ)V

    .line 1008
    return-void
.end method

.method private static setFavorites(Landroid/content/Context;Ljava/util/ArrayList;ZZ)V
    .registers 16
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "favorite"    # Z
    .param p3, "showToast"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;ZZ)V"
        }
    .end annotation

    .prologue
    .local p1, "ids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 1014
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v0

    .line 1016
    .local v0, "favoritePlid":J
    if-nez p1, :cond_10

    .line 1019
    const-string v7, "MusicBase"

    const-string v8, "ListSelection null"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1047
    :cond_f
    :goto_f
    return-void

    .line 1020
    :cond_10
    const-wide/16 v7, -0x1

    cmp-long v7, v0, v7

    if-eqz v7, :cond_f

    .line 1021
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v7

    new-array v3, v7, [J

    .line 1022
    .local v3, "idss":[J
    if-eqz p2, :cond_5b

    .line 1023
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1f
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v2, v7, :cond_35

    .line 1024
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-long v7, v7

    aput-wide v7, v3, v2

    .line 1023
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 1026
    :cond_35
    invoke-static {p0, v3, v0, v1}, Lcom/samsung/musicplus/util/FileOperationTask;->addToPlaylistInternal(Landroid/content/Context;[JJ)I

    .line 1034
    .end local v2    # "i":I
    :goto_38
    if-eqz p3, :cond_f

    .line 1036
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 1037
    .local v6, "size":I
    if-eqz p2, :cond_6e

    .line 1038
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0f0015

    new-array v9, v10, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v11

    invoke-virtual {v7, v8, v6, v9}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1044
    .local v4, "msg":Ljava/lang/String;
    :goto_53
    invoke-static {p0, v4, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/Toast;->show()V

    goto :goto_f

    .line 1028
    .end local v4    # "msg":Ljava/lang/String;
    .end local v6    # "size":I
    :cond_5b
    const-string v7, "audio_id"

    invoke-static {p1, v7}, Lcom/samsung/musicplus/util/UiUtils;->formatSelectionForIds(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1030
    .local v5, "selection":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v7, v8, v5, v9}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_38

    .line 1041
    .end local v5    # "selection":Ljava/lang/String;
    .restart local v6    # "size":I
    :cond_6e
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0f0017

    new-array v9, v10, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v11

    invoke-virtual {v7, v8, v6, v9}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .restart local v4    # "msg":Ljava/lang/String;
    goto :goto_53
.end method

.method private static setSmartFavorites(Landroid/content/Context;[J[JZ)I
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "itmeIds"    # [J
    .param p2, "favoriteSelectionIds"    # [J
    .param p3, "isRemovable"    # Z

    .prologue
    .line 1051
    if-eqz p3, :cond_32

    if-nez p2, :cond_32

    .line 1052
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1053
    .local v1, "ids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    array-length v2, p1

    .line 1054
    .local v2, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_b
    if-ge v0, v2, :cond_1a

    .line 1055
    aget-wide v4, p1, v0

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1054
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 1058
    :cond_1a
    const-string v4, "audio_id"

    invoke-static {v1, v4}, Lcom/samsung/musicplus/util/UiUtils;->formatSelectionForIds(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1060
    .local v3, "selection":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    .line 1064
    .end local v0    # "i":I
    .end local v1    # "ids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v2    # "length":I
    .end local v3    # "selection":Ljava/lang/String;
    :goto_31
    return v4

    :cond_32
    invoke-static {p0}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v4

    invoke-static {p0, p2, v4, v5}, Lcom/samsung/musicplus/util/FileOperationTask;->addToPlaylistInternal(Landroid/content/Context;[JJ)I

    move-result v4

    goto :goto_31
.end method

.method public static toggleFavorites(Landroid/content/Context;Ljava/lang/String;JZZ)Z
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "filePath"    # Ljava/lang/String;
    .param p2, "audioId"    # J
    .param p4, "isAddedFavorite"    # Z
    .param p5, "showToast"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 990
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 991
    .local v0, "id":Ljava/lang/String;
    if-nez p4, :cond_19

    move v1, v2

    :goto_9
    invoke-static {p0, v0, v1, p5}, Lcom/samsung/musicplus/util/FileOperationTask;->setFavorite(Landroid/content/Context;Ljava/lang/String;ZZ)V

    .line 992
    new-instance v1, Landroid/content/Intent;

    const-string v4, "com.samsung.musicplus.favouritechanged"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 993
    if-nez p4, :cond_1b

    :goto_18
    return v2

    :cond_19
    move v1, v3

    .line 991
    goto :goto_9

    :cond_1b
    move v2, v3

    .line 993
    goto :goto_18
.end method


# virtual methods
.method protected deletePlaylists(Landroid/content/Context;[J)I
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "list"    # [J

    .prologue
    .line 694
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 695
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_8
    array-length v2, p2

    if-ge v0, v2, :cond_26

    .line 697
    aget-wide v2, p2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gez v2, :cond_16

    .line 695
    :cond_13
    :goto_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 700
    :cond_16
    aget-wide v2, p2, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 701
    array-length v2, p2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_13

    .line 702
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13

    .line 705
    :cond_26
    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 706
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_id IN "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 708
    array-length v2, p2

    return v2
.end method

.method protected deleteTracks(Landroid/content/Context;[J)I
    .registers 19
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "list"    # [J

    .prologue
    .line 880
    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v5, "_id"

    aput-object v5, v3, v2

    const/4 v2, 0x1

    const-string v5, "_data"

    aput-object v5, v3, v2

    const/4 v2, 0x2

    const-string v5, "album_id"

    aput-object v5, v3, v2

    .line 885
    .local v3, "cols":[Ljava/lang/String;
    const-string v2, "_id"

    move-object/from16 v0, p2

    invoke-static {v2, v0}, Lcom/samsung/musicplus/util/UiUtils;->convertAudioIdsToSelection(Ljava/lang/String;[J)Ljava/lang/String;

    move-result-object v4

    .line 886
    .local v4, "where":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 887
    .local v1, "resolver":Landroid/content/ContentResolver;
    sget-object v2, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 889
    .local v9, "c":Landroid/database/Cursor;
    if-eqz v9, :cond_92

    .line 890
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    .line 891
    :goto_2b
    invoke-interface {v9}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_45

    .line 893
    const/4 v2, 0x0

    invoke-interface {v9, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 894
    .local v12, "id":J
    invoke-static {v12, v13}, Lcom/samsung/musicplus/util/ServiceUtils;->removeTrack(J)I

    .line 897
    const/4 v2, 0x2

    invoke-interface {v9, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 898
    .local v7, "artIndex":J
    invoke-static {v7, v8}, Lcom/samsung/musicplus/util/AlbumArtUtils;->removeCache(J)V

    .line 899
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_2b

    .line 902
    .end local v7    # "artIndex":J
    .end local v12    # "id":J
    :cond_45
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v5, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v15, 0x0

    invoke-static {v2, v5, v6, v15}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 906
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    .line 907
    :goto_56
    invoke-interface {v9}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_8f

    .line 908
    const/4 v2, 0x1

    invoke-interface {v9, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 909
    .local v14, "name":Ljava/lang/String;
    if-eqz v14, :cond_86

    .line 910
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 912
    .local v11, "f":Ljava/io/File;
    :try_start_68
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_86

    .line 916
    sget-object v2, Lcom/samsung/musicplus/util/FileOperationTask;->CLASSNAME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to delete file "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_86
    .catch Ljava/lang/SecurityException; {:try_start_68 .. :try_end_86} :catch_8a

    .line 922
    .end local v11    # "f":Ljava/io/File;
    :cond_86
    :goto_86
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_56

    .line 918
    .restart local v11    # "f":Ljava/io/File;
    :catch_8a
    move-exception v10

    .line 919
    .local v10, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v10}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_86

    .line 924
    .end local v10    # "ex":Ljava/lang/SecurityException;
    .end local v11    # "f":Ljava/io/File;
    .end local v14    # "name":Ljava/lang/String;
    :cond_8f
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 926
    :cond_92
    move-object/from16 v0, p2

    array-length v2, v0

    return v2
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;
    .registers 3
    .param p1, "arg0"    # [Ljava/lang/Void;

    .prologue
    .line 85
    const/4 v0, 0x0

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 39
    check-cast p1, [Ljava/lang/Void;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/util/FileOperationTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public hideLoading()V
    .registers 2

    .prologue
    .line 103
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 105
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_19

    .line 106
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 108
    :cond_19
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 110
    :cond_1c
    return-void
.end method

.method protected makeReorderPlayListItem(Landroid/content/Context;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v9, 0x1

    const/4 v4, 0x0

    const/4 v8, 0x0

    .line 939
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 940
    .local v0, "cr":Landroid/content/ContentResolver;
    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "count(*)"

    aput-object v3, v2, v8

    const-string v3, "name=\'Reorder playlist\'"

    move-object v5, v4

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 943
    .local v6, "c":Landroid/database/Cursor;
    if-eqz v6, :cond_51

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface {v6, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-nez v1, :cond_51

    .line 944
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->CLASSNAME:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onTabChanged & Playlist but there are no quick list. So make it. the number of Quick list : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v6, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 949
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7, v9}, Landroid/content/ContentValues;-><init>(I)V

    .line 950
    .local v7, "value":Landroid/content/ContentValues;
    const-string v1, "name"

    const-string v2, "Reorder playlist"

    invoke-virtual {v7, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 951
    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, v1, v7}, Lcom/sori/shim/S;->ContentResolver_insert(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 953
    .end local v7    # "value":Landroid/content/ContentValues;
    :cond_51
    if-eqz v6, :cond_56

    .line 954
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 956
    :cond_56
    sget-object v1, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "_id"

    aput-object v3, v2, v8

    const-string v3, "name=\'Reorder playlist\'"

    move-object v5, v4

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 959
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 960
    invoke-interface {v6, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    sput-wide v1, Lcom/samsung/musicplus/util/FileOperationTask;->sReorderPlayListId:J

    .line 961
    sget-object v1, Lcom/samsung/musicplus/util/FileOperationTask;->CLASSNAME:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "   sReorderPlayListId List\'s playlist ID : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-wide v3, Lcom/samsung/musicplus/util/FileOperationTask;->sReorderPlayListId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 963
    :cond_8b
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 965
    sget-wide v1, Lcom/samsung/musicplus/util/FileOperationTask;->sReorderPlayListId:J

    invoke-direct {p0, p1, v1, v2}, Lcom/samsung/musicplus/util/FileOperationTask;->clearPlaylist(Landroid/content/Context;J)V

    .line 966
    return-void
.end method

.method protected final movePlayList(Landroid/content/Context;JJ)[J
    .registers 28
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "from"    # J
    .param p4, "to"    # J

    .prologue
    .line 634
    const-wide/16 v4, -0x1

    cmp-long v4, p2, v4

    if-nez v4, :cond_9

    .line 636
    const/16 v20, 0x0

    .line 690
    :goto_8
    return-object v20

    .line 640
    :cond_9
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "_id"

    aput-object v8, v6, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "_id"

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 645
    .local v11, "audioCursor":Landroid/database/Cursor;
    if-nez v11, :cond_24

    .line 646
    const/16 v20, 0x0

    goto :goto_8

    .line 649
    :cond_24
    invoke-interface {v11}, Landroid/database/Cursor;->getCount()I

    move-result v17

    .line 650
    .local v17, "numTotalAudio":I
    move/from16 v0, v17

    new-array v10, v0, [J

    .line 651
    .local v10, "arrTotalAudio":[J
    const/4 v14, 0x0

    .line 652
    .local v14, "cur":I
    :goto_2d
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 653
    add-int/lit8 v15, v14, 0x1

    .end local v14    # "cur":I
    .local v15, "cur":I
    const/4 v4, 0x0

    invoke-interface {v11, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    aput-wide v4, v10, v14

    move v14, v15

    .end local v15    # "cur":I
    .restart local v14    # "cur":I
    goto :goto_2d

    .line 655
    :cond_3e
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 658
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static/range {p2 .. p3}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "audio_id"

    aput-object v8, v6, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "play_order"

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v18

    .line 663
    .local v18, "playlistCursor":Landroid/database/Cursor;
    if-nez v18, :cond_5e

    .line 664
    const/16 v20, 0x0

    goto :goto_8

    .line 667
    :cond_5e
    const/4 v14, 0x0

    .line 668
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->getCount()I

    move-result v4

    new-array v0, v4, [J

    move-object/from16 v21, v0

    .line 670
    .local v21, "tempList":[J
    :cond_67
    :goto_67
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_80

    .line 671
    const/4 v4, 0x0

    move-object/from16 v0, v18

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 672
    .local v12, "audioID":J
    invoke-static {v10, v12, v13}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v19

    .line 673
    .local v19, "result":I
    if-ltz v19, :cond_67

    .line 675
    add-int/lit8 v15, v14, 0x1

    .end local v14    # "cur":I
    .restart local v15    # "cur":I
    aput-wide v12, v21, v14

    move v14, v15

    .end local v15    # "cur":I
    .restart local v14    # "cur":I
    goto :goto_67

    .line 678
    .end local v12    # "audioID":J
    .end local v19    # "result":I
    :cond_80
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    .line 681
    new-array v0, v14, [J

    move-object/from16 v20, v0

    .line 682
    .local v20, "resultList":[J
    const/16 v16, 0x0

    .local v16, "i":I
    :goto_89
    move/from16 v0, v16

    if-ge v0, v14, :cond_94

    .line 683
    aget-wide v4, v21, v16

    aput-wide v4, v20, v16

    .line 682
    add-int/lit8 v16, v16, 0x1

    goto :goto_89

    .line 687
    :cond_94
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p4

    invoke-direct {v0, v1, v2, v3}, Lcom/samsung/musicplus/util/FileOperationTask;->clearPlaylist(Landroid/content/Context;J)V

    .line 688
    move-object/from16 v0, p1

    move-object/from16 v1, v20

    move-wide/from16 v2, p4

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/util/FileOperationTask;->addToPlaylistInternal(Landroid/content/Context;[JJ)I

    goto/16 :goto_8
.end method

.method protected onPostExecute(Ljava/lang/Integer;)V
    .registers 2
    .param p1, "result"    # Ljava/lang/Integer;

    .prologue
    .line 90
    invoke-direct {p0}, Lcom/samsung/musicplus/util/FileOperationTask;->doResult()V

    .line 91
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 39
    check-cast p1, Ljava/lang/Integer;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/util/FileOperationTask;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method

.method protected onPreExecute()V
    .registers 3

    .prologue
    .line 77
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mIsSupportProgress:Z

    if-eqz v0, :cond_10

    .line 78
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mActivity:Landroid/app/Activity;

    const v1, 0x7f0e0076

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/util/FileOperationTask;->showLoading(Landroid/app/Activity;I)V

    .line 80
    :cond_10
    return-void
.end method

.method protected removePlayListItem(Landroid/content/Context;J[J[J)I
    .registers 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "plid"    # J
    .param p4, "audioIds"    # [J
    .param p5, "positions"    # [J

    .prologue
    .line 730
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "("

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 731
    .local v3, "sb":Ljava/lang/StringBuilder;
    array-length v2, p4

    .line 732
    .local v2, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    if-ge v1, v2, :cond_1d

    .line 733
    aget-wide v6, p4, v1

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 734
    array-length v6, p4

    add-int/lit8 v6, v6, -0x1

    if-ge v1, v6, :cond_1a

    .line 735
    const-string v6, ","

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 732
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 738
    :cond_1d
    const-string v6, ")"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 739
    const-wide/16 v6, -0xb

    cmp-long v6, p2, v6

    if-nez v6, :cond_51

    .line 745
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-static {p1}, Lcom/samsung/musicplus/util/UiUtils;->getFavorietListId(Landroid/content/Context;)J

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "_id IN "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v6, v7, v8, v9}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 806
    :goto_4f
    array-length v6, p4

    return v6

    .line 749
    :cond_51
    const-wide/16 v6, -0xc

    cmp-long v6, p2, v6

    if-nez v6, :cond_93

    .line 754
    sget-object v4, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    .line 755
    .local v4, "uri":Landroid/net/Uri;
    new-instance v5, Landroid/content/ContentValues;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/content/ContentValues;-><init>(I)V

    .line 756
    .local v5, "values":Landroid/content/ContentValues;
    const-string v6, "most_played"

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 757
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_id IN "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v6, v4, v5, v7, v8}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 759
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    goto :goto_4f

    .line 761
    .end local v4    # "uri":Landroid/net/Uri;
    .end local v5    # "values":Landroid/content/ContentValues;
    :cond_93
    const-wide/16 v6, -0xd

    cmp-long v6, p2, v6

    if-nez v6, :cond_d6

    .line 766
    sget-object v4, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    .line 767
    .restart local v4    # "uri":Landroid/net/Uri;
    new-instance v5, Landroid/content/ContentValues;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/content/ContentValues;-><init>(I)V

    .line 768
    .restart local v5    # "values":Landroid/content/ContentValues;
    const-string v6, "recently_played"

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 769
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_id IN "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v6, v4, v5, v7, v8}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 771
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    goto/16 :goto_4f

    .line 773
    .end local v4    # "uri":Landroid/net/Uri;
    .end local v5    # "values":Landroid/content/ContentValues;
    :cond_d6
    const-wide/16 v6, -0xe

    cmp-long v6, p2, v6

    if-nez v6, :cond_119

    .line 778
    sget-object v4, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    .line 779
    .restart local v4    # "uri":Landroid/net/Uri;
    new-instance v5, Landroid/content/ContentValues;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/content/ContentValues;-><init>(I)V

    .line 780
    .restart local v5    # "values":Landroid/content/ContentValues;
    const-string v6, "recently_added_remove_flag"

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 781
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_id IN "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v6, v4, v5, v7, v8}, Lcom/sori/shim/S;->ContentResolver_update(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 783
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Lcom/samsung/musicplus/util/ListUtils;->PLAYLISTS_EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    goto/16 :goto_4f

    .line 787
    .end local v4    # "uri":Landroid/net/Uri;
    .end local v5    # "values":Landroid/content/ContentValues;
    :cond_119
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/samsung/musicplus/util/ListUtils;->getPlaylistMembersContentUri(J)Landroid/net/Uri;

    move-result-object v4

    .line 788
    .restart local v4    # "uri":Landroid/net/Uri;
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 789
    .local v0, "cr":Landroid/content/ContentResolver;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "_id IN "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v0, v4, v6, v7}, Lcom/sori/shim/S;->ContentResolver_delete(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto/16 :goto_4f
.end method

.method public showLoading(Landroid/app/Activity;I)V
    .registers 5
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "resId"    # I

    .prologue
    .line 94
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    if-nez v0, :cond_1a

    .line 95
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    .line 96
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {p1, p2}, Landroid/app/Activity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 97
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 99
    :cond_1a
    iget-object v0, p0, Lcom/samsung/musicplus/util/FileOperationTask;->mLoadingProgress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 100
    return-void
.end method
