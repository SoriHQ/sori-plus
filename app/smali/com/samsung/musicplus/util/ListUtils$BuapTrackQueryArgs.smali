.class public Lcom/samsung/musicplus/util/ListUtils$BuapTrackQueryArgs;
.super Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;
.source "ListUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ListUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BuapTrackQueryArgs"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 811
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/util/ListUtils$TrackQueryArgs;-><init>(Ljava/lang/String;)V

    .line 812
    return-void
.end method
