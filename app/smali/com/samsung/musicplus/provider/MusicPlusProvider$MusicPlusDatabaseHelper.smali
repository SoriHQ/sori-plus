.class public Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "MusicPlusProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/provider/MusicPlusProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MusicPlusDatabaseHelper"
.end annotation


# static fields
.field public static final DATABASE_VERSION:I = 0x2

.field public static final LOG_TAG:Ljava/lang/String; = "MusicPlusDatabaseHelper"

.field public static final MUSICPLUS_BASE_VERSION:I = 0x2710

.field public static final NMP_BASE_VERSION:I


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/provider/MusicPlusProvider;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/provider/MusicPlusProvider;Landroid/content/Context;Ljava/lang/String;)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "name"    # Ljava/lang/String;

    .prologue
    .line 387
    iput-object p1, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;->this$0:Lcom/samsung/musicplus/provider/MusicPlusProvider;

    .line 388
    const/4 v0, 0x0

    const/16 v1, 0x2710

    invoke-direct {p0, p2, p3, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 389
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 7
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    const/4 v4, 0x2

    .line 393
    const-string v2, "MusicPlusDatabaseHelper"

    const-string v3, "onCreate : database is created"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;->this$0:Lcom/samsung/musicplus/provider/MusicPlusProvider;

    invoke-static {v2}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->access$000(Lcom/samsung/musicplus/provider/MusicPlusProvider;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 396
    .local v1, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-interface {v1, p1, v4}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->onCreateDatabase(Landroid/database/sqlite/SQLiteDatabase;I)V

    goto :goto_12

    .line 400
    .end local v1    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    :cond_22
    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;->this$0:Lcom/samsung/musicplus/provider/MusicPlusProvider;

    invoke-static {v2}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->access$000(Lcom/samsung/musicplus/provider/MusicPlusProvider;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 401
    .restart local v1    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-interface {v1, p1, v4}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->onPostCreateDatabase(Landroid/database/sqlite/SQLiteDatabase;I)V

    goto :goto_2c

    .line 404
    .end local v1    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    :cond_3c
    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v4}, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;->onUpgradeDatabases(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 405
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 9
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 409
    const-string v2, "MusicPlusDatabaseHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCreate : database upgrade is needed. old_ver - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", new_ver - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;->this$0:Lcom/samsung/musicplus/provider/MusicPlusProvider;

    invoke-static {v2}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->access$000(Lcom/samsung/musicplus/provider/MusicPlusProvider;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 412
    .local v1, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-interface {v1, p1, p2, p3}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->onUpgradeDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V

    goto :goto_2c

    .line 415
    .end local v1    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    :cond_3c
    iget-object v2, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;->this$0:Lcom/samsung/musicplus/provider/MusicPlusProvider;

    invoke-static {v2}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->access$000(Lcom/samsung/musicplus/provider/MusicPlusProvider;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_46
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 416
    .restart local v1    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-interface {v1, p1, p2, p3}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->onPostUpgradeDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V

    goto :goto_46

    .line 419
    .end local v1    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    :cond_56
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;->onUpgradeDatabases(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 420
    return-void
.end method

.method protected onUpgradeDatabases(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 7
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 429
    const-string v0, "MusicPlusDatabaseHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpgradeDatabases oldVersion["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", newVersion["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "])"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    if-le p2, p3, :cond_53

    .line 433
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal update request: can\'t downgrade from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Did you forget to wipe data?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 436
    :cond_53
    return-void
.end method
