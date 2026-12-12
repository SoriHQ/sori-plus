.class Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;
.super Landroid/os/AsyncTask;
.source "BitmapCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/bitmapcache/BitmapCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoaderAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Integer;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mHeight:I

.field private mPublish:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;",
            ">;"
        }
    .end annotation
.end field

.field private mStartTime:J

.field private mUri:Landroid/net/Uri;

.field final synthetic this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/bitmapcache/BitmapCache;Landroid/content/Context;Landroid/net/Uri;ILcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V
    .registers 8
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "uri"    # Landroid/net/Uri;
    .param p4, "height"    # I
    .param p5, "publish"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .prologue
    .line 293
    iput-object p1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 294
    iput-object p2, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mContext:Landroid/content/Context;

    .line 295
    iput-object p3, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    .line 296
    iput p4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mHeight:I

    .line 297
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mStartTime:J

    .line 298
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mPublish:Ljava/util/ArrayList;

    .line 299
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mPublish:Ljava/util/ArrayList;

    invoke-virtual {v0, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 300
    return-void
.end method


# virtual methods
.method public addPublisher(Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;)V
    .registers 3
    .param p1, "publish"    # Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .prologue
    .line 303
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mPublish:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 304
    return-void
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .registers 7
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 308
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$000()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 309
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doInBackground: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    :cond_22
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-static {v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$300(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    iget v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mHeight:I

    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-static {v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$200(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/BitmapFactory$Options;

    invoke-interface {v1, v2, v3, v4, v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;->onLoadImage(Landroid/content/Context;Landroid/net/Uri;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 281
    check-cast p1, [Ljava/lang/Void;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method protected onCancelled()V
    .registers 5

    .prologue
    .line 316
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-static {v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$400(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Ljava/util/HashMap;

    move-result-object v1

    monitor-enter v1

    .line 317
    :try_start_7
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$000()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 318
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "remove because of cancel from taskslist: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    :cond_29
    iget-object v0, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-static {v0}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$400(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    monitor-exit v1

    .line 322
    return-void

    .line 321
    :catchall_36
    move-exception v0

    monitor-exit v1
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_36

    throw v0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .registers 10
    .param p1, "result"    # Landroid/graphics/Bitmap;

    .prologue
    .line 326
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-static {v4}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$400(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Ljava/util/HashMap;

    move-result-object v5

    monitor-enter v5

    .line 327
    :try_start_7
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$000()Z

    move-result v4

    if-eqz v4, :cond_29

    .line 328
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "remove from taskslist: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    :cond_29
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-static {v4}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$400(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Ljava/util/HashMap;

    move-result-object v4

    iget-object v6, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v4, v6}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    monitor-exit v5
    :try_end_35
    .catchall {:try_start_7 .. :try_end_35} :catchall_92

    .line 332
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mStartTime:J

    sub-long v1, v4, v6

    .line 333
    .local v1, "elapsedTime":J
    if-eqz p1, :cond_95

    .line 334
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-static {v4}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$500(Lcom/samsung/musicplus/bitmapcache/BitmapCache;)Landroid/util/LruCache;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    iget v6, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mHeight:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v4, v5, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$000()Z

    move-result v4

    if-eqz v4, :cond_7a

    .line 336
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " putToCache: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    :cond_7a
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mPublish:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "i$":Ljava/util/Iterator;
    :goto_80
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .line 339
    .local v0, "cur":Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-interface {v0, v4, p1, v1, v2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;->onPublishImage(Landroid/net/Uri;Landroid/graphics/Bitmap;J)V

    goto :goto_80

    .line 331
    .end local v0    # "cur":Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;
    .end local v1    # "elapsedTime":J
    .end local v3    # "i$":Ljava/util/Iterator;
    :catchall_92
    move-exception v4

    :try_start_93
    monitor-exit v5
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_92

    throw v4

    .line 342
    .restart local v1    # "elapsedTime":J
    :cond_95
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mPublish:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .restart local v3    # "i$":Ljava/util/Iterator;
    :goto_9b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;

    .line 343
    .restart local v0    # "cur":Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$000()Z

    move-result v4

    if-eqz v4, :cond_cd

    .line 344
    invoke-static {}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " unable to load elapsedTime: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    :cond_cd
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-interface {v0, v4, v1, v2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;->onFailPublishImage(Landroid/net/Uri;J)V

    goto :goto_9b

    .line 349
    .end local v0    # "cur":Lcom/samsung/musicplus/bitmapcache/BitmapCache$Publisher;
    :cond_d3
    iget-object v4, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    iget-object v5, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->mUri:Landroid/net/Uri;

    invoke-static {v4, v5, p1, v1, v2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache;->access$600(Lcom/samsung/musicplus/bitmapcache/BitmapCache;Landroid/net/Uri;Landroid/graphics/Bitmap;J)V

    .line 350
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 281
    check-cast p1, Landroid/graphics/Bitmap;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$LoaderAsyncTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
