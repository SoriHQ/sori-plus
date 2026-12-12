.class public Lcom/samsung/library/music/storage/StorageManagerCompat;
.super Ljava/lang/Object;
.source "StorageManagerCompat.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getVolumePaths(Landroid/os/storage/StorageManager;)[Ljava/lang/String;
    .registers 2
    .param p0, "sm"    # Landroid/os/storage/StorageManager;

    .prologue
    .line 15
    invoke-static {p0}, Lcom/sori/shim/S;->StorageManager_getVolumePaths(Landroid/os/storage/StorageManager;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getVolumeState(Landroid/os/storage/StorageManager;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "sm"    # Landroid/os/storage/StorageManager;
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-static {p0, p1}, Lcom/sori/shim/S;->StorageManager_getVolumeState(Landroid/os/storage/StorageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
