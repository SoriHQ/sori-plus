.class public Lcom/samsung/musicplus/widget/RemoteViewBuilder;
.super Ljava/lang/Object;
.source "RemoteViewBuilder.java"


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mRemoteView:Landroid/widget/RemoteViews;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layoutId"    # I

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    .line 55
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->createRemoteview(I)V

    .line 56
    return-void
.end method

.method private createRemoteview(I)V
    .registers 4
    .param p1, "layoutId"    # I

    .prologue
    .line 59
    new-instance v0, Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    .line 60
    return-void
.end method


# virtual methods
.method public build()Landroid/widget/RemoteViews;
    .registers 2

    .prologue
    .line 68
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .prologue
    .line 77
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method protected getPlayerServiceIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "action"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 107
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 108
    .local v0, "i":Landroid/content/Intent;
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const-class v3, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 109
    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    invoke-static {v1, v4, v0, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    return-object v1
.end method

.method public setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 5
    .param p1, "album"    # Landroid/graphics/Bitmap;

    .prologue
    const v2, 0x7f0a0049

    .line 121
    if-nez p1, :cond_e

    .line 122
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f020029

    invoke-virtual {v0, v2, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 128
    :goto_d
    return-object p0

    .line 125
    :cond_e
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v2, p1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    goto :goto_d
.end method

.method protected setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 5

    .prologue
    .line 86
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a00b7

    iget-object v2, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const-string v3, "com.samsung.musicplus.musicservicecommand.togglepause"

    invoke-virtual {p0, v2, v3}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->getPlayerServiceIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 89
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a00b6

    iget-object v2, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const-string v3, "com.samsung.musicplus.musicservicecommand.previous"

    invoke-virtual {p0, v2, v3}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->getPlayerServiceIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 92
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a00b8

    iget-object v2, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const-string v3, "com.samsung.musicplus.musicservicecommand.next"

    invoke-virtual {p0, v2, v3}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->getPlayerServiceIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 95
    return-object p0
.end method

.method public setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 5
    .param p1, "listType"    # I

    .prologue
    const/4 v2, 0x0

    .line 161
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a00b8

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 162
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a00b6

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 163
    return-object p0
.end method

.method public setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 7
    .param p1, "listType"    # I
    .param p2, "isPlaying"    # Z

    .prologue
    const v3, 0x7f0a00b7

    .line 139
    if-eqz p2, :cond_1c

    .line 140
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200de

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 142
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0086

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    .line 151
    :goto_1b
    return-object p0

    .line 145
    :cond_1c
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200df

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 147
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    const v2, 0x7f0e0085

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    goto :goto_1b
.end method

.method public setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 8
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "artist"    # Ljava/lang/String;

    .prologue
    const v4, 0x7f0a0095

    const v3, 0x7f0a0096

    .line 174
    if-eqz p1, :cond_1b

    if-eqz p2, :cond_1b

    .line 175
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v4, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 176
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v3, p2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 177
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const/4 v1, 0x0

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 184
    :goto_1a
    return-object p0

    .line 179
    :cond_1b
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e00b0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 181
    iget-object v0, p0, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const/4 v1, 0x4

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_1a
.end method

.method public updateExtraButtons(II)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 3
    .param p1, "shuffle"    # I
    .param p2, "repeat"    # I

    .prologue
    .line 195
    return-object p0
.end method
