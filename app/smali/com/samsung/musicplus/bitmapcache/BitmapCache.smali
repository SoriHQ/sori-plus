.class public Lcom/samsung/musicplus/bitmapcache/BitmapCache;
.super Ljava/lang/Object;
.source "BitmapCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/bitmapcache/BitmapCache$DiscardOldestPolicy;,
        Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;,
        Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;,
        Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;
    }
.end annotation


# static fields
.field private static DEBUG:Z = false

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final MAX_CACHE_MEM_SIZE:I = 0x989680

.field public static final UNSPECIFIED_HEIGHT:I = -0x1

.field private static volatile mInstance:Lcom/samsung/musicplus/bitmapcache/BitmapCache;


# instance fields
.field private mCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache",
            "<",
            "Landroid/net/Uri;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mLoader:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;

.field private mOptions:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal",
            "<",
            "Landroid/graphics/BitmapFactory$Options;",
            ">;"
        }
    .end annotation
.end field

.field private mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList",
            "<",
            "Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mTasks:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/net/Uri;",
            "Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 109
    const-class v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    .line 111
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->DEBUG:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;I)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "loader"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;
    .param p3, "maxMemSize"    # I

    .prologue
    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    new-instance v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$1;-><init>(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)V

    iput-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mOptions:Ljava/lang/ThreadLocal;

    .line 133
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 142
    iput-object p1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mContext:Landroid/content/Context;

    .line 143
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mTasks:Ljava/util/HashMap;

    .line 144
    iput-object p2, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mLoader:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;

    .line 145
    sget-object v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Allocated bitmap cache: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    new-instance v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$2;

    invoke-direct {v0, p0, p3}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$2;-><init>(Lcom/samsung/musicplus/bitmapcache/BitmapCache;I)V

    iput-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mCache:Landroid/util/LruCache;

    .line 153
    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .prologue
    .line 28
    sget-boolean v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->DEBUG:Z

    return v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .registers 1

    .prologue
    .line 28
    sget-object v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Ljava/lang/ThreadLocal;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mOptions:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mLoader:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;

    return-object v0
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Ljava/util/HashMap;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mTasks:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Landroid/util/LruCache;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mCache:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/bitmapcache/BitmapCache;Landroid/net/Uri;Landroid/graphics/Bitmap;J)V
    .registers 5
    .param p0, "x0"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache;
    .param p1, "x1"    # Landroid/net/Uri;
    .param p2, "x2"    # Landroid/graphics/Bitmap;
    .param p3, "x3"    # J

    .prologue
    .line 28
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->fireListeners(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V

    return-void
.end method

.method private fireListeners(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "elapsedTime"    # J

    .prologue
    .line 270
    if-eqz p2, :cond_19

    .line 271
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3
    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_30

    .line 272
    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;->onPublishImage(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V

    .line 271
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 275
    .end local v0    # "i":I
    :cond_19
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1a
    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_30

    .line 276
    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    invoke-interface {v1, p1, p3, p4}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;->onFailPublishImage(Landroid/net/Uri;J)V

    .line 275
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 279
    :cond_30
    return-void
.end method

.method public static getCache()Lcom/samsung/musicplus/bitmapcache/BitmapCache;
    .registers 1

    .prologue
    .line 104
    sget-object v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mInstance:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    return-object v0
.end method

.method public static initCache(Landroid/content/Context;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "loader"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;

    .prologue
    .line 89
    const v0, 0x989680

    .line 90
    .local v0, "memSize":I
    instance-of v1, p0, Landroid/app/Application;

    if-nez v1, :cond_e

    .line 91
    sget-object v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Bitmap cache is global and context should be application context! Possible memory leak detected!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :cond_e
    sget-object v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "create bitmap cache maxMemSize: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    new-instance v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-direct {v1, p0, p1, v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;-><init>(Landroid/content/Context;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;I)V

    sput-object v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mInstance:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    .line 96
    return-void
.end method


# virtual methods
.method public addOnPublishImageListener(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V
    .registers 3
    .param p1, "listener"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .prologue
    .line 165
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    return-void
.end method

.method public getBitmap(Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .registers 3
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 246
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->getBitmap(Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getBitmap(Landroid/net/Uri;I)Landroid/graphics/Bitmap;
    .registers 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "height"    # I

    .prologue
    .line 258
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mCache:Landroid/util/LruCache;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getLoader()Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;
    .registers 2

    .prologue
    .line 235
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mLoader:Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;

    return-object v0
.end method

.method public loadBitmap(Landroid/net/Uri;ILcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V
    .registers 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "height"    # I
    .param p3, "publish"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .prologue
    .line 188
    if-nez p1, :cond_a

    .line 189
    sget-object v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    const-string v2, "uri is null!"

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    :goto_9
    return-void

    .line 192
    :cond_a
    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mCache:Landroid/util/LruCache;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    .line 193
    .local v6, "res":Landroid/graphics/Bitmap;
    if-nez v6, :cond_be

    .line 194
    iget-object v7, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mTasks:Ljava/util/HashMap;

    monitor-enter v7

    .line 195
    :try_start_1f
    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mTasks:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;

    .line 196
    .local v0, "task":Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;
    if-eqz v0, :cond_4d

    .line 197
    sget-boolean v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->DEBUG:Z

    if-eqz v1, :cond_45

    .line 198
    sget-object v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addPubliser to existing task: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    :cond_45
    invoke-virtual {v0, p3}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->addPublisher(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 213
    :cond_48
    :goto_48
    monitor-exit v7

    goto :goto_9

    .end local v0    # "task":Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;
    :catchall_4a
    move-exception v1

    monitor-exit v7
    :try_end_4c
    .catchall {:try_start_1f .. :try_end_4c} :catchall_4a

    throw v1

    .line 202
    .restart local v0    # "task":Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;
    :cond_4d
    :try_start_4d
    sget-boolean v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->DEBUG:Z

    if-eqz v1, :cond_69

    .line 203
    sget-object v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadBitmap: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :cond_69
    new-instance v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;

    .end local v0    # "task":Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;
    iget-object v2, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mContext:Landroid/content/Context;

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;-><init>(Lcom/samsung/musicplus/bitmapcache/BitmapCache;Landroid/content/Context;Landroid/net/Uri;ILcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 206
    .restart local v0    # "task":Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;
    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mTasks:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 208
    const-string v1, "executeOnExecutor"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Local: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    sget-boolean v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->DEBUG:Z

    if-eqz v1, :cond_48

    .line 210
    sget-object v1, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Async task count: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mTasks:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_bd
    .catchall {:try_start_4d .. :try_end_bd} :catchall_4a

    goto :goto_48

    .line 215
    .end local v0    # "task":Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;
    :cond_be
    const-wide/16 v1, 0x0

    invoke-interface {p3, p1, v6, v1, v2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;->onPublishImage(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V

    goto/16 :goto_9
.end method

.method public loadBitmap(Landroid/net/Uri;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V
    .registers 4
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "publish"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .prologue
    .line 226
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0, p2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->loadBitmap(Landroid/net/Uri;ILcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V

    .line 227
    return-void
.end method

.method public onPause()V
    .registers 3

    .prologue
    .line 266
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mCache:Landroid/util/LruCache;

    iget-object v1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mCache:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->maxSize()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->trimToSize(I)V

    .line 267
    return-void
.end method

.method public removeOnPublishImageListener(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V
    .registers 3
    .param p1, "listener"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .prologue
    .line 175
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->mPublishListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 176
    return-void
.end method
