.class Lcom/samsung/musicplus/provider/MusicProvider$MusicDBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "MusicProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/provider/MusicProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MusicDBHelper"
.end annotation


# instance fields
.field final mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/samsung/musicplus/provider/MusicProvider;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/provider/MusicProvider;Landroid/content/Context;)V
    .registers 6
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 368
    iput-object p1, p0, Lcom/samsung/musicplus/provider/MusicProvider$MusicDBHelper;->this$0:Lcom/samsung/musicplus/provider/MusicProvider;

    .line 369
    const-string v0, "music_player.db"

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {p0, p2, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 370
    iput-object p2, p0, Lcom/samsung/musicplus/provider/MusicProvider$MusicDBHelper;->mContext:Landroid/content/Context;

    .line 371
    const-string v0, "MusicDBHelper"

    const-string v1, "()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 5
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 378
    const-string v0, "MusicDBHelper"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider$MusicDBHelper;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const/4 v2, 0x2

    # invokes: Lcom/samsung/musicplus/provider/MusicProvider;->updateDatabase(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V
    invoke-static {v0, p1, v1, v2}, Lcom/samsung/musicplus/provider/MusicProvider;->access$000(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 381
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 6
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 386
    const-string v0, "MusicDBHelper"

    const-string v1, "onUpgrade"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicProvider$MusicDBHelper;->mContext:Landroid/content/Context;

    # invokes: Lcom/samsung/musicplus/provider/MusicProvider;->updateDatabase(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V
    invoke-static {v0, p1, p2, p3}, Lcom/samsung/musicplus/provider/MusicProvider;->access$000(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 389
    return-void
.end method
