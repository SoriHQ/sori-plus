.class Lcom/samsung/musicplus/bitmapcache/BitmapCache$2;
.super Landroid/util/LruCache;
.source "BitmapCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/bitmapcache/BitmapCache;-><init>(Landroid/content/Context;Lcom/samsung/musicplus/bitmapcache/BitmapCache$Loader;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache",
        "<",
        "Landroid/net/Uri;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/bitmapcache/BitmapCache;I)V
    .registers 3
    .param p2, "x0"    # I

    .prologue
    .line 147
    iput-object p1, p0, Lcom/samsung/musicplus/bitmapcache/BitmapCache$2;->this$0:Lcom/samsung/musicplus/bitmapcache/BitmapCache;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected sizeOf(Landroid/net/Uri;Landroid/graphics/Bitmap;)I
    .registers 4
    .param p1, "key"    # Landroid/net/Uri;
    .param p2, "value"    # Landroid/graphics/Bitmap;

    .prologue
    .line 150
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v0

    return v0
.end method

.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 147
    check-cast p1, Landroid/net/Uri;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Landroid/graphics/Bitmap;

    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p0, p1, p2}, Lcom/samsung/musicplus/bitmapcache/BitmapCache$2;->sizeOf(Landroid/net/Uri;Landroid/graphics/Bitmap;)I

    move-result v0

    return v0
.end method
