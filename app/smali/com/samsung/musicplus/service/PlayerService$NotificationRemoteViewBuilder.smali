.class Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;
.super Lcom/samsung/musicplus/widget/RemoteViewBuilder;
.source "PlayerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/PlayerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NotificationRemoteViewBuilder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;I)V
    .registers 5
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layoutId"    # I

    .prologue
    .line 3059
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    .line 3060
    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    .line 3061
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 3062
    return-void
.end method


# virtual methods
.method public setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 8
    .param p1, "album"    # Landroid/graphics/Bitmap;

    .prologue
    const v5, 0x7f0a00ed

    const v4, 0x7f0a00eb

    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 3124
    if-nez p1, :cond_16

    .line 3125
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v4, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 3126
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v5, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 3133
    :goto_15
    return-object p0

    .line 3128
    :cond_16
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0a00ee

    invoke-virtual {v0, v1, p1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 3129
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v4, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 3130
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    invoke-virtual {v0, v5, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_15
.end method

.method protected final setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 13

    .prologue
    const/4 v11, 0x0

    .line 3066
    invoke-super {p0}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 3068
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mContext:Landroid/content/Context;

    new-instance v8, Landroid/content/Intent;

    const-string v9, "com.samsung.musicplus.musicservicecommand.rew.down"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v11, v8, v11}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 3070
    .local v5, "rewindButtonDown":Landroid/app/PendingIntent;
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mContext:Landroid/content/Context;

    new-instance v8, Landroid/content/Intent;

    const-string v9, "com.samsung.musicplus.musicservicecommand.rew.up"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v11, v8, v11}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    .line 3073
    .local v6, "rewindButtonUp":Landroid/app/PendingIntent;
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mContext:Landroid/content/Context;

    new-instance v8, Landroid/content/Intent;

    const-string v9, "com.samsung.musicplus.musicservicecommand.ff.down"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v11, v8, v11}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 3075
    .local v1, "fastforwardButtonDown":Landroid/app/PendingIntent;
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mContext:Landroid/content/Context;

    new-instance v8, Landroid/content/Intent;

    const-string v9, "com.samsung.musicplus.musicservicecommand.ff.up"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v11, v8, v11}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 3078
    .local v2, "fastforwardButtonUp":Landroid/app/PendingIntent;
    new-instance v3, Landroid/content/Intent;

    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const-class v8, Lcom/samsung/musicplus/MusicMainActivity;

    invoke-direct {v3, v7, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3079
    .local v3, "i":Landroid/content/Intent;
    const v7, 0x14008000

    invoke-virtual {v3, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3081
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-static {v7, v11, v3, v11}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 3082
    .local v4, "launch":Landroid/app/PendingIntent;
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const v8, 0x7010002

    new-instance v9, Landroid/content/Intent;

    const-string v10, "com.samsung.musicplus.musicservicecommand.ACTION_MUSIC_CLOSE"

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v8, v9, v11}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 3085
    .local v0, "close":Landroid/app/PendingIntent;
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v8, 0x7f0a00f0

    invoke-virtual {v7, v8, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 3087
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v8, 0x7f0a00ec

    invoke-static {v7, v8, v4}, Lcom/samsung/library/music/view/RemoteViewsCompat;->setLaunchPendingIntent(Landroid/widget/RemoteViews;ILandroid/app/PendingIntent;)V

    .line 3089
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v8, 0x7f0a00ef

    invoke-static {v7, v8, v4}, Lcom/samsung/library/music/view/RemoteViewsCompat;->setLaunchPendingIntent(Landroid/widget/RemoteViews;ILandroid/app/PendingIntent;)V

    .line 3092
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mBinder:Landroid/os/IBinder;
    invoke-static {v8}, Lcom/samsung/musicplus/service/PlayerService;->access$4100(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/IBinder;

    move-result-object v8

    const v9, 0x7f0a00b6

    invoke-static {v7, v8, v9, v5, v6}, Lcom/samsung/library/music/view/RemoteViewsCompat;->setOnLongClickPendingIntent(Landroid/widget/RemoteViews;Landroid/os/IBinder;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    .line 3094
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    # getter for: Lcom/samsung/musicplus/service/PlayerService;->mBinder:Landroid/os/IBinder;
    invoke-static {v8}, Lcom/samsung/musicplus/service/PlayerService;->access$4100(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/IBinder;

    move-result-object v8

    const v9, 0x7f0a00b8

    invoke-static {v7, v8, v9, v1, v2}, Lcom/samsung/library/music/view/RemoteViewsCompat;->setOnLongClickPendingIntent(Landroid/widget/RemoteViews;Landroid/os/IBinder;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    .line 3097
    return-object p0
.end method

.method public setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 2
    .param p1, "listType"    # I

    .prologue
    .line 3117
    invoke-super {p0, p1}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 3119
    return-object p0
.end method

.method public setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 7
    .param p1, "listType"    # I
    .param p2, "isPlaying"    # Z

    .prologue
    const v3, 0x7f0a00b7

    .line 3102
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 3103
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200ae

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 3105
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const v2, 0x7f0e0086

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    .line 3112
    :goto_21
    return-object p0

    .line 3107
    :cond_22
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v1, 0x7f0200af

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 3109
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const v2, 0x7f0e0085

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    goto :goto_21
.end method

.method public setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;
    .registers 7
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "artist"    # Ljava/lang/String;

    .prologue
    const v3, 0x7f0e00c7

    .line 3138
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_14

    const-string v2, "<unknown>"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    :cond_14
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v2, v3}, Lcom/samsung/musicplus/service/PlayerService;->getString(I)Ljava/lang/String;

    move-result-object p2

    .end local p2    # "artist":Ljava/lang/String;
    :cond_1a
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3141
    .local v0, "info":Ljava/lang/StringBuilder;
    if-nez p1, :cond_33

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v1, v3}, Lcom/samsung/musicplus/service/PlayerService;->getString(I)Ljava/lang/String;

    move-result-object p1

    .end local p1    # "title":Ljava/lang/String;
    :cond_33
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3142
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->mRemoteView:Landroid/widget/RemoteViews;

    const v2, 0x7f0a0095

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 3144
    return-object p0
.end method
