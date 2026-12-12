.class Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;
.super Ljava/lang/Object;
.source "OldAlbumArtLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/OldAlbumArtLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BaseAlbumToken"
.end annotation


# instance fields
.field artKey:Ljava/lang/Object;

.field context:Landroid/content/Context;

.field size:I

.field final synthetic this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

.field uri:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V
    .registers 2

    .prologue
    .line 589
    iput-object p1, p0, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;->this$0:Lcom/samsung/musicplus/util/OldAlbumArtLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;)V
    .registers 3
    .param p1, "x0"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader;
    .param p2, "x1"    # Lcom/samsung/musicplus/util/OldAlbumArtLoader$1;

    .prologue
    .line 589
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/util/OldAlbumArtLoader$BaseAlbumToken;-><init>(Lcom/samsung/musicplus/util/OldAlbumArtLoader;)V

    return-void
.end method
