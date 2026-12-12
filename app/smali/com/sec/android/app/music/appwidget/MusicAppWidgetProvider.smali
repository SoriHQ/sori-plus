.class public Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;
.super Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;
.source "MusicAppWidgetProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;
    }
.end annotation


# static fields
.field public static final ACTION_CLICK_LIST:Ljava/lang/String; = "com.samsung.musicplus.appwidget.CLICK_LIST"

.field public static final EXTRA_LIST:Ljava/lang/String; = "list"

.field public static final EXTRA_SELELTED_ID:Ljava/lang/String; = "_id"

.field public static final EXTRA_SELELTED_POSITION:Ljava/lang/String; = "selcted_postion"

.field private static final TAG:Ljava/lang/String; = "MusicWidget"

.field private static sInstance:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;


# instance fields
.field private mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;-><init>()V

    .line 285
    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;
    .registers 2

    .prologue
    .line 63
    const-class v1, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->sInstance:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    if-nez v0, :cond_e

    .line 64
    new-instance v0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    invoke-direct {v0}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;-><init>()V

    sput-object v0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->sInstance:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    .line 66
    :cond_e
    sget-object v0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->sInstance:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v1

    return-object v0

    .line 63
    :catchall_12
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private onListItemClicked(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 126
    const-string v6, "_id"

    const-wide/16 v7, -0x1

    invoke-virtual {p2, v6, v7, v8}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    .line 127
    .local v0, "audioId":J
    const-string v6, "selcted_postion"

    const/4 v7, 0x0

    invoke-virtual {p2, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 128
    .local v4, "position":I
    const-string v6, "MusicWidget"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onReceive ACTION_CLICK_LIST audioId : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " position : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    invoke-static {}, Lcom/samsung/musicplus/service/PlayerService;->getInstance()Lcom/samsung/musicplus/service/PlayerService;

    move-result-object v5

    .line 132
    .local v5, "s":Lcom/samsung/musicplus/service/PlayerService;
    if-eqz v5, :cond_3f

    invoke-virtual {v5}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v6

    cmp-long v6, v0, v6

    if-eqz v6, :cond_64

    .line 134
    :cond_3f
    const-string v6, "list"

    invoke-virtual {p2, v6}, Landroid/content/Intent;->getLongArrayExtra(Ljava/lang/String;)[J

    move-result-object v3

    .line 136
    .local v3, "list":[J
    new-instance v2, Landroid/content/Intent;

    const-string v6, "com.samsung.musicplus.intent.action.PLAY_WIDGET_LIST"

    invoke-direct {v2, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 137
    .local v2, "i":Landroid/content/Intent;
    new-instance v6, Landroid/content/ComponentName;

    const-class v7, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v6, p1, v7}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v6}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 138
    const-string v6, "list"

    invoke-virtual {v2, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    .line 139
    const-string v6, "listPosition"

    invoke-virtual {v2, v6, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 140
    invoke-virtual {p1, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 146
    .end local v3    # "list":[J
    :goto_63
    return-void

    .line 142
    .end local v2    # "i":Landroid/content/Intent;
    :cond_64
    new-instance v2, Landroid/content/Intent;

    const-string v6, "com.samsung.musicplus.musicservicecommand.togglepause"

    invoke-direct {v2, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 143
    .restart local v2    # "i":Landroid/content/Intent;
    new-instance v6, Landroid/content/ComponentName;

    const-class v7, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v6, p1, v7}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v6}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 144
    invoke-virtual {p1, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_63
.end method

.method private updateWidgetList(Landroid/content/Context;Landroid/widget/RemoteViews;[I)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "v"    # Landroid/widget/RemoteViews;
    .param p3, "appWidgetIds"    # [I

    .prologue
    const/4 v4, 0x1

    const v5, 0x7f0a010b

    .line 258
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/sec/android/app/music/appwidget/WidgetListService;

    invoke-direct {v0, p1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 262
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {v0, v4}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 264
    invoke-virtual {p2, v5, v0}, Landroid/widget/RemoteViews;->setRemoteAdapter(ILandroid/content/Intent;)V

    .line 265
    const v3, 0x7f0a010c

    invoke-virtual {p2, v5, v3}, Landroid/widget/RemoteViews;->setEmptyView(II)V

    .line 270
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    invoke-direct {v1, p1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 271
    .local v1, "onClickIntent":Landroid/content/Intent;
    const-string v3, "com.samsung.musicplus.appwidget.CLICK_LIST"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 275
    invoke-virtual {v1, v4}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 276
    const/4 v3, 0x0

    const/high16 v4, 0x8000000

    invoke-static {p1, v3, v1, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 278
    .local v2, "onClickPendingIntent":Landroid/app/PendingIntent;
    invoke-virtual {p2, v5, v2}, Landroid/widget/RemoteViews;->setPendingIntentTemplate(ILandroid/app/PendingIntent;)V

    .line 279
    return-void
.end method


# virtual methods
.method public onDeleted(Landroid/content/Context;[I)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "appWidgetIds"    # [I

    .prologue
    const/4 v8, 0x0

    .line 71
    invoke-static {}, Lcom/samsung/musicplus/service/PlayerService;->getInstance()Lcom/samsung/musicplus/service/PlayerService;

    move-result-object v4

    .line 72
    .local v4, "s":Lcom/samsung/musicplus/service/PlayerService;
    const-string v5, "MusicWidget"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onDeleted appWidgetIds length : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    array-length v7, p2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " id : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v7, p2, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " service :  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    if-nez v4, :cond_5a

    .line 78
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    .line 79
    .local v3, "mgr":Landroid/appwidget/AppWidgetManager;
    new-instance v5, Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v5}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v2

    .line 81
    .local v2, "ids":[I
    new-instance v0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    const v5, 0x7f040059

    invoke-direct {v0, p1, v5}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    .line 83
    .local v0, "builder":Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;
    const/4 v5, -0x1

    invoke-virtual {v0, v5, v8}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 86
    :try_start_53
    invoke-virtual {v0}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_5a} :catch_5e

    .line 92
    .end local v0    # "builder":Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;
    .end local v2    # "ids":[I
    .end local v3    # "mgr":Landroid/appwidget/AppWidgetManager;
    :cond_5a
    :goto_5a
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->onDeleted(Landroid/content/Context;[I)V

    .line 93
    return-void

    .line 87
    .restart local v0    # "builder":Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;
    .restart local v2    # "ids":[I
    .restart local v3    # "mgr":Landroid/appwidget/AppWidgetManager;
    :catch_5e
    move-exception v1

    .line 88
    .local v1, "e":Ljava/lang/Exception;
    const-string v5, "MusicWidget"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "notifyAppWidget : Exception occurred"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_5a
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 97
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 99
    .local v0, "action":Ljava/lang/String;
    const-string v4, "MusicWidget"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onReceive action : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const-string v4, "com.samsung.musicplus.appwidget.CLICK_LIST"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 101
    invoke-direct {p0, p1, p2}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->onListItemClicked(Landroid/content/Context;Landroid/content/Intent;)V

    .line 115
    :cond_2b
    :goto_2b
    invoke-super {p0, p1, p2}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    .line 116
    return-void

    .line 102
    :cond_2f
    const-string v4, "android.intent.action.MEDIA_SCANNER_FINISHED"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 106
    invoke-static {}, Lcom/samsung/musicplus/service/PlayerService;->getInstance()Lcom/samsung/musicplus/service/PlayerService;

    move-result-object v3

    .line 107
    .local v3, "s":Lcom/samsung/musicplus/service/PlayerService;
    if-eqz v3, :cond_43

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/PlayerService;->getListItemCount()I

    move-result v4

    if-nez v4, :cond_57

    .line 108
    :cond_43
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    .line 109
    .local v2, "mgr":Landroid/appwidget/AppWidgetManager;
    new-instance v4, Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-direct {v4, p1, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v4}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    .line 111
    .local v1, "appWidgetIds":[I
    invoke-virtual {p0, v2, v1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->updateList(Landroid/appwidget/AppWidgetManager;[I)V

    .line 113
    .end local v1    # "appWidgetIds":[I
    .end local v2    # "mgr":Landroid/appwidget/AppWidgetManager;
    :cond_57
    const-string v4, "MusicWidget"

    const-string v5, "ACTION_MEDIA_SCANNER_FINISHED"

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2b
.end method

.method public setAlbumArt(Landroid/graphics/Bitmap;)V
    .registers 4
    .param p1, "album"    # Landroid/graphics/Bitmap;

    .prologue
    .line 150
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    if-eqz v0, :cond_10

    .line 151
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 152
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    sget-object v1, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->sInstance:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    invoke-virtual {p0, v0, v1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->notifyAppWidget(Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;Ljava/lang/Object;)V

    .line 154
    :cond_10
    return-void
.end method

.method protected updateMetaInfo(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 11
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 224
    new-instance v2, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-direct {v2, p2, p5}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    .line 225
    iget-object v2, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v2}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->setButtons()Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getArtist()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 226
    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getListType()I

    move-result v1

    .line 227
    .local v1, "listType":I
    iget-object v2, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v3

    invoke-virtual {v2, v1, v3}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v3

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getRepeat()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->updateExtraButtons(II)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 230
    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->isLocalMediaTrack()Z

    move-result v2

    if-nez v2, :cond_4d

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->isPreparing()Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 231
    iget-object v2, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 232
    iget-object v2, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->showProgress(Z)V

    .line 236
    :cond_4d
    iget-object v2, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v2}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v2

    invoke-direct {p0, p2, v2, p4}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->updateWidgetList(Landroid/content/Context;Landroid/widget/RemoteViews;[I)V

    .line 241
    :try_start_56
    iget-object v2, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v2}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v2

    invoke-virtual {p3, p4, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_5f} :catch_60

    .line 246
    :goto_5f
    return-void

    .line 242
    :catch_60
    move-exception v0

    .line 243
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "MusicWidget"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "notifyAppWidget : Exception occurred"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_5f
.end method

.method protected updatePlayStatus(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 10
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 159
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    if-nez v1, :cond_b

    .line 160
    new-instance v1, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-direct {v1, p2, p5}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    .line 163
    :cond_b
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getListType()I

    move-result v2

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 165
    :try_start_18
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v1

    invoke-virtual {p3, p4, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_21} :catch_22

    .line 170
    :goto_21
    return-void

    .line 166
    :catch_22
    move-exception v0

    .line 167
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "MusicWidget"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "notifyAppWidget : Exception occurred"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_21
.end method

.method protected updateProgress(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[IIZ)V
    .registers 11
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I
    .param p6, "value"    # Z

    .prologue
    .line 207
    if-nez p6, :cond_1b

    .line 208
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    if-nez v1, :cond_d

    .line 209
    new-instance v1, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-direct {v1, p2, p5}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    .line 211
    :cond_d
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v1, p6}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->showProgress(Z)V

    .line 213
    :try_start_12
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v1

    invoke-virtual {p3, p4, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_1b} :catch_1c

    .line 219
    :cond_1b
    :goto_1b
    return-void

    .line 214
    :catch_1c
    move-exception v0

    .line 215
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "MusicWidget"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "notifyAppWidget : Exception occurred"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1b
.end method

.method protected updateSettingStatus(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 10
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 175
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    if-nez v1, :cond_b

    .line 176
    new-instance v1, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-direct {v1, p2, p5}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    .line 179
    :cond_b
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v2

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getRepeat()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->updateExtraButtons(II)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 181
    :try_start_18
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v1

    invoke-virtual {p3, p4, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_21} :catch_22

    .line 186
    :goto_21
    return-void

    .line 182
    :catch_22
    move-exception v0

    .line 183
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "MusicWidget"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "notifyAppWidget : Exception occurred"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_21
.end method

.method protected updateTitles(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 10
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 191
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    if-nez v1, :cond_b

    .line 192
    new-instance v1, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-direct {v1, p2, p5}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    .line 195
    :cond_b
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 197
    :try_start_18
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->mRemoteViewBuilder:Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;

    invoke-virtual {v1}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider$MusicWidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v1

    invoke-virtual {p3, p4, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_21} :catch_22

    .line 202
    :goto_21
    return-void

    .line 198
    :catch_22
    move-exception v0

    .line 199
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "MusicWidget"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "notifyAppWidget : Exception occurred"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_21
.end method
