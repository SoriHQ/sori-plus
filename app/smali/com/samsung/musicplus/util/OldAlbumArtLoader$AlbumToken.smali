.class Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;
.super Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;
.source "OldAlbumArtLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/OldAlbumArtLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlbumToken"
.end annotation


# instance fields
.field d:Landroid/graphics/drawable/Drawable;

.field defaultAlbumRes:I

.field isListView:Z

.field iv:Landroid/widget/ImageView;

.field needCache:Z

.field final synthetic this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

.field wait:Z


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 555
    iput-object p1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V

    .line 576
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->needCache:Z

    .line 578
    iput-boolean v1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;->isListView:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader;
    .param p2, "x1"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;

    .prologue
    .line 555
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$AlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V

    return-void
.end method
