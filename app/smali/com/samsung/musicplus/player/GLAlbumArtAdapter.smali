.class public Lcom/samsung/musicplus/player/GLAlbumArtAdapter;
.super Lcom/samsung/musicplus/glwidget/GLGalleryCursorAdapter;
.source "GLAlbumArtAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;
    }
.end annotation


# instance fields
.field private mDx:I

.field private mDy:I

.field private mListener:Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/Cursor;II)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "dxDimens"    # I
    .param p4, "dyDimens"    # I

    .prologue
    .line 28
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/glwidget/GLGalleryCursorAdapter;-><init>(Landroid/database/Cursor;)V

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;->mDx:I

    .line 30
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;->mDy:I

    .line 31
    return-void
.end method


# virtual methods
.method protected bindView(Landroid/content/Context;Landroid/view/View;Landroid/database/Cursor;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "view"    # Landroid/view/View;
    .param p3, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 40
    return-void
.end method

.method protected getAlbArtUri(Landroid/content/Context;Landroid/database/Cursor;)Landroid/net/Uri;
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 44
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->getListType()I

    move-result v1

    invoke-static {v1}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtWorkUri(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 45
    .local v0, "uri":Landroid/net/Uri;
    const-string v1, "album_id"

    invoke-interface {p2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p2, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;->mListener:Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

    if-eqz v1, :cond_28

    .line 48
    iget-object v1, p0, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;->mListener:Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

    invoke-interface {p2}, Landroid/database/Cursor;->getPosition()I

    move-result v2

    invoke-interface {v1, v2, v0}, Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;->getAlbArtUri(ILandroid/net/Uri;)V

    .line 50
    :cond_28
    return-object v0
.end method

.method protected getMarkerViewCount(Landroid/content/Context;Landroid/database/Cursor;)I
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 55
    const/4 v0, 0x1

    return v0
.end method

.method public setAlbArtUriListener(Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;)V
    .registers 2
    .param p1, "listener"    # Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

    .prologue
    .line 34
    iput-object p1, p0, Lcom/samsung/musicplus/player/GLAlbumArtAdapter;->mListener:Lcom/samsung/musicplus/player/GLAlbumArtAdapter$OnGetAlbumArtUriListener;

    .line 35
    return-void
.end method

.method protected updateMarkerViews(Landroid/content/Context;Landroid/database/Cursor;[Lcom/samsung/musicplus/glwidget/GLGalleryView$MarkerViewInfo;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "markers"    # [Lcom/samsung/musicplus/glwidget/GLGalleryView$MarkerViewInfo;

    .prologue
    .line 60
    const/4 v0, 0x0

    aget-object v0, p3, v0

    const/4 v1, -0x1

    iput v1, v0, Lcom/samsung/musicplus/glwidget/GLGalleryView$MarkerViewInfo;->resourceId:I

    .line 61
    return-void
.end method
