.class public Lcom/samsung/musicplus/provider/MusicContents$MediaType;
.super Ljava/lang/Object;
.source "MusicContents.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/provider/MusicContents;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaType"
.end annotation


# static fields
.field public static final MEDIA_LOCAL:I = 0x10001

.field public static final STATUS_LOCAL:I = 0x1

.field public static final TYPE_MEDIA:I = 0x10000

.field public static final TYPE_NONE:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
