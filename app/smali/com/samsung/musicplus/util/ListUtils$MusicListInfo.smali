.class public Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;
.super Ljava/lang/Object;
.source "ListUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ListUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MusicListInfo"
.end annotation


# instance fields
.field public noItemTextId:I

.field public numberOfTextId:I

.field public queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

.field public showIndexView:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
