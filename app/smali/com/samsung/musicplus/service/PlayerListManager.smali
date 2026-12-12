.class public Lcom/samsung/musicplus/service/PlayerListManager;
.super Ljava/lang/Object;
.source "PlayerListManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;,
        Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;,
        Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;
    }
.end annotation


# static fields
.field public static final FIRST:I = 0x1

.field private static final HEX_DIGITS:[C

.field public static final LAST:I = 0x4

.field public static final NEXT:I = 0x3

.field public static final NOW:I = 0x2

.field static final REPEAT_ALL:I = 0x2

.field static final REPEAT_OFF:I = 0x0

.field static final REPEAT_ONE:I = 0x1

.field static final SHUFFLE_NONE:I = 0x0

.field static final SHUFFLE_NORMAL:I = 0x1

.field private static final TAG:Ljava/lang/String; = "MusicListManager"


# instance fields
.field private mBaseUri:Landroid/net/Uri;

.field private final mContext:Landroid/content/Context;

.field private mFirstIndex:I

.field private mIsRegistered:Z

.field private mKeyWord:Ljava/lang/String;

.field private mListType:I

.field private mListener:Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;

.field private mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

.field private final mNonShuffleList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mObserver:Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;

.field private mPlayList:[J

.field private mPlayListLength:I

.field private mPlayPos:I

.field private mRepeatMode:I

.field private final mShuffleList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mShuffleMode:I

.field private mShufflePlayPos:I

.field private mThread:Landroid/os/HandlerThread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 229
    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_a

    sput-object v0, Lcom/samsung/musicplus/service/PlayerListManager;->HEX_DIGITS:[C

    return-void

    :array_a
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    const/4 v0, -0x1

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 77
    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    .line 86
    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    .line 100
    iput v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mRepeatMode:I

    .line 105
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mIsRegistered:Z

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mNonShuffleList:Ljava/util/ArrayList;

    .line 569
    iput v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    .line 151
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    .line 155
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "PlayerListManager content observer"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mThread:Landroid/os/HandlerThread;

    .line 156
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/service/PlayerListManager;)Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerListManager;

    .prologue
    .line 47
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListener:Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;

    return-object v0
.end method

.method private addToList([JI)V
    .registers 11
    .param p1, "list"    # [J
    .param p2, "position"    # I

    .prologue
    const/4 v7, 0x0

    .line 1420
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-nez v3, :cond_14

    .line 1421
    const-string v3, "MusicListManager"

    const-string v4, "mPlayList is null"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1424
    const v3, 0x20001

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4, p1, p2}, Lcom/samsung/musicplus/service/PlayerListManager;->setList(ILjava/lang/String;[JI)V

    .line 1458
    :cond_13
    :goto_13
    return-void

    .line 1427
    :cond_14
    array-length v0, p1

    .line 1428
    .local v0, "addlen":I
    if-gez p2, :cond_1a

    .line 1429
    iput v7, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 1430
    const/4 p2, 0x0

    .line 1432
    :cond_1a
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/2addr v3, v0

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/service/PlayerListManager;->ensurePlayListCapacity(I)V

    .line 1433
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-le p2, v3, :cond_26

    .line 1434
    iget p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 1438
    :cond_26
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    sub-int/2addr v3, p2

    add-int/lit8 v2, v3, -0x1

    .line 1439
    .local v2, "tailsize":I
    move v1, v2

    .local v1, "i":I
    :goto_2c
    if-ltz v1, :cond_3e

    .line 1440
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int v4, p2, v1

    add-int/2addr v4, v0

    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int v6, p2, v1

    aget-wide v5, v5, v6

    aput-wide v5, v3, v4

    .line 1439
    add-int/lit8 v1, v1, -0x1

    goto :goto_2c

    .line 1444
    :cond_3e
    const/4 v1, 0x0

    :goto_3f
    if-ge v1, v0, :cond_4c

    .line 1445
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int v4, p2, v1

    aget-wide v5, p1, v1

    aput-wide v5, v3, v4

    .line 1444
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    .line 1447
    :cond_4c
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 1450
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-lt v3, p2, :cond_5a

    .line 1451
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1454
    :cond_5a
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_13

    .line 1456
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-direct {p0, v3, v7}, Lcom/samsung/musicplus/service/PlayerListManager;->createShuffleIndex(IZ)V

    goto :goto_13
.end method

.method private appendWithBaseUri(J)Landroid/net/Uri;
    .registers 6
    .param p1, "audioId"    # J

    .prologue
    .line 766
    const/4 v0, 0x0

    .line 767
    .local v0, "uri":Landroid/net/Uri;
    const-wide/16 v1, -0x1

    cmp-long v1, p1, v1

    if-lez v1, :cond_f

    .line 768
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentBaseUri()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 770
    :cond_f
    return-object v0
.end method

.method private calculateNextPosition()Z
    .registers 7

    .prologue
    const v5, 0x20004

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 795
    sget-boolean v2, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PLAYLIST_REPEAT_US_ATT_FEATURE:Z

    if-eqz v2, :cond_54

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    invoke-static {v2}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v2

    if-ne v2, v5, :cond_54

    .line 797
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ATT_10776 calculateNextPosition() mPlayPos="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mFirstIndex="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mPlayListLength="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 v3, v3, -0x1

    if-le v2, v3, :cond_54

    .line 800
    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    .line 801
    const-string v2, "MusicListManager"

    const-string v3, "ATT_10776 calculateNextPosition() mPlayListLength had been changed reset first index to 0"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    :cond_54
    sget-boolean v2, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PLAYLIST_REPEAT_US_ATT_FEATURE:Z

    if-eqz v2, :cond_94

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    invoke-static {v2}, Lcom/samsung/musicplus/util/ListUtils;->getPreDefinedList(I)I

    move-result v2

    if-ne v2, v5, :cond_94

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    if-lez v2, :cond_94

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-nez v2, :cond_94

    .line 809
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mRepeatMode:I

    if-nez v2, :cond_7c

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    add-int/lit8 v3, v3, -0x1

    if-ne v2, v3, :cond_7c

    .line 810
    const-string v1, "MusicListManager"

    const-string v2, "ATT_10776 calculateNextPosition() : REPEAT_OFF, last song was played, so stop."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 834
    :goto_7b
    return v0

    .line 813
    :cond_7c
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mRepeatMode:I

    if-ne v0, v1, :cond_89

    .line 815
    const-string v0, "MusicListManager"

    const-string v2, "calculateNextPosition() : REPEAT_ONE, current song is played again."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_87
    move v0, v1

    .line 834
    goto :goto_7b

    .line 817
    :cond_89
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    invoke-direct {p0, v0, v2, v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getNextPosition(IIZ)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    goto :goto_87

    .line 822
    :cond_94
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mRepeatMode:I

    if-nez v2, :cond_bc

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-nez v2, :cond_a4

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 v3, v3, -0x1

    if-eq v2, v3, :cond_b4

    :cond_a4
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-ne v2, v1, :cond_bc

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ne v2, v3, :cond_bc

    .line 825
    :cond_b4
    const-string v1, "MusicListManager"

    const-string v2, "calculateNextPosition() : REPEAT_OFF, last song was played, so stop."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7b

    .line 827
    :cond_bc
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mRepeatMode:I

    if-ne v0, v1, :cond_c8

    .line 829
    const-string v0, "MusicListManager"

    const-string v2, "calculateNextPosition() : REPEAT_ONE, current song is played again."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_87

    .line 831
    :cond_c8
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    invoke-direct {p0, v0, v2, v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getNextPosition(IIZ)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    goto :goto_87
.end method

.method private changeBaseUri(Landroid/net/Uri;)V
    .registers 2
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 294
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->registerContentObserver(Landroid/net/Uri;)V

    .line 295
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mBaseUri:Landroid/net/Uri;

    .line 296
    return-void
.end method

.method private createShuffleIndex(IZ)V
    .registers 11
    .param p1, "position"    # I
    .param p2, "rearrange"    # Z

    .prologue
    .line 594
    monitor-enter p0

    .line 595
    :try_start_1
    const-string v5, "MusicListManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "createShuffleIndex start position:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", rearrange="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v5, :cond_2b

    iget v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-gtz v5, :cond_2d

    .line 597
    :cond_2b
    monitor-exit p0

    .line 644
    :goto_2c
    return-void

    .line 600
    :cond_2d
    const/4 v3, -0x1

    .line 601
    .local v3, "remainCount":I
    const/4 v2, -0x1

    .line 603
    .local v2, "randomIndex":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 604
    .local v4, "tempList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_35
    iget v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-ge v0, v5, :cond_43

    .line 605
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 604
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    .line 607
    :cond_43
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mNonShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 608
    const/4 v5, 0x0

    iput v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    .line 609
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 610
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 614
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    iget v6, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 620
    iget v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-ltz v5, :cond_6b

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget v6, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    add-int/lit8 v6, v6, 0x1

    if-ge v5, v6, :cond_98

    .line 621
    :cond_6b
    const-string v5, "MusicListManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "failed to createShuffleIndex - tempList.size: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " mPlayPos: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 623
    monitor-exit p0

    goto :goto_2c

    .line 643
    .end local v0    # "i":I
    .end local v2    # "randomIndex":I
    .end local v3    # "remainCount":I
    .end local v4    # "tempList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :catchall_95
    move-exception v5

    monitor-exit p0
    :try_end_97
    .catchall {:try_start_1 .. :try_end_97} :catchall_95

    throw v5

    .line 625
    .restart local v0    # "i":I
    .restart local v2    # "randomIndex":I
    .restart local v3    # "remainCount":I
    .restart local v4    # "tempList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :cond_98
    :try_start_98
    iget v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 627
    new-instance v1, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-direct {v1, v5, v6}, Ljava/util/Random;-><init>(J)V

    .line 628
    .local v1, "rand":Ljava/util/Random;
    const/4 v0, 0x1

    :goto_a7
    iget v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-ge v0, v5, :cond_d8

    .line 629
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_c3

    .line 630
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 631
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 628
    :goto_c0
    add-int/lit8 v0, v0, 0x1

    goto :goto_a7

    .line 633
    :cond_c3
    iget v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    sub-int v3, v5, v0

    .line 634
    invoke-virtual {v1, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 635
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 639
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_c0

    .line 642
    :cond_d8
    const-string v5, "MusicListManager"

    const-string v6, "createShuffleIndex end"

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    monitor-exit p0
    :try_end_e0
    .catchall {:try_start_98 .. :try_end_e0} :catchall_95

    goto/16 :goto_2c
.end method

.method private ensurePlayListCapacity(I)V
    .registers 6
    .param p1, "size"    # I

    .prologue
    const/4 v3, 0x0

    .line 1461
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    array-length v1, v1

    if-le p1, v1, :cond_1c

    .line 1465
    :cond_a
    mul-int/lit8 v1, p1, 0x2

    new-array v0, v1, [J

    .line 1466
    .local v0, "newlist":[J
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v1, :cond_1a

    .line 1467
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    array-length v2, v2

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1470
    :cond_1a
    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    .line 1474
    .end local v0    # "newlist":[J
    :cond_1c
    return-void
.end method

.method private getNextPosition(IIZ)I
    .registers 6
    .param p1, "position"    # I
    .param p2, "shufflePosition"    # I
    .param p3, "updateShuffle"    # Z

    .prologue
    .line 681
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2e

    .line 682
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge p2, v0, :cond_2a

    .line 683
    add-int/lit8 p2, p2, 0x1

    .line 687
    :goto_11
    if-eqz p3, :cond_15

    .line 688
    iput p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    .line 691
    :cond_15
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2c

    .line 692
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 703
    :goto_29
    return p1

    .line 685
    :cond_2a
    const/4 p2, 0x0

    goto :goto_11

    .line 694
    :cond_2c
    const/4 p1, 0x0

    goto :goto_29

    .line 697
    :cond_2e
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_37

    .line 698
    add-int/lit8 p1, p1, 0x1

    goto :goto_29

    .line 700
    :cond_37
    const/4 p1, 0x0

    goto :goto_29
.end method

.method private getPrevPosition(IIZ)I
    .registers 6
    .param p1, "position"    # I
    .param p2, "shufflePosition"    # I
    .param p3, "updateShuffle"    # Z

    .prologue
    .line 707
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2d

    .line 708
    if-lez p2, :cond_22

    .line 709
    add-int/lit8 p2, p2, -0x1

    .line 713
    :goto_9
    if-eqz p3, :cond_d

    .line 714
    iput p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    .line 717
    :cond_d
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2b

    .line 718
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 729
    :goto_21
    return p1

    .line 711
    :cond_22
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 p2, v0, -0x1

    goto :goto_9

    .line 720
    :cond_2b
    const/4 p1, 0x0

    goto :goto_21

    .line 723
    :cond_2d
    if-lez p1, :cond_32

    .line 724
    add-int/lit8 p1, p1, -0x1

    goto :goto_21

    .line 726
    :cond_32
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 p1, v0, -0x1

    goto :goto_21
.end method

.method private getRealCursorIndex(Landroid/content/ContentResolver;[J)[J
    .registers 15
    .param p1, "cr"    # Landroid/content/ContentResolver;
    .param p2, "list"    # [J

    .prologue
    const/4 v9, 0x0

    .line 527
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 528
    .local v11, "where":Ljava/lang/StringBuilder;
    const-string v0, "_id IN ("

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 529
    array-length v10, p2

    .line 530
    .local v10, "size":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_d
    if-ge v8, v10, :cond_20

    .line 531
    aget-wide v0, p2, v8

    invoke-virtual {v11, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 532
    add-int/lit8 v0, v10, -0x1

    if-ge v8, v0, :cond_1d

    .line 533
    const-string v0, ","

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    :cond_1d
    add-int/lit8 v8, v8, 0x1

    goto :goto_d

    .line 536
    :cond_20
    const-string v0, ")"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 542
    const/4 v6, 0x0

    .line 544
    .local v6, "c":Landroid/database/Cursor;
    :try_start_26
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentBaseUri()Landroid/net/Uri;

    move-result-object v1

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "_id"

    aput-object v3, v2, v0

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "_id"

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 548
    if-eqz v6, :cond_67

    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 549
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v10

    .line 551
    new-array v9, v10, [J

    .line 553
    .local v9, "index":[J
    const-string v0, "_id"

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 555
    .local v7, "colidx":I
    const/4 v8, 0x0

    :goto_53
    if-ge v8, v10, :cond_61

    .line 556
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    aput-wide v0, v9, v8

    .line 557
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_5e
    .catchall {:try_start_26 .. :try_end_5e} :catchall_6d

    .line 555
    add-int/lit8 v8, v8, 0x1

    goto :goto_53

    .line 562
    :cond_61
    if-eqz v6, :cond_66

    .line 563
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 566
    .end local v7    # "colidx":I
    .end local v9    # "index":[J
    :cond_66
    :goto_66
    return-object v9

    .line 562
    :cond_67
    if-eqz v6, :cond_66

    .line 563
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_66

    .line 562
    :catchall_6d
    move-exception v0

    if-eqz v6, :cond_73

    .line 563
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_73
    throw v0
.end method

.method private registerContentObserver(Landroid/net/Uri;)V
    .registers 5
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 299
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->unregisterContentObserver()V

    .line 300
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mObserver:Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 301
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mIsRegistered:Z

    .line 302
    return-void
.end method

.method private reloadQueue(Ljava/lang/String;)V
    .registers 11
    .param p1, "q"    # Ljava/lang/String;

    .prologue
    .line 191
    if-eqz p1, :cond_40

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    .line 192
    .local v4, "qlen":I
    :goto_6
    const/4 v6, 0x1

    if-le v4, v6, :cond_63

    .line 193
    const-string v6, "MusicListManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "loaded queue: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    const/4 v3, 0x0

    .line 195
    .local v3, "plen":I
    const/4 v2, 0x0

    .line 196
    .local v2, "n":I
    const/4 v5, 0x0

    .line 197
    .local v5, "shift":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_25
    if-ge v1, v4, :cond_61

    .line 198
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 199
    .local v0, "c":C
    const/16 v6, 0x3b

    if-ne v0, v6, :cond_42

    .line 200
    add-int/lit8 v6, v3, 0x1

    invoke-direct {p0, v6}, Lcom/samsung/musicplus/service/PlayerListManager;->ensurePlayListCapacity(I)V

    .line 201
    iget-object v6, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    int-to-long v7, v2

    aput-wide v7, v6, v3

    .line 202
    add-int/lit8 v3, v3, 0x1

    .line 203
    const/4 v2, 0x0

    .line 204
    const/4 v5, 0x0

    .line 197
    :goto_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    .line 191
    .end local v0    # "c":C
    .end local v1    # "i":I
    .end local v2    # "n":I
    .end local v3    # "plen":I
    .end local v4    # "qlen":I
    .end local v5    # "shift":I
    :cond_40
    const/4 v4, 0x0

    goto :goto_6

    .line 206
    .restart local v0    # "c":C
    .restart local v1    # "i":I
    .restart local v2    # "n":I
    .restart local v3    # "plen":I
    .restart local v4    # "qlen":I
    .restart local v5    # "shift":I
    :cond_42
    const/16 v6, 0x30

    if-lt v0, v6, :cond_51

    const/16 v6, 0x39

    if-gt v0, v6, :cond_51

    .line 207
    add-int/lit8 v6, v0, -0x30

    shl-int/2addr v6, v5

    add-int/2addr v2, v6

    .line 215
    :goto_4e
    add-int/lit8 v5, v5, 0x4

    goto :goto_3d

    .line 208
    :cond_51
    const/16 v6, 0x61

    if-lt v0, v6, :cond_60

    const/16 v6, 0x66

    if-gt v0, v6, :cond_60

    .line 209
    add-int/lit8 v6, v0, 0xa

    add-int/lit8 v6, v6, -0x61

    shl-int/2addr v6, v5

    add-int/2addr v2, v6

    goto :goto_4e

    .line 212
    :cond_60
    const/4 v3, 0x0

    .line 218
    .end local v0    # "c":C
    :cond_61
    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 220
    .end local v1    # "i":I
    .end local v2    # "n":I
    .end local v3    # "plen":I
    .end local v5    # "shift":I
    :cond_63
    return-void
.end method

.method private removeDeletedItemsInDb([J[J)I
    .registers 11
    .param p1, "prevList"    # [J
    .param p2, "realList"    # [J

    .prologue
    .line 514
    const/4 v2, 0x0

    .line 515
    .local v2, "removed":I
    array-length v5, p1

    add-int/lit8 v1, v5, -0x1

    .local v1, "i":I
    :goto_4
    if-ltz v1, :cond_2e

    .line 516
    aget-wide v3, p1, v1

    .line 517
    .local v3, "trackid":J
    invoke-static {p2, v3, v4}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v0

    .line 518
    .local v0, "crsridx":I
    if-gez v0, :cond_2b

    .line 519
    const-string v5, "MusicNowPlaying"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "item no longer exists in db: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    invoke-virtual {p0, v3, v4}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTrack(J)I

    move-result v5

    add-int/2addr v2, v5

    .line 515
    :cond_2b
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 523
    .end local v0    # "crsridx":I
    .end local v3    # "trackid":J
    :cond_2e
    return v2
.end method

.method private removeTracksPosition(I)V
    .registers 10
    .param p1, "position"    # I

    .prologue
    const/4 v7, 0x1

    .line 1310
    monitor-enter p0

    .line 1311
    :try_start_2
    const-string v3, "MusicListManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "removeTracksInternal position : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    if-gez p1, :cond_1d

    .line 1313
    const/4 p1, 0x0

    .line 1315
    :cond_1d
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt p1, v3, :cond_25

    .line 1316
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 p1, v3, -0x1

    .line 1319
    :cond_25
    const/4 v0, 0x0

    .line 1320
    .local v0, "gotonext":Z
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-ne v3, p1, :cond_4f

    .line 1323
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1324
    const/4 v0, 0x1

    .line 1329
    :cond_2d
    :goto_2d
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    if-le v3, p1, :cond_37

    .line 1333
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    .line 1336
    :cond_37
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    sub-int/2addr v3, p1

    add-int/lit8 v2, v3, -0x1

    .line 1337
    .local v2, "num":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3d
    if-ge v1, v2, :cond_5d

    .line 1338
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int v4, p1, v1

    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int/lit8 v6, p1, 0x1

    add-int/2addr v6, v1

    aget-wide v5, v5, v6

    aput-wide v5, v3, v4

    .line 1337
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    .line 1325
    .end local v1    # "i":I
    .end local v2    # "num":I
    :cond_4f
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-le v3, p1, :cond_2d

    .line 1326
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    goto :goto_2d

    .line 1361
    .end local v0    # "gotonext":Z
    :catchall_5a
    move-exception v3

    monitor-exit p0
    :try_end_5c
    .catchall {:try_start_2 .. :try_end_5c} :catchall_5a

    throw v3

    .line 1340
    .restart local v0    # "gotonext":Z
    .restart local v1    # "i":I
    .restart local v2    # "num":I
    :cond_5d
    :try_start_5d
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 1342
    if-eqz v0, :cond_73

    .line 1343
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-nez v3, :cond_75

    .line 1344
    const/4 v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1345
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-ne v3, v7, :cond_73

    .line 1348
    const/4 v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    .line 1361
    :cond_73
    :goto_73
    monitor-exit p0

    .line 1362
    return-void

    .line 1351
    :cond_75
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt v3, v4, :cond_73

    .line 1352
    const/4 v3, 0x0

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1353
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-ne v3, v7, :cond_73

    .line 1356
    const/4 v3, 0x0

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I
    :try_end_85
    .catchall {:try_start_5d .. :try_end_85} :catchall_5a

    goto :goto_73
.end method

.method private setList(Landroid/net/Uri;ILjava/lang/String;[JI)V
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "listType"    # I
    .param p3, "keyWord"    # Ljava/lang/String;
    .param p4, "list"    # [J
    .param p5, "position"    # I

    .prologue
    .line 326
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setList() uri : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " listType : 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " keyWord: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    if-nez p1, :cond_35

    .line 340
    :goto_34
    return-void

    .line 332
    :cond_35
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentBaseUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    .line 333
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->changeBaseUri(Landroid/net/Uri;)V

    .line 336
    :cond_42
    iput p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    .line 337
    iput-object p3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mKeyWord:Ljava/lang/String;

    .line 339
    invoke-virtual {p0, p4, p5}, Lcom/samsung/musicplus/service/PlayerListManager;->setList([JI)V

    goto :goto_34
.end method

.method private unregisterContentObserver()V
    .registers 3

    .prologue
    .line 308
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mIsRegistered:Z

    if-eqz v0, :cond_12

    .line 309
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mObserver:Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 310
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mIsRegistered:Z

    .line 312
    :cond_12
    return-void
.end method


# virtual methods
.method public doOrganizeQueue()Z
    .registers 9

    .prologue
    const/4 v6, 0x1

    const/4 v0, 0x0

    .line 455
    monitor-enter p0

    .line 456
    :try_start_3
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getQueue()[J

    move-result-object v1

    .line 457
    .local v1, "list":[J
    array-length v5, v1

    .line 461
    .local v5, "size":I
    if-nez v5, :cond_c

    .line 464
    monitor-exit p0

    .line 500
    :goto_b
    return v0

    .line 467
    :cond_c
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-direct {p0, v7, v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getRealCursorIndex(Landroid/content/ContentResolver;[J)[J

    move-result-object v2

    .line 468
    .local v2, "realList":[J
    if-nez v2, :cond_1e

    .line 469
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->resetList()V

    .line 470
    monitor-exit p0

    move v0, v6

    goto :goto_b

    .line 473
    :cond_1e
    const/4 v0, 0x0

    .line 474
    .local v0, "isChanged":Z
    array-length v3, v2

    .line 480
    .local v3, "realSize":I
    if-nez v3, :cond_2c

    .line 482
    const/4 v6, 0x0

    invoke-virtual {p0, v6, v5}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTracksInternal(II)I

    .line 483
    const/4 v0, 0x1

    .line 500
    :cond_27
    monitor-exit p0

    goto :goto_b

    .line 501
    .end local v0    # "isChanged":Z
    .end local v1    # "list":[J
    .end local v2    # "realList":[J
    .end local v3    # "realSize":I
    .end local v5    # "size":I
    :catchall_29
    move-exception v6

    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_29

    throw v6

    .line 485
    .restart local v0    # "isChanged":Z
    .restart local v1    # "list":[J
    .restart local v2    # "realList":[J
    .restart local v3    # "realSize":I
    .restart local v5    # "size":I
    :cond_2c
    :try_start_2c
    invoke-direct {p0, v1, v2}, Lcom/samsung/musicplus/service/PlayerListManager;->removeDeletedItemsInDb([J[J)I

    move-result v4

    .line 486
    .local v4, "removednum":I
    if-lez v4, :cond_27

    .line 487
    const/4 v0, 0x1

    .line 488
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getQueue()[J

    move-result-object v1

    .line 489
    array-length v5, v1

    .line 490
    if-nez v5, :cond_27

    .line 491
    const/4 v2, 0x0

    .line 492
    monitor-exit p0
    :try_end_3c
    .catchall {:try_start_2c .. :try_end_3c} :catchall_29

    move v0, v6

    goto :goto_b
.end method

.method public enqueue([JI)V
    .registers 4
    .param p1, "list"    # [J
    .param p2, "action"    # I

    .prologue
    .line 1400
    monitor-enter p0

    .line 1401
    packed-switch p2, :pswitch_data_24

    .line 1409
    const v0, 0x7fffffff

    :try_start_7
    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->addToList([JI)V

    .line 1410
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-gez v0, :cond_11

    .line 1411
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1415
    :cond_11
    :goto_11
    monitor-exit p0

    .line 1416
    return-void

    .line 1403
    :pswitch_13
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->addToList([JI)V

    goto :goto_11

    .line 1415
    :catchall_18
    move-exception v0

    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw v0

    .line 1406
    :pswitch_1b
    :try_start_1b
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->addToList([JI)V
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_18

    goto :goto_11

    .line 1401
    nop

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_13
        :pswitch_1b
    .end packed-switch
.end method

.method public getAlbum()Ljava/lang/String;
    .registers 3

    .prologue
    .line 1042
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_6

    .line 1043
    const/4 v0, 0x0

    .line 1045
    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v1, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->album:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5
.end method

.method public getAlbumArt()Ljava/lang/String;
    .registers 5

    .prologue
    .line 1058
    const/4 v0, 0x0

    .line 1059
    .local v0, "uri":Ljava/lang/String;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-eqz v1, :cond_9

    .line 1060
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v0, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->albumArt:Ljava/lang/String;

    .line 1062
    :cond_9
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAlbumArt() uri : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1063
    return-object v0
.end method

.method public getAlbumId()J
    .registers 6

    .prologue
    .line 1049
    const-wide/16 v0, -0x1

    .line 1050
    .local v0, "id":J
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-eqz v2, :cond_a

    .line 1051
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-wide v0, v2, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->albumId:J

    .line 1053
    :cond_a
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAlbumId() id : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1054
    return-wide v0
.end method

.method public getArtist()Ljava/lang/String;
    .registers 3

    .prologue
    .line 1035
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_6

    .line 1036
    const/4 v0, 0x0

    .line 1038
    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v1, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->artist:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5
.end method

.method public getAudioId(I)J
    .registers 7
    .param p1, "pos"    # I

    .prologue
    .line 647
    const-wide/16 v0, -0x1

    .line 648
    .local v0, "audioId":J
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v2, :cond_15

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lez v2, :cond_15

    if-ltz p1, :cond_15

    .line 650
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt p1, v2, :cond_11

    .line 651
    const/4 p1, 0x0

    .line 653
    :cond_11
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v0, v2, p1

    .line 656
    :cond_15
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAudioId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 658
    return-wide v0
.end method

.method public getBitDepth()I
    .registers 5

    .prologue
    .line 1104
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v1, :cond_6

    .line 1105
    const/4 v0, -0x1

    .line 1109
    :goto_5
    return v0

    .line 1107
    :cond_6
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget v0, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->bitDepth:I

    .line 1108
    .local v0, "bitDepth":I
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getBitDepth() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5
.end method

.method public getBottomAudioId()J
    .registers 6

    .prologue
    .line 1166
    const-wide/16 v0, -0x1

    .line 1167
    .local v0, "audioId":J
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v2, :cond_16

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lez v2, :cond_16

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-ltz v2, :cond_16

    .line 1168
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 v3, v3, -0x1

    aget-wide v0, v2, v3

    .line 1171
    :cond_16
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getBottomAudioId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mPlayListLength = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1173
    return-wide v0
.end method

.method public getCurAudioId()J
    .registers 6

    .prologue
    .line 1139
    const-wide/16 v0, -0x1

    .line 1140
    .local v0, "audioId":J
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v2, :cond_1d

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lez v2, :cond_1d

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-ltz v2, :cond_1d

    .line 1142
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt v2, v3, :cond_17

    .line 1143
    const/4 v2, 0x0

    iput v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1145
    :cond_17
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    aget-wide v0, v2, v3

    .line 1147
    :cond_1d
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCurAudioId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1149
    return-wide v0
.end method

.method public getCurrentBaseUri()Landroid/net/Uri;
    .registers 4

    .prologue
    .line 904
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mBaseUri:Landroid/net/Uri;

    if-nez v0, :cond_9

    .line 905
    sget-object v0, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->changeBaseUri(Landroid/net/Uri;)V

    .line 907
    :cond_9
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCurrentBaseUri() Uri : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mBaseUri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 908
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mBaseUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getCurrentBaseUriString()Ljava/lang/String;
    .registers 2

    .prologue
    .line 895
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentBaseUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentUri()Landroid/net/Uri;
    .registers 7

    .prologue
    .line 879
    const/4 v2, 0x0

    .line 880
    .local v2, "uri":Landroid/net/Uri;
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurAudioId()J

    move-result-wide v0

    .line 881
    .local v0, "audioId":J
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v3, :cond_d

    .line 882
    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/service/PlayerListManager;->appendWithBaseUri(J)Landroid/net/Uri;

    move-result-object v2

    .line 884
    :cond_d
    const-string v3, "MusicListManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCurrentUri() Uri : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 886
    return-object v2
.end method

.method public getDeviceId()J
    .registers 3

    .prologue
    .line 1074
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_7

    .line 1075
    const-wide/16 v0, -0x1

    .line 1077
    :goto_6
    return-wide v0

    :cond_7
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-wide v0, v0, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->deviceId:J

    goto :goto_6
.end method

.method public getDeviceName()Ljava/lang/String;
    .registers 2

    .prologue
    .line 1081
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_6

    .line 1082
    const/4 v0, 0x0

    .line 1084
    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->dmsName:Ljava/lang/String;

    goto :goto_5
.end method

.method public getDlnaContentsSeed()Ljava/lang/String;
    .registers 2

    .prologue
    .line 1088
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_6

    .line 1089
    const/4 v0, 0x0

    .line 1091
    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->seed:Ljava/lang/String;

    goto :goto_5
.end method

.method public getDuration()J
    .registers 6

    .prologue
    .line 1122
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v2, :cond_7

    .line 1123
    const-wide/16 v0, -0x1

    .line 1127
    :goto_6
    return-wide v0

    .line 1125
    :cond_7
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-wide v0, v2, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->duration:J

    .line 1126
    .local v0, "duration":J
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDuration() from DB "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6
.end method

.method public getFilePath()Ljava/lang/String;
    .registers 5

    .prologue
    .line 1012
    const/4 v0, 0x0

    .line 1013
    .local v0, "path":Ljava/lang/String;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-eqz v1, :cond_9

    .line 1014
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v0, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->filePath:Ljava/lang/String;

    .line 1016
    :cond_9
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getFilePath() path : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1017
    return-object v0
.end method

.method public getGenre()Ljava/lang/String;
    .registers 2

    .prologue
    .line 1067
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_6

    .line 1068
    const/4 v0, 0x0

    .line 1070
    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v0, v0, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->genre:Ljava/lang/String;

    goto :goto_5
.end method

.method public getKeyWord()Ljava/lang/String;
    .registers 4

    .prologue
    .line 429
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getKeyWord() mKeyWord: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mKeyWord:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mKeyWord:Ljava/lang/String;

    return-object v0
.end method

.method public getListItemCount()I
    .registers 2

    .prologue
    .line 677
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    return v0
.end method

.method public getListPosition()I
    .registers 4

    .prologue
    .line 667
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_22

    .line 668
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_22

    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_22

    .line 669
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 672
    :cond_22
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCurrentPosition : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    return v0
.end method

.method public getListType()I
    .registers 4

    .prologue
    .line 424
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getListType() mTabFrom : 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    return v0
.end method

.method public getMediaInfo(Landroid/net/Uri;)Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .registers 4
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 1008
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    invoke-static {v0, v1, p1}, Lcom/samsung/musicplus/util/ListUtils;->getMediaInfo(Landroid/content/Context;ILandroid/net/Uri;)Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    move-result-object v0

    return-object v0
.end method

.method public getMediaType()I
    .registers 2

    .prologue
    .line 1021
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_6

    .line 1022
    const/4 v0, 0x0

    .line 1024
    :goto_5
    return v0

    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget v0, v0, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->mediaType:I

    goto :goto_5
.end method

.method public getMime()Ljava/lang/String;
    .registers 5

    .prologue
    .line 1095
    const/4 v0, 0x0

    .line 1096
    .local v0, "mime":Ljava/lang/String;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-eqz v1, :cond_9

    .line 1097
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v0, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->mimeType:Ljava/lang/String;

    .line 1099
    :cond_9
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMime() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1100
    return-object v0
.end method

.method public getMoodValue()I
    .registers 5

    .prologue
    .line 1177
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v1, :cond_6

    .line 1178
    const/4 v0, -0x1

    .line 1182
    :goto_5
    return v0

    .line 1180
    :cond_6
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget v0, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->moodValue:I

    .line 1181
    .local v0, "mood":I
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMoodValue() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5
.end method

.method public getNextMediaUri()Landroid/net/Uri;
    .registers 6

    .prologue
    .line 738
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    const/4 v4, 0x0

    invoke-direct {p0, v2, v3, v4}, Lcom/samsung/musicplus/service/PlayerListManager;->getNextPosition(IIZ)I

    move-result v0

    .line 739
    .local v0, "position":I
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v2, :cond_11

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-nez v2, :cond_13

    .line 740
    :cond_11
    const/4 v1, 0x0

    .line 745
    :goto_12
    return-object v1

    .line 743
    :cond_13
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v2, v2, v0

    invoke-direct {p0, v2, v3}, Lcom/samsung/musicplus/service/PlayerListManager;->appendWithBaseUri(J)Landroid/net/Uri;

    move-result-object v1

    .line 744
    .local v1, "uri":Landroid/net/Uri;
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getNextMediaUri() Uri : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12
.end method

.method public getOrganizedQueue()[J
    .registers 2

    .prologue
    .line 505
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->doOrganizeQueue()Z

    .line 506
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getQueue()[J

    move-result-object v0

    return-object v0
.end method

.method public getPersonalMode()I
    .registers 5

    .prologue
    .line 1186
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v1, :cond_6

    .line 1187
    const/4 v0, -0x1

    .line 1191
    :goto_5
    return v0

    .line 1189
    :cond_6
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget v0, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->personalMode:I

    .line 1190
    .local v0, "personalMode":I
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPersonalMode() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5
.end method

.method public getPrevMediaUri()Landroid/net/Uri;
    .registers 6

    .prologue
    .line 755
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    const/4 v4, 0x0

    invoke-direct {p0, v2, v3, v4}, Lcom/samsung/musicplus/service/PlayerListManager;->getPrevPosition(IIZ)I

    move-result v0

    .line 756
    .local v0, "position":I
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v2, :cond_11

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-nez v2, :cond_13

    .line 757
    :cond_11
    const/4 v1, 0x0

    .line 762
    :goto_12
    return-object v1

    .line 760
    :cond_13
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v2, v2, v0

    invoke-direct {p0, v2, v3}, Lcom/samsung/musicplus/service/PlayerListManager;->appendWithBaseUri(J)Landroid/net/Uri;

    move-result-object v1

    .line 761
    .local v1, "uri":Landroid/net/Uri;
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPrevMediaUri() Uri : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12
.end method

.method public getQueue()[J
    .registers 6

    .prologue
    .line 434
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v2, :cond_8

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-nez v2, :cond_32

    .line 435
    :cond_8
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "return empty list, mPlayList: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mPlayListLength: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    const/4 v2, 0x0

    new-array v1, v2, [J

    .line 444
    :goto_31
    return-object v1

    .line 439
    :cond_32
    monitor-enter p0

    .line 440
    :try_start_33
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    new-array v1, v2, [J

    .line 441
    .local v1, "list":[J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_38
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-ge v0, v2, :cond_45

    .line 442
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v2, v2, v0

    aput-wide v2, v1, v0

    .line 441
    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    .line 444
    :cond_45
    monitor-exit p0

    goto :goto_31

    .line 445
    .end local v0    # "i":I
    .end local v1    # "list":[J
    :catchall_47
    move-exception v2

    monitor-exit p0
    :try_end_49
    .catchall {:try_start_33 .. :try_end_49} :catchall_47

    throw v2
.end method

.method public getQueueToSave()Ljava/lang/String;
    .registers 13

    .prologue
    const-wide/16 v10, 0x0

    .line 239
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 241
    .local v6, "start":J
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 243
    .local v5, "q":Ljava/lang/StringBuilder;
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 244
    .local v2, "len":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_e
    if-ge v1, v2, :cond_3d

    .line 245
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v3, v8, v1

    .line 246
    .local v3, "n":J
    cmp-long v8, v3, v10

    if-gez v8, :cond_1b

    .line 244
    :goto_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 248
    :cond_1b
    cmp-long v8, v3, v10

    if-nez v8, :cond_25

    .line 249
    const-string v8, "0;"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_18

    .line 251
    :cond_25
    :goto_25
    cmp-long v8, v3, v10

    if-eqz v8, :cond_37

    .line 252
    const-wide/16 v8, 0xf

    and-long/2addr v8, v3

    long-to-int v0, v8

    .line 253
    .local v0, "digit":I
    const/4 v8, 0x4

    ushr-long/2addr v3, v8

    .line 254
    sget-object v8, Lcom/samsung/musicplus/service/PlayerListManager;->HEX_DIGITS:[C

    aget-char v8, v8, v0

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_25

    .line 256
    .end local v0    # "digit":I
    :cond_37
    const-string v8, ";"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_18

    .line 259
    .end local v3    # "n":J
    :cond_3d
    const-string v8, "MusicListManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "created queue string in "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sub-long/2addr v10, v6

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " ms"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8
.end method

.method public getRepeatMode()I
    .registers 2

    .prologue
    .line 1131
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mRepeatMode:I

    return v0
.end method

.method public getSamplingRate()I
    .registers 5

    .prologue
    .line 1113
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v1, :cond_6

    .line 1114
    const/4 v0, -0x1

    .line 1118
    :goto_5
    return v0

    .line 1116
    :cond_6
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget v0, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->samplingRate:I

    .line 1117
    .local v0, "sampling":I
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSamplingRate() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5
.end method

.method public getShuffle()I
    .registers 2

    .prologue
    .line 572
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 3

    .prologue
    .line 1028
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v0, :cond_6

    .line 1029
    const/4 v0, 0x0

    .line 1031
    :goto_5
    return-object v0

    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    iget-object v1, v1, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->title:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5
.end method

.method public getTopAudioId()J
    .registers 6

    .prologue
    .line 1154
    const-wide/16 v0, -0x1

    .line 1155
    .local v0, "audioId":J
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v2, :cond_13

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lez v2, :cond_13

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-ltz v2, :cond_13

    .line 1156
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    const/4 v3, 0x0

    aget-wide v0, v2, v3

    .line 1159
    :cond_13
    const-string v2, "MusicListManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getTopAudioId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1161
    return-wide v0
.end method

.method public movePosition(I)V
    .registers 5
    .param p1, "position"    # I

    .prologue
    .line 849
    sget-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PLAYLIST_REPEAT_US_ATT_FEATURE:Z

    if-eqz v0, :cond_26

    .line 850
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getQueue()[J

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->setList([JI)V

    .line 851
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ATT_10776 now playing list case, movePosition : mFirstIndex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 871
    :goto_25
    return-void

    .line 855
    :cond_26
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 856
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_43

    .line 857
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_43

    .line 858
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleList:Ljava/util/ArrayList;

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    .line 861
    :cond_43
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "movePosition() position : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_25
.end method

.method public moveQueueItem(II)V
    .registers 9
    .param p1, "index1"    # I
    .param p2, "index2"    # I

    .prologue
    .line 1272
    monitor-enter p0

    .line 1273
    :try_start_1
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt p1, v3, :cond_9

    .line 1274
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 p1, v3, -0x1

    .line 1276
    :cond_9
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt p2, v3, :cond_11

    .line 1277
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 p2, v3, -0x1

    .line 1279
    :cond_11
    if-ge p1, p2, :cond_50

    .line 1280
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v1, v3, p1

    .line 1281
    .local v1, "tmp":J
    move v0, p1

    .local v0, "i":I
    :goto_18
    if-ge v0, p2, :cond_27

    .line 1282
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int/lit8 v5, v0, 0x1

    aget-wide v4, v4, v5

    aput-wide v4, v3, v0

    .line 1281
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 1284
    :cond_27
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aput-wide v1, v3, p2

    .line 1285
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-ne v3, p1, :cond_3e

    .line 1286
    iput p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1302
    .end local v0    # "i":I
    .end local v1    # "tmp":J
    :cond_31
    :goto_31
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3c

    .line 1304
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/service/PlayerListManager;->createShuffleIndex(IZ)V

    .line 1306
    :cond_3c
    monitor-exit p0

    .line 1307
    return-void

    .line 1287
    .restart local v0    # "i":I
    .restart local v1    # "tmp":J
    :cond_3e
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-lt v3, p1, :cond_31

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-gt v3, p2, :cond_31

    .line 1288
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    goto :goto_31

    .line 1306
    .end local v0    # "i":I
    .end local v1    # "tmp":J
    :catchall_4d
    move-exception v3

    monitor-exit p0
    :try_end_4f
    .catchall {:try_start_1 .. :try_end_4f} :catchall_4d

    throw v3

    .line 1290
    :cond_50
    if-ge p2, p1, :cond_31

    .line 1291
    :try_start_52
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v1, v3, p1

    .line 1292
    .restart local v1    # "tmp":J
    move v0, p1

    .restart local v0    # "i":I
    :goto_57
    if-le v0, p2, :cond_66

    .line 1293
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int/lit8 v5, v0, -0x1

    aget-wide v4, v4, v5

    aput-wide v4, v3, v0

    .line 1292
    add-int/lit8 v0, v0, -0x1

    goto :goto_57

    .line 1295
    :cond_66
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aput-wide v1, v3, p2

    .line 1296
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-ne v3, p1, :cond_71

    .line 1297
    iput p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    goto :goto_31

    .line 1298
    :cond_71
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-lt v3, p2, :cond_31

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-gt v3, p1, :cond_31

    .line 1299
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I
    :try_end_7f
    .catchall {:try_start_52 .. :try_end_7f} :catchall_4d

    goto :goto_31
.end method

.method public moveToNext(Z)Z
    .registers 5
    .param p1, "ignoreRepeatOne"    # Z

    .prologue
    const/4 v0, 0x1

    .line 781
    if-eqz p1, :cond_e

    .line 782
    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getNextPosition(IIZ)I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 788
    :cond_d
    :goto_d
    return v0

    .line 784
    :cond_e
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->calculateNextPosition()Z

    move-result v1

    if-nez v1, :cond_d

    .line 785
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public moveToPrev()V
    .registers 4

    .prologue
    .line 838
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getPrevPosition(IIZ)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 839
    return-void
.end method

.method public release()V
    .registers 2

    .prologue
    .line 1485
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 1486
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->unregisterContentObserver()V

    .line 1487
    return-void
.end method

.method public reloadAllTrackIfNoListExist()V
    .registers 10

    .prologue
    const/4 v2, 0x0

    const v1, 0x20001

    .line 362
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getListItemCount()I

    move-result v0

    if-nez v0, :cond_36

    .line 363
    invoke-static {v1, v2}, Lcom/samsung/musicplus/util/ListUtils;->getMusicListInfo(ILjava/lang/String;)Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    move-result-object v0

    iget-object v6, v0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 364
    .local v6, "args":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    const/4 v7, 0x0

    .line 366
    .local v7, "c":Landroid/database/Cursor;
    :try_start_11
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    iget-object v2, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->projection:[Ljava/lang/String;

    iget-object v3, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v4, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    iget-object v5, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 368
    invoke-static {v7}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J

    move-result-object v8

    .line 369
    .local v8, "list":[J
    const v0, 0x20001

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v8, v2}, Lcom/samsung/musicplus/service/PlayerListManager;->setList(ILjava/lang/String;[JI)V
    :try_end_31
    .catchall {:try_start_11 .. :try_end_31} :catchall_37

    .line 371
    if-eqz v7, :cond_36

    .line 372
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 377
    .end local v6    # "args":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    .end local v7    # "c":Landroid/database/Cursor;
    .end local v8    # "list":[J
    :cond_36
    return-void

    .line 371
    .restart local v6    # "args":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    .restart local v7    # "c":Landroid/database/Cursor;
    :catchall_37
    move-exception v0

    if-eqz v7, :cond_3d

    .line 372
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    :cond_3d
    throw v0
.end method

.method public reloadList(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 9
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "queue"    # Ljava/lang/String;
    .param p4, "position"    # I

    .prologue
    .line 272
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reloadList() mTabFrom : 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mKeyWord: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mKeyWord:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    if-eq v1, p1, :cond_35

    .line 275
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->convertToUri(I)Landroid/net/Uri;

    move-result-object v0

    .line 276
    .local v0, "uri":Landroid/net/Uri;
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->changeBaseUri(Landroid/net/Uri;)V

    .line 278
    .end local v0    # "uri":Landroid/net/Uri;
    :cond_35
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    .line 279
    iput-object p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mKeyWord:Ljava/lang/String;

    .line 281
    invoke-direct {p0, p3}, Lcom/samsung/musicplus/service/PlayerListManager;->reloadQueue(Ljava/lang/String;)V

    .line 282
    iput p4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 285
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getOrganizedQueue()[J

    move-result-object v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getListPosition()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/PlayerListManager;->setList([JI)V

    .line 286
    return-void
.end method

.method public removeTrack(J)I
    .registers 7
    .param p1, "id"    # J

    .prologue
    .line 1195
    const/4 v1, 0x0

    .line 1196
    .local v1, "numremoved":I
    monitor-enter p0

    .line 1197
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3
    :try_start_3
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-ge v0, v2, :cond_19

    .line 1198
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    aget-wide v2, v2, v0

    cmp-long v2, v2, p1

    if-nez v2, :cond_16

    .line 1199
    invoke-virtual {p0, v0, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTracksInternal(II)I

    move-result v2

    add-int/2addr v1, v2

    .line 1200
    add-int/lit8 v0, v0, -0x1

    .line 1197
    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 1203
    :cond_19
    monitor-exit p0

    .line 1204
    return v1

    .line 1203
    :catchall_1b
    move-exception v2

    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1b

    throw v2
.end method

.method public removeTracksInternal(II)I
    .registers 11
    .param p1, "first"    # I
    .param p2, "last"    # I

    .prologue
    const/4 v7, 0x1

    const/4 v3, 0x0

    .line 1208
    monitor-enter p0

    .line 1209
    :try_start_3
    const-string v4, "MusicListManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "removeTracksInternal first : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " last : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1210
    if-ge p2, p1, :cond_29

    .line 1211
    monitor-exit p0

    .line 1261
    :goto_28
    return v3

    .line 1213
    :cond_29
    if-gez p1, :cond_2c

    .line 1214
    const/4 p1, 0x0

    .line 1216
    :cond_2c
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt p2, v3, :cond_34

    .line 1217
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 p2, v3, -0x1

    .line 1220
    :cond_34
    const/4 v0, 0x0

    .line 1221
    .local v0, "gotonext":Z
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-gt p1, v3, :cond_58

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-gt v3, p2, :cond_58

    .line 1224
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1225
    const/4 v0, 0x1

    .line 1230
    :cond_40
    :goto_40
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    sub-int/2addr v3, p2

    add-int/lit8 v2, v3, -0x1

    .line 1232
    .local v2, "num":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_46
    if-ge v1, v2, :cond_69

    .line 1233
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int v4, p1, v1

    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    add-int/lit8 v6, p2, 0x1

    add-int/2addr v6, v1

    aget-wide v5, v5, v6

    aput-wide v5, v3, v4

    .line 1232
    add-int/lit8 v1, v1, 0x1

    goto :goto_46

    .line 1226
    .end local v1    # "i":I
    .end local v2    # "num":I
    :cond_58
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    if-le v3, p2, :cond_40

    .line 1227
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    sub-int v4, p2, p1

    add-int/lit8 v4, v4, 0x1

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    goto :goto_40

    .line 1262
    .end local v0    # "gotonext":Z
    :catchall_66
    move-exception v3

    monitor-exit p0
    :try_end_68
    .catchall {:try_start_3 .. :try_end_68} :catchall_66

    throw v3

    .line 1235
    .restart local v0    # "gotonext":Z
    .restart local v1    # "i":I
    .restart local v2    # "num":I
    :cond_69
    :try_start_69
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    sub-int v4, p2, p1

    add-int/lit8 v4, v4, 0x1

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 1237
    if-eqz v0, :cond_85

    .line 1238
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-nez v3, :cond_95

    .line 1239
    const/4 v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1240
    const/4 v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    .line 1241
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-ne v3, v7, :cond_85

    .line 1244
    const/4 v3, -0x1

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I

    .line 1257
    :cond_85
    :goto_85
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-ne v3, v7, :cond_8f

    .line 1259
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/service/PlayerListManager;->createShuffleIndex(IZ)V

    .line 1261
    :cond_8f
    sub-int v3, p2, p1

    add-int/lit8 v3, v3, 0x1

    monitor-exit p0

    goto :goto_28

    .line 1247
    :cond_95
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iget v4, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt v3, v4, :cond_85

    .line 1248
    const/4 v3, 0x0

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 1249
    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-ne v3, v7, :cond_85

    .line 1252
    const/4 v3, 0x0

    iput v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShufflePlayPos:I
    :try_end_a5
    .catchall {:try_start_69 .. :try_end_a5} :catchall_66

    goto :goto_85
.end method

.method public removeTracksInternal([I)I
    .registers 6
    .param p1, "position"    # [I

    .prologue
    .line 1365
    const-string v2, "MusicListManager"

    const-string v3, "removeTracksInternal list.."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1366
    const/4 v1, 0x0

    .line 1367
    .local v1, "numberRemoved":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_9
    array-length v2, p1

    if-ge v0, v2, :cond_17

    .line 1368
    aget v2, p1, v0

    sub-int/2addr v2, v1

    invoke-direct {p0, v2}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTracksPosition(I)V

    .line 1371
    add-int/lit8 v1, v1, 0x1

    .line 1367
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 1373
    :cond_17
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_22

    .line 1375
    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/samsung/musicplus/service/PlayerListManager;->createShuffleIndex(IZ)V

    .line 1377
    :cond_22
    array-length v2, p1

    return v2
.end method

.method public resetList()V
    .registers 2

    .prologue
    .line 1480
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    .line 1481
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 1482
    return-void
.end method

.method public savePlayedInfo()V
    .registers 8

    .prologue
    .line 915
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentBaseUri()Landroid/net/Uri;

    move-result-object v2

    .line 916
    .local v2, "baseUri":Landroid/net/Uri;
    sget-object v5, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    invoke-virtual {v5, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    .line 935
    :cond_c
    :goto_c
    return-void

    .line 921
    :cond_d
    iget v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    const v6, 0x20004

    if-ne v5, v6, :cond_2a

    .line 922
    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mKeyWord:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 923
    .local v3, "pid":J
    const-wide/16 v5, -0xd

    cmp-long v5, v3, v5

    if-eqz v5, :cond_c

    const-wide/16 v5, -0xc

    cmp-long v5, v3, v5

    if-eqz v5, :cond_c

    .line 930
    .end local v3    # "pid":J
    :cond_2a
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurAudioId()J

    move-result-wide v0

    .line 931
    .local v0, "audioId":J
    const-wide/16 v5, 0x0

    cmp-long v5, v0, v5

    if-lez v5, :cond_c

    .line 933
    new-instance v5, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;

    iget-object v6, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mContext:Landroid/content/Context;

    invoke-direct {v5, v6, v2, v0, v1}, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;-><init>(Landroid/content/Context;Landroid/net/Uri;J)V

    invoke-virtual {v5}, Lcom/samsung/musicplus/service/PlayerListManager$PlayerInfoSaverThread;->start()V

    goto :goto_c
.end method

.method public setList(ILjava/lang/String;[JI)V
    .registers 11
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I

    .prologue
    .line 351
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListType:I

    .line 352
    invoke-static {p1}, Lcom/samsung/musicplus/util/ListUtils;->convertToUri(I)Landroid/net/Uri;

    move-result-object v1

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/PlayerListManager;->setList(Landroid/net/Uri;ILjava/lang/String;[JI)V

    .line 353
    return-void
.end method

.method public setList([JI)V
    .registers 7
    .param p1, "list"    # [J
    .param p2, "position"    # I

    .prologue
    const/4 v3, 0x1

    .line 386
    monitor-enter p0

    .line 387
    :try_start_2
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    .line 388
    if-nez p1, :cond_84

    .line 389
    const/4 v1, 0x0

    iput v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    .line 394
    :goto_9
    if-gez p2, :cond_21

    .line 395
    if-eqz p1, :cond_1e

    array-length v1, p1

    if-lez v1, :cond_1e

    .line 398
    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    .line 399
    .local v0, "rand":Ljava/util/Random;
    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p2

    .line 401
    .end local v0    # "rand":Ljava/util/Random;
    :cond_1e
    const/4 v1, 0x1

    iput v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    .line 403
    :cond_21
    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-lt p2, v1, :cond_30

    .line 404
    const-string v1, "MusicListManager"

    const-string v2, "position is over length so adjust it"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    add-int/lit8 p2, v1, -0x1

    .line 407
    :cond_30
    iput p2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    .line 408
    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-ne v1, v3, :cond_3a

    .line 409
    const/4 v1, 0x0

    invoke-direct {p0, p2, v1}, Lcom/samsung/musicplus/service/PlayerListManager;->createShuffleIndex(IZ)V

    .line 413
    :cond_3a
    sget-boolean v1, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PLAYLIST_REPEAT_US_ATT_FEATURE:Z

    if-eqz v1, :cond_5c

    .line 414
    iget v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    iput v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    .line 415
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ATT_10776 setList : mFirstIndex="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mFirstIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    :cond_5c
    const-string v1, "MusicListManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setList()  mPlayListLength : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mPlayPos : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    monitor-exit p0

    .line 421
    return-void

    .line 391
    :cond_84
    array-length v1, p1

    iput v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    goto :goto_9

    .line 420
    :catchall_88
    move-exception v1

    monitor-exit p0
    :try_end_8a
    .catchall {:try_start_2 .. :try_end_8a} :catchall_88

    throw v1
.end method

.method public setRepeatMode(I)V
    .registers 2
    .param p1, "repeatMode"    # I

    .prologue
    .line 1135
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mRepeatMode:I

    .line 1136
    return-void
.end method

.method public setShuffle(I)V
    .registers 5
    .param p1, "shuffleMode"    # I

    .prologue
    .line 578
    const-string v0, "MusicListManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mIsShuffle : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " setShuffle(): mPlayListLength: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayList:[J

    if-eqz v0, :cond_2e

    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayListLength:I

    if-gtz v0, :cond_31

    .line 582
    :cond_2e
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    .line 591
    :goto_30
    return-void

    .line 586
    :cond_31
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    if-eq v0, p1, :cond_3e

    const/4 v0, 0x1

    if-ne p1, v0, :cond_3e

    .line 587
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mPlayPos:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/samsung/musicplus/service/PlayerListManager;->createShuffleIndex(IZ)V

    .line 589
    :cond_3e
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mShuffleMode:I

    goto :goto_30
.end method

.method public startContentObserving(Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;)V
    .registers 5
    .param p1, "listener"    # Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;

    .prologue
    .line 165
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mListener:Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;

    .line 166
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 167
    new-instance v0, Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;

    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mObserver:Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;

    .line 168
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mObserver:Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;

    new-instance v1, Lcom/samsung/musicplus/service/PlayerListManager$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/PlayerListManager$1;-><init>(Lcom/samsung/musicplus/service/PlayerListManager;)V

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver;->setContentChangeListener(Lcom/samsung/musicplus/service/PlayerListManager$PlayerListContentObserver$OnContentChangeListener;)V

    .line 185
    return-void
.end method

.method public updateMediaInfo()Z
    .registers 3

    .prologue
    .line 995
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentUri()Landroid/net/Uri;

    move-result-object v0

    .line 996
    .local v0, "uri":Landroid/net/Uri;
    if-nez v0, :cond_f

    .line 997
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    .line 1001
    :goto_9
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    if-nez v1, :cond_16

    .line 1002
    const/4 v1, 0x0

    .line 1004
    :goto_e
    return v1

    .line 999
    :cond_f
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getMediaInfo(Landroid/net/Uri;)Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerListManager;->mMediaInfo:Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    goto :goto_9

    .line 1004
    :cond_16
    const/4 v1, 0x1

    goto :goto_e
.end method
