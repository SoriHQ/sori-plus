.class Lcom/samsung/musicplus/player/FullPlayerView$5;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/player/FullPlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/FullPlayerView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/FullPlayerView;)V
    .registers 2

    .prologue
    .line 516
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$5;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAlbArtUri(ILandroid/net/Uri;)V
    .registers 4
    .param p1, "position"    # I
    .param p2, "uri"    # Landroid/net/Uri;

    .prologue
    .line 519
    iget-object v0, p0, Lcom/samsung/musicplus/player/FullPlayerView$5;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v0}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1400(Lcom/samsung/musicplus/player/FullPlayerView;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 520
    return-void
.end method
