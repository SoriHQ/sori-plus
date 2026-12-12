.class Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;
.super Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;
.source "OldAlbumArtLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/OldAlbumArtLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ExternalAlbumToken"
.end annotation


# instance fields
.field handler:Landroid/os/Handler;

.field final synthetic this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V
    .registers 3

    .prologue
    .line 581
    iput-object p1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader;
    .param p2, "x1"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;

    .prologue
    .line 581
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$ExternalAlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V

    return-void
.end method
