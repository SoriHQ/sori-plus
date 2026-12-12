.class public Lcom/samsung/library/music/audio/MediaFileCompat;
.super Ljava/lang/Object;
.source "MediaFileCompat.java"


# static fields
.field public static final FILE_TYPE_IMY:I = 0xe

.field public static final FILE_TYPE_MID:I = 0xc

.field public static final FILE_TYPE_SMF:I = 0xd


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFileType(Ljava/lang/String;)I
    .registers 2
    .param p0, "mime"    # Ljava/lang/String;

    .prologue
    .line 14
    invoke-static {p0}, Lcom/sori/shim/S;->MediaFile_getFileTypeForMimeType(Ljava/lang/String;)I

    move-result v0

    return v0
.end method
