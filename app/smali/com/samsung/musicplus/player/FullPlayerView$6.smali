.class Lcom/samsung/musicplus/player/FullPlayerView$6;
.super Ljava/lang/Object;
.source "FullPlayerView.java"

# interfaces
.implements Lcom/samsung/musicplus/player/NowPlayingCursorLoader$OnQueryCompleteListener;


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
    .line 523
    iput-object p1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNowPlayingQueryComplete(Lcom/samsung/musicplus/player/NowPlayingCursor;)V
    .registers 8
    .param p1, "c"    # Lcom/samsung/musicplus/player/NowPlayingCursor;

    .prologue
    .line 526
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    if-eqz v1, :cond_76

    .line 527
    const/4 v0, 0x0

    .line 528
    .local v0, "old":Landroid/database/Cursor;
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1600(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    move-result-object v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1600(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryCursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 529
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1600(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/musicplus/glwidget/GLGalleryCursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    .line 531
    :cond_27
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    new-instance v2, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    iget-object v3, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    iget-object v3, v3, Lcom/samsung/musicplus/player/PlayerView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0c00a9

    const v5, 0x7f0c00aa

    invoke-direct {v2, v3, p1, v4, v5}, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;II)V

    invoke-static {v1, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1602(Lcom/samsung/musicplus/player/FullPlayerView;Lcom/samsung/musicplus/player/GLAlbumArtAdapter;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    .line 534
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1600(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1700(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;->setAlbArtUriListener(Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;)V

    .line 535
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1500(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/glwidget/GLGalleryView;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1600(Lcom/samsung/musicplus/player/FullPlayerView;)Lcom/samsung/musicplus/player/GLAlbumArtAdapter;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/samsung/musicplus/glwidget/GLGalleryView;->setAdapter(Lcom/samsung/musicplus/glwidget/GLGalleryAdapter;)V

    .line 538
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1802(Lcom/samsung/musicplus/player/FullPlayerView;Z)Z

    .line 540
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {v1}, Lcom/samsung/musicplus/player/FullPlayerView;->access$1900(Lcom/samsung/musicplus/player/FullPlayerView;)V

    .line 541
    if-eqz v0, :cond_6d

    .line 542
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 549
    :cond_6d
    iget-object v1, p0, Lcom/samsung/musicplus/player/FullPlayerView$6;->this$0:Lcom/samsung/musicplus/player/FullPlayerView;

    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/player/FullPlayerView;->updateAlbumArt(I)V

    .line 551
    .end local v0    # "old":Landroid/database/Cursor;
    :cond_76
    return-void
.end method
