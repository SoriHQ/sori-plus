.class public Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "CommonServiceAppWidgetProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MusicAppWidget"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    .line 232
    return-void
.end method


# virtual methods
.method protected notifyAppWidget(Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;Ljava/lang/Object;)V
    .registers 10
    .param p1, "remoteViewBuilder"    # Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;
    .param p2, "instance"    # Ljava/lang/Object;

    .prologue
    .line 203
    invoke-virtual {p1}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 204
    .local v1, "context":Landroid/content/Context;
    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    .line 205
    .local v3, "mgr":Landroid/appwidget/AppWidgetManager;
    new-instance v4, Landroid/content/ComponentName;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v4}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v0

    .line 206
    .local v0, "appWidgetIds":[I
    array-length v4, v0

    if-gtz v4, :cond_19

    .line 230
    :goto_18
    return-void

    .line 222
    :cond_19
    :try_start_19
    invoke-virtual {p1}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider$WidgetRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_20} :catch_21
    .catch Ljava/lang/IllegalStateException; {:try_start_19 .. :try_end_20} :catch_3e

    goto :goto_18

    .line 223
    :catch_21
    move-exception v2

    .line 224
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    const-string v4, "MusicAppWidget"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "notifyAppWidget : IllegalArgumentException occurred"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    invoke-virtual {v2}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_18

    .line 226
    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    :catch_3e
    move-exception v2

    .line 228
    .local v2, "e":Ljava/lang/IllegalStateException;
    const-string v4, "MusicAppWidget"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "notifyAppWidget : IllegalStateException occurred"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_18
.end method

.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "appWidgetManager"    # Landroid/appwidget/AppWidgetManager;
    .param p3, "appWidgetId"    # I
    .param p4, "newOptions"    # Landroid/os/Bundle;

    .prologue
    .line 69
    const-string v5, "appWidgetMinWidth"

    invoke-virtual {p4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 70
    .local v4, "minWidth":I
    const-string v5, "appWidgetMaxWidth"

    invoke-virtual {p4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 71
    .local v2, "maxWidth":I
    const-string v5, "appWidgetMinHeight"

    invoke-virtual {p4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 72
    .local v3, "minHeight":I
    const-string v5, "appWidgetMaxHeight"

    invoke-virtual {p4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 73
    .local v1, "maxHeight":I
    const-string v5, "appWidgetCategory"

    invoke-virtual {p4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 74
    .local v0, "category":I
    const-string v5, "MusicAppWidget"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "onAppWidgetOptionsChanged appWidgetId : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " category : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " minWidth: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " maxWidth: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " minHeight : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " maxHeight: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-super {p0, p1, p2, p3, p4}, Landroid/appwidget/AppWidgetProvider;->onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V

    .line 78
    return-void
.end method

.method public onDeleted(Landroid/content/Context;[I)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "appWidgetIds"    # [I

    .prologue
    .line 54
    const-string v0, "MusicAppWidget"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "onDeleted"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onDeleted(Landroid/content/Context;[I)V

    .line 56
    return-void
.end method

.method public onDisabled(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 36
    const-string v0, "MusicAppWidget"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "onDisabled"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetProvider;->onDisabled(Landroid/content/Context;)V

    .line 38
    return-void
.end method

.method public onEnabled(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 30
    const-string v0, "MusicAppWidget"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "onEnabled"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetProvider;->onEnabled(Landroid/content/Context;)V

    .line 32
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 60
    const-string v0, "MusicAppWidget"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "onReceive action : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    .line 62
    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p3, "appWidgetIds"    # [I

    .prologue
    .line 42
    const-string v1, "MusicAppWidget"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "onUpdate appWidgetIds.length"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.musicplus.intent.action.UPDATE_WIDGET"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 46
    .local v0, "i":Landroid/content/Intent;
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v1, p1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 48
    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 49
    invoke-super {p0, p1, p2, p3}, Landroid/appwidget/AppWidgetProvider;->onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    .line 50
    return-void
.end method

.method public performUpdate(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;I)V
    .registers 11
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "action"    # Ljava/lang/String;
    .param p3, "layout"    # I

    .prologue
    .line 88
    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 89
    .local v2, "context":Landroid/content/Context;
    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    .line 90
    .local v3, "mgr":Landroid/appwidget/AppWidgetManager;
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v4

    .line 91
    .local v4, "appWidgetIds":[I
    const-string v0, "MusicAppWidget"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "performUpdate s :"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " action : "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " appWidgetIds.length : "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v5, v4

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    array-length v0, v4

    if-gtz v0, :cond_4a

    .line 111
    :cond_49
    :goto_49
    return-void

    .line 98
    :cond_4a
    const-string v0, "com.android.music.metachanged"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    .line 99
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->updateMetaInfo(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V

    goto :goto_49

    .line 100
    :cond_59
    const-string v0, "com.android.music.playstatechanged"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    .line 101
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->updatePlayStatus(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V

    goto :goto_49

    .line 102
    :cond_68
    const-string v0, "com.android.music.settingchanged"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_77

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    .line 103
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->updateSettingStatus(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V

    goto :goto_49

    .line 104
    :cond_77
    const-string v0, "com.samsung.musicplus.action.PREPARE_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_87

    .line 105
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->updateProgress(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[IIZ)V

    goto :goto_49

    .line 106
    :cond_87
    const-string v0, "com.samsung.musicplus.action.META_EDITED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_96

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    .line 107
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->updateTitles(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V

    goto :goto_49

    .line 108
    :cond_96
    const-string v0, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 109
    invoke-virtual {p0, v3, v4}, Lcom/samsung/musicplus/widget/appwidget/CommonServiceAppWidgetProvider;->updateList(Landroid/appwidget/AppWidgetManager;[I)V

    goto :goto_49
.end method

.method public setAlbumArt(Landroid/graphics/Bitmap;)V
    .registers 2
    .param p1, "album"    # Landroid/graphics/Bitmap;

    .prologue
    .line 121
    return-void
.end method

.method protected updateList(Landroid/appwidget/AppWidgetManager;[I)V
    .registers 4
    .param p1, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p2, "appWidgetIds"    # [I

    .prologue
    .line 183
    const v0, 0x7f0a010b

    invoke-virtual {p1, p2, v0}, Landroid/appwidget/AppWidgetManager;->notifyAppWidgetViewDataChanged([II)V

    .line 184
    return-void
.end method

.method protected updateMetaInfo(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 6
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 197
    return-void
.end method

.method protected updatePlayStatus(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 6
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 134
    return-void
.end method

.method protected updateProgress(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[IIZ)V
    .registers 7
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I
    .param p6, "value"    # Z

    .prologue
    .line 174
    return-void
.end method

.method protected updateSettingStatus(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 6
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 147
    return-void
.end method

.method protected updateTitles(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[II)V
    .registers 6
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "mgr"    # Landroid/appwidget/AppWidgetManager;
    .param p4, "appWidgetIds"    # [I
    .param p5, "layout"    # I

    .prologue
    .line 160
    return-void
.end method
