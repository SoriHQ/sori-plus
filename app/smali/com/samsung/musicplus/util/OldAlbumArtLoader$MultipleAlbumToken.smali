.class Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;
.super Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;
.source "OldAlbumArtLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/OldAlbumArtLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MultipleAlbumToken"
.end annotation


# instance fields
.field defaultAlbumRes:I

.field iv:[Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V
    .registers 3

    .prologue
    .line 614
    iput-object p1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader;
    .param p2, "x1"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;

    .prologue
    .line 614
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$MultipleAlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V

    return-void
.end method
