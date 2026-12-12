.class public Lcom/samsung/musicplus/provider/MusicPlusProvider;
.super Landroid/content/ContentProvider;
.source "MusicPlusProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;
    }
.end annotation


# static fields
.field public static final ALBUM_ART_AUTHORITYY:Ljava/lang/String; = "com.sori.music.library.albumart"

.field public static final ALBUM_ART_CONTENT_URI:Landroid/net/Uri;

.field public static final ALBUM_ART_CONTENT_URI_STRING:Ljava/lang/String; = "content://com.sori.music.library.albumart/"

.field public static final LOG_TAG:Ljava/lang/String; = "MusicPlusProvider"

.field private static final PRIMARY_DATABASE_NAME:Ljava/lang/String; = "musicplus.db"


# instance fields
.field protected mDatabase:Landroid/database/sqlite/SQLiteDatabase;

.field private mManagedProviders:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 78
    const-string v0, "content://com.sori.music.library.albumart/"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->ALBUM_ART_CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 68
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    .line 80
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    .line 376
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/provider/MusicPlusProvider;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/provider/MusicPlusProvider;

    .prologue
    .line 68
    iget-object v0, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    return-object v0
.end method

.method private isMatchedUri(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;)Z
    .registers 5
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    .line 364
    invoke-interface {p1, p2}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->matchUri(Landroid/net/Uri;)I

    move-result v0

    .line 365
    .local v0, "match":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    const/4 v1, 0x1

    :goto_8
    return v1

    :cond_9
    const/4 v1, 0x0

    goto :goto_8
.end method


# virtual methods
.method public bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .registers 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # [Landroid/content/ContentValues;

    .prologue
    .line 160
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 161
    .local v3, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-direct {p0, v3, p1}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->isMatchedUri(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 162
    const/4 v4, 0x0

    .line 163
    .local v4, "ret":I
    const/4 v2, 0x0

    .line 168
    .local v2, "obj":Ljava/lang/Object;
    invoke-interface {v3}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->getProvider()Landroid/content/ContentProvider;

    move-result-object v0

    .line 169
    .local v0, "cp":Landroid/content/ContentProvider;
    if-eqz v0, :cond_24

    .line 170
    invoke-virtual {v0, p1, p2}, Landroid/content/ContentProvider;->bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result v4

    .line 176
    :cond_24
    return v4

    .line 179
    .end local v0    # "cp":Landroid/content/ContentProvider;
    .end local v2    # "obj":Ljava/lang/Object;
    .end local v3    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .end local v4    # "ret":I
    :cond_25
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "bulkInsert : URI is not matched!"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 11
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .prologue
    .line 113
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 114
    .local v3, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-direct {p0, v3, p1}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->isMatchedUri(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 115
    const/4 v4, 0x0

    .line 116
    .local v4, "ret":I
    const/4 v2, 0x0

    .line 121
    .local v2, "obj":Ljava/lang/Object;
    invoke-interface {v3}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->getProvider()Landroid/content/ContentProvider;

    move-result-object v0

    .line 122
    .local v0, "cp":Landroid/content/ContentProvider;
    if-eqz v0, :cond_24

    .line 123
    invoke-virtual {v0, p1, p2, p3}, Landroid/content/ContentProvider;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    .line 129
    :cond_24
    return v4

    .line 132
    .end local v0    # "cp":Landroid/content/ContentProvider;
    .end local v2    # "obj":Ljava/lang/Object;
    .end local v3    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .end local v4    # "ret":I
    :cond_25
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "delete : URI is not matched!"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 225
    iget-object v3, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 226
    .local v2, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-direct {p0, v2, p1}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->isMatchedUri(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 227
    invoke-interface {v2}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->getProvider()Landroid/content/ContentProvider;

    move-result-object v0

    .line 228
    .local v0, "cp":Landroid/content/ContentProvider;
    if-eqz v0, :cond_6

    .line 229
    invoke-virtual {v0, p1}, Landroid/content/ContentProvider;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 233
    .end local v0    # "cp":Landroid/content/ContentProvider;
    .end local v2    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    :cond_23
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "update : URI is not matched!"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 137
    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 138
    .local v2, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-direct {p0, v2, p1}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->isMatchedUri(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 139
    const/4 v3, 0x0

    .line 144
    .local v3, "ret":Landroid/net/Uri;
    invoke-interface {v2}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->getProvider()Landroid/content/ContentProvider;

    move-result-object v0

    .line 145
    .local v0, "cp":Landroid/content/ContentProvider;
    if-eqz v0, :cond_23

    .line 146
    invoke-virtual {v0, p1, p2}, Landroid/content/ContentProvider;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v3

    .line 152
    :cond_23
    return-object v3

    .line 155
    .end local v0    # "cp":Landroid/content/ContentProvider;
    .end local v2    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .end local v3    # "ret":Landroid/net/Uri;
    :cond_24
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "insert : URI is not matched!"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method public onCreate()Z
    .registers 8

    .prologue
    .line 87
    new-instance v3, Lcom/samsung/musicplus/provider/MusicProvider;

    invoke-direct {v3}, Lcom/samsung/musicplus/provider/MusicProvider;-><init>()V

    .line 89
    .local v3, "music":Lcom/samsung/musicplus/provider/MusicProvider;
    new-instance v2, Landroid/content/pm/ProviderInfo;

    invoke-direct {v2}, Landroid/content/pm/ProviderInfo;-><init>()V

    .line 90
    .local v2, "info":Landroid/content/pm/ProviderInfo;
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getReadPermission()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    .line 91
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getWritePermission()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Landroid/content/pm/ProviderInfo;->writePermission:Ljava/lang/String;

    .line 92
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getPathPermissions()[Landroid/content/pm/PathPermission;

    move-result-object v5

    iput-object v5, v2, Landroid/content/pm/ProviderInfo;->pathPermissions:[Landroid/content/pm/PathPermission;

    .line 96
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v3, v5, v2}, Landroid/content/ContentProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V

    .line 98
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    new-instance v0, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "musicplus.db"

    invoke-direct {v0, p0, v5, v6}, Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;-><init>(Lcom/samsung/musicplus/provider/MusicPlusProvider;Landroid/content/Context;Ljava/lang/String;)V

    .line 103
    .local v0, "helper":Lcom/samsung/musicplus/provider/MusicPlusProvider$MusicPlusDatabaseHelper;
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    iput-object v5, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    .line 105
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_3f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 106
    .local v4, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    iget-object v5, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mDatabase:Landroid/database/sqlite/SQLiteDatabase;

    invoke-interface {v4, v5}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->onDatabaseCreated(Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_3f

    .line 108
    .end local v4    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    :cond_51
    const/4 v5, 0x1

    return v5
.end method

.method protected onPostBulkInsert(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;I[Landroid/content/ContentValues;Ljava/lang/Object;)V
    .registers 6
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "result"    # I
    .param p4, "values"    # [Landroid/content/ContentValues;
    .param p5, "obj"    # Ljava/lang/Object;

    .prologue
    .line 355
    return-void
.end method

.method protected onPostDelete(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;ILjava/lang/Object;)V
    .registers 5
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "deletedCnt"    # I
    .param p4, "obj"    # Ljava/lang/Object;

    .prologue
    .line 298
    return-void
.end method

.method protected onPostInsert(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;Landroid/net/Uri;Landroid/content/ContentValues;)V
    .registers 5
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "result"    # Landroid/net/Uri;
    .param p4, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 322
    return-void
.end method

.method protected onPostUpdate(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;Landroid/content/ContentValues;I)V
    .registers 5
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "values"    # Landroid/content/ContentValues;
    .param p4, "updatedCnt"    # I

    .prologue
    .line 276
    return-void
.end method

.method protected onPreBulkInsert(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;[Landroid/content/ContentValues;)Ljava/lang/Object;
    .registers 5
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "values"    # [Landroid/content/ContentValues;

    .prologue
    .line 333
    const/4 v0, 0x0

    return-object v0
.end method

.method protected onPreDelete(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .prologue
    .line 287
    const/4 v0, 0x0

    return-object v0
.end method

.method protected onPreInsert(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;Landroid/content/ContentValues;)V
    .registers 4
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "values"    # Landroid/content/ContentValues;

    .prologue
    .line 310
    return-void
.end method

.method protected onPreUpdate(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6
    .param p1, "provider"    # Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "values"    # Landroid/content/ContentValues;
    .param p4, "selection"    # Ljava/lang/String;
    .param p5, "selectionArgs"    # [Ljava/lang/String;

    .prologue
    .line 261
    invoke-interface {p1, p2}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->matchUri(Landroid/net/Uri;)I

    .line 265
    return-void
.end method

.method public openTypedAssetFile(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;
    .registers 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "mimeTypeFilter"    # Ljava/lang/String;
    .param p3, "opts"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .prologue
    .line 241
    const/4 v2, 0x0

    .line 243
    .local v2, "destUri":Landroid/net/Uri;
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 245
    .local v0, "albumId":J
    const-string v3, "MusicPlusProvider"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "openTypedAssetFile : album - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-gtz v3, :cond_29

    .line 249
    const/4 v3, 0x0

    .line 256
    :goto_28
    return-object v3

    .line 251
    :cond_29
    const-string v3, "content://media/external/audio/albumart"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-static {v3, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v2

    .line 256
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v2, p2, p3}, Landroid/content/ContentResolver;->openTypedAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v3

    goto :goto_28
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 14
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .prologue
    .line 185
    iget-object v1, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .local v6, "i$":Ljava/util/Iterator;
    :cond_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 186
    .local v7, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-direct {p0, v7, p1}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->isMatchedUri(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 187
    invoke-interface {v7}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->getProvider()Landroid/content/ContentProvider;

    move-result-object v0

    .line 188
    .local v0, "cp":Landroid/content/ContentProvider;
    if-eqz v0, :cond_6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 189
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentProvider;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1

    .line 194
    .end local v0    # "cp":Landroid/content/ContentProvider;
    .end local v7    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    :cond_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "query : URI is not matched!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 11
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .prologue
    .line 199
    iget-object v4, p0, Lcom/samsung/musicplus/provider/MusicPlusProvider;->mManagedProviders:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;

    .line 200
    .local v2, "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    invoke-direct {p0, v2, p1}, Lcom/samsung/musicplus/provider/MusicPlusProvider;->isMatchedUri(Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;Landroid/net/Uri;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 201
    const/4 v3, 0x0

    .line 207
    .local v3, "ret":I
    invoke-interface {v2}, Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;->getProvider()Landroid/content/ContentProvider;

    move-result-object v0

    .line 208
    .local v0, "cp":Landroid/content/ContentProvider;
    if-eqz v0, :cond_23

    .line 209
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/content/ContentProvider;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 217
    :cond_23
    return v3

    .line 220
    .end local v0    # "cp":Landroid/content/ContentProvider;
    .end local v2    # "provider":Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
    .end local v3    # "ret":I
    :cond_24
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "update : URI is not matched!"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
.end method
