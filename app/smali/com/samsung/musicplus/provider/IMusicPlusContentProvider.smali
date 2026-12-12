.class public interface abstract Lcom/samsung/musicplus/provider/IMusicPlusContentProvider;
.super Ljava/lang/Object;
.source "IMusicPlusContentProvider.java"


# virtual methods
.method public abstract getDatabase()Landroid/database/sqlite/SQLiteDatabase;
.end method

.method public abstract getProvider()Landroid/content/ContentProvider;
.end method

.method public abstract matchUri(Landroid/net/Uri;)I
.end method

.method public abstract onCreateDatabase(Landroid/database/sqlite/SQLiteDatabase;I)V
.end method

.method public abstract onDatabaseCreated(Landroid/database/sqlite/SQLiteDatabase;)V
.end method

.method public abstract onPostCreateDatabase(Landroid/database/sqlite/SQLiteDatabase;I)V
.end method

.method public abstract onPostUpgradeDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V
.end method

.method public abstract onUpgradeDatabase(Landroid/database/sqlite/SQLiteDatabase;II)V
.end method
