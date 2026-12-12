.class Lcom/samsung/musicplus/util/AlbumArtLoader$Holder;
.super Ljava/lang/Object;
.source "AlbumArtLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/AlbumArtLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field public static final mInstance:Lcom/samsung/musicplus/util/IAlbumArtLoader;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 43
    new-instance v0, Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/OldAlbumArtLoader;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/util/AlbumArtLoader$Holder;->mInstance:Lcom/samsung/musicplus/util/IAlbumArtLoader;

    .line 45
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
