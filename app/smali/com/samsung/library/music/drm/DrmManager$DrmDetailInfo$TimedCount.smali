.class public Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
.super Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
.source "DrmManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TimedCount"
.end annotation


# instance fields
.field public available:Ljava/lang/String;

.field public expiry:Ljava/lang/String;

.field public max:Ljava/lang/String;

.field public remain:Ljava/lang/String;

.field public start:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 1576
    invoke-direct {p0}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;-><init>()V

    return-void
.end method
