.class Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;
.super Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;
.source "MusicAppWidgetProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MusicWidgetRemoteViewBuilder"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layoutId"    # I

    .prologue
    .line 288
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    .line 289
    return-void
.end method

.method private updateRepeatBtn(I)V
    .registers 6
    .param p1, "repeat"    # I

    .prologue
    const v3, 0x7f0a010a

    .line 338
    packed-switch p1, :pswitch_data_4c

    .line 360
    :goto_6
    return-void

    .line 340
    :pswitch_7
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200e2

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 342
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    goto :goto_6

    .line 346
    :pswitch_1e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200e1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 348
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    goto :goto_6

    .line 352
    :pswitch_35
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200e3

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 354
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const v2, 0x7f0e008c

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    goto :goto_6

    .line 338
    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_35
        :pswitch_1e
        :pswitch_7
    .end packed-switch
.end method

.method private updateShuffleBtn(I)V
    .registers 6
    .param p1, "shuffle"    # I

    .prologue
    const v3, 0x7f0a0109

    .line 363
    packed-switch p1, :pswitch_data_36

    .line 380
    :goto_6
    return-void

    .line 365
    :pswitch_7
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200e4

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 367
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0089

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    goto :goto_6

    .line 372
    :pswitch_1e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200e5

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 374
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0088

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    goto :goto_6

    .line 363
    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_7
        :pswitch_1e
    .end packed-switch
.end method


# virtual methods
.method public setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 3
    .param p1, "album"    # Landroid/graphics/Bitmap;

    .prologue
    .line 305
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->showProgress(Z)V

    .line 306
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 5

    .prologue
    .line 293
    invoke-super {p0}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 294
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a0109

    iget-object v2, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const-string v3, "com.samsung.musicplus.musicservicecommand.shuffle"

    invoke-virtual {p0, v2, v3}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->getPlayerServiceIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 297
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a010a

    iget-object v2, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const-string v3, "com.samsung.musicplus.musicservicecommand.repeat"

    invoke-virtual {p0, v2, v3}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->getPlayerServiceIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 300
    return-object p0
.end method

.method public setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 3
    .param p1, "listType"    # I

    .prologue
    .line 316
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 4
    .param p1, "listType"    # I
    .param p2, "isPlaying"    # Z

    .prologue
    .line 311
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 4
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "artist"    # Ljava/lang/String;

    .prologue
    .line 321
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    return-object v0
.end method

.method public updateExtraButtons(II)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 3
    .param p1, "shuffle"    # I
    .param p2, "repeat"    # I

    .prologue
    .line 332
    invoke-direct {p0, p1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->updateShuffleBtn(I)V

    .line 333
    invoke-direct {p0, p2}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->updateRepeatBtn(I)V

    .line 334
    return-object p0
.end method
