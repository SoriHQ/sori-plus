.class public Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;
.super Lcom/samsung/musicplus/widget/RemoteViewBuilder;
.source "CommonServiceAppWidgetProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "WidgetRemoteViewBuilder"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layoutId"    # I

    .prologue
    .line 235
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    .line 236
    return-void
.end method


# virtual methods
.method public setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 3
    .param p1, "album"    # Landroid/graphics/Bitmap;

    .prologue
    .line 251
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 240
    invoke-super {p0}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 242
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const-class v2, Lcom/samsung/musicplus/MusicMainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 243
    .local v0, "i":Landroid/content/Intent;
    const v1, 0x8000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 244
    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v2, 0x7f0a0049

    iget-object v3, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    invoke-static {v3, v4, v0, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 246
    return-object p0
.end method

.method public setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 3
    .param p1, "listType"    # I

    .prologue
    .line 261
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 4
    .param p1, "listType"    # I
    .param p2, "isPlaying"    # Z

    .prologue
    .line 256
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 4
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "artist"    # Ljava/lang/String;

    .prologue
    .line 266
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public showProgress(Z)V
    .registers 5
    .param p1, "value"    # Z

    .prologue
    .line 275
    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v2, 0x7f0a0108

    if-eqz p1, :cond_c

    const/4 v0, 0x0

    :goto_8
    invoke-virtual {v1, v2, v0}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 276
    return-void

    .line 275
    :cond_c
    const/16 v0, 0x8

    goto :goto_8
.end method

.method public updateExtraButtons(II)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 4
    .param p1, "shuffle"    # I
    .param p2, "repeat"    # I

    .prologue
    .line 271
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->updateExtraButtons(II)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method
