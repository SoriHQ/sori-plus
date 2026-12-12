.class public Lcom/samsung/library/music/drm/DrmManager$OptionInfo;
.super Ljava/lang/Object;
.source "DrmManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/library/music/drm/DrmManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OptionInfo"
.end annotation


# instance fields
.field public ringtone:Z

.field public share:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 2008
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2017
    iput-boolean v0, p0, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;->ringtone:Z

    .line 2026
    iput-boolean v0, p0, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;->share:Z

    return-void
.end method
