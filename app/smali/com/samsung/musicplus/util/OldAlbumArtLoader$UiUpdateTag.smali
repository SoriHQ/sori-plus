.class Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;
.super Ljava/lang/Object;
.source "OldAlbumArtLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/OldAlbumArtLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UiUpdateTag"
.end annotation


# instance fields
.field artKey:Ljava/lang/Object;

.field d:Landroid/graphics/drawable/Drawable;

.field defaultAlbumRes:I

.field iv:Landroid/widget/ImageView;

.field showAnimation:Z

.field final synthetic this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V
    .registers 3

    .prologue
    .line 530
    iput-object p1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 552
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;->showAnimation:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader;
    .param p2, "x1"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;

    .prologue
    .line 530
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$UiUpdateTag;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V

    return-void
.end method
