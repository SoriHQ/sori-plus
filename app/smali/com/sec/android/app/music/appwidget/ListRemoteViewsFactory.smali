.class Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;
.super Ljava/lang/Object;
.source "WidgetListService.java"

# interfaces
.implements Landroid/widget/RemoteViewsService$RemoteViewsFactory;


# static fields
.field private static final TAG:Ljava/lang/String; = "MusicWidgetList"

.field private static final UNDEFINED:I = -0x1


# instance fields
.field private mAudioIdIdx:I

.field private final mContext:Landroid/content/Context;

.field private mCursor:Landroid/database/Cursor;

.field private mList:[J

.field private mText1Idx:I

.field private mText2Idx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v0, -0x1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mAudioIdIdx:I

    .line 62
    iput v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText1Idx:I

    .line 64
    iput v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText2Idx:I

    .line 71
    const-string v0, "MusicWidgetList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ListRemoteViewsFactory intent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    iput-object p1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mContext:Landroid/content/Context;

    .line 73
    return-void
.end method

.method private getAllTrackIds()[J
    .registers 8

    .prologue
    .line 209
    const v0, 0x20001

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/ListUtils;->getMusicListInfo(ILjava/lang/String;)Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;

    move-result-object v0

    iget-object v6, v0, Lcom/samsung/musicplus/util/ListUtils$MusicListInfo;->queryArgs:Lcom/samsung/musicplus/util/ListUtils$QueryArgs;

    .line 210
    .local v6, "args":Lcom/samsung/musicplus/util/ListUtils$QueryArgs;
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->uri:Landroid/net/Uri;

    iget-object v2, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->projection:[Ljava/lang/String;

    iget-object v3, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selection:Ljava/lang/String;

    iget-object v4, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->selectionArgs:[Ljava/lang/String;

    iget-object v5, v6, Lcom/samsung/musicplus/util/ListUtils$QueryArgs;->orderBy:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    .line 212
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-static {v0}, Lcom/samsung/musicplus/util/ListUtils;->getSongListForCursor(Landroid/database/Cursor;)[J

    move-result-object v0

    return-object v0
.end method

.method private prepareDefaultCursorAndIndex(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 6
    .param p1, "s"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 182
    const-string v1, "MusicWidgetList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " prepareDefaultCursorAndIndex service : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    if-nez p1, :cond_47

    .line 184
    invoke-direct {p0}, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->getAllTrackIds()[J

    move-result-object v1

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mList:[J

    .line 201
    :cond_24
    :goto_24
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    if-eqz v1, :cond_46

    .line 202
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    const-string v2, "_id"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mAudioIdIdx:I

    .line 203
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    const-string v2, "title"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText1Idx:I

    .line 204
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    const-string v2, "artist"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText2Idx:I

    .line 206
    :cond_46
    return-void

    .line 186
    :cond_47
    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getCurrentBaseUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 187
    .local v0, "uri":Landroid/net/Uri;
    new-instance v1, Lcom/samsung/musicplus/player/NowPlayingCursor;

    iget-object v2, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getOrganizedQueue()[J

    move-result-object v3

    invoke-direct {v1, v2, v0, v3}, Lcom/samsung/musicplus/player/NowPlayingCursor;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;[J)V

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    .line 189
    invoke-virtual {p1}, Lcom/samsung/musicplus/service/PlayerService;->getQueue()[J

    move-result-object v1

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mList:[J

    .line 191
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mList:[J

    if-eqz v1, :cond_6f

    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mList:[J

    array-length v1, v1

    if-nez v1, :cond_24

    .line 192
    :cond_6f
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    if-eqz v1, :cond_83

    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->isClosed()Z

    move-result v1

    if-nez v1, :cond_83

    .line 193
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 194
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    .line 196
    :cond_83
    invoke-direct {p0}, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->getAllTrackIds()[J

    move-result-object v1

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mList:[J

    goto :goto_24
.end method


# virtual methods
.method public getCount()I
    .registers 5

    .prologue
    .line 96
    const/4 v0, 0x0

    .line 97
    .local v0, "count":I
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->isClosed()Z

    move-result v1

    if-nez v1, :cond_30

    .line 98
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    .line 102
    :goto_13
    const-string v1, "MusicWidgetList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " getCount "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    return v0

    .line 100
    :cond_30
    const-string v1, "MusicWidgetList"

    const-string v2, "getCount() mCursor is null"

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13
.end method

.method public getItemId(I)J
    .registers 5
    .param p1, "position"    # I

    .prologue
    .line 158
    const-string v0, "MusicWidgetList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " getItemId position : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    int-to-long v0, p1

    return-wide v0
.end method

.method public getLoadingView()Landroid/widget/RemoteViews;
    .registers 4

    .prologue
    .line 146
    const-string v0, "MusicWidgetList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " getLoadingView"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const/4 v0, 0x0

    return-object v0
.end method

.method public getViewAt(I)Landroid/widget/RemoteViews;
    .registers 12
    .param p1, "position"    # I

    .prologue
    .line 108
    const-string v7, "MusicWidgetList"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " getViewAt position : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const/4 v6, 0x0

    .line 112
    .local v6, "title":Ljava/lang/String;
    const/4 v0, 0x0

    .line 113
    .local v0, "artist":Ljava/lang/String;
    const-wide/16 v1, -0x1

    .line 115
    .local v1, "audioId":J
    iget-object v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v7, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result v7

    if-eqz v7, :cond_58

    .line 116
    iget v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText1Idx:I

    if-ltz v7, :cond_3a

    .line 117
    iget-object v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    iget v9, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText1Idx:I

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 119
    :cond_3a
    iget v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText2Idx:I

    if-ltz v7, :cond_4c

    .line 120
    iget-object v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    iget v9, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mText2Idx:I

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/samsung/musicplus/util/UiUtils;->transUnknownString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 122
    :cond_4c
    iget v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mAudioIdIdx:I

    if-ltz v7, :cond_58

    .line 123
    iget-object v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    iget v8, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mAudioIdIdx:I

    invoke-interface {v7, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    .line 128
    :cond_58
    new-instance v5, Landroid/widget/RemoteViews;

    iget-object v7, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const v8, 0x7f04005a

    invoke-direct {v5, v7, v8}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 129
    .local v5, "rv":Landroid/widget/RemoteViews;
    const v7, 0x7f0a010f

    invoke-virtual {v5, v7, v6}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 130
    const v7, 0x7f0a0110

    invoke-virtual {v5, v7, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 133
    new-instance v4, Landroid/content/Intent;

    const-string v7, "com.samsung.musicplus.appwidget.CLICK_LIST"

    invoke-direct {v4, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 134
    .local v4, "i":Landroid/content/Intent;
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 135
    .local v3, "extras":Landroid/os/Bundle;
    const-string v7, "list"

    iget-object v8, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mList:[J

    invoke-virtual {v3, v7, v8}, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V

    .line 136
    const-string v7, "_id"

    invoke-virtual {v3, v7, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 137
    const-string v7, "selcted_postion"

    invoke-virtual {v3, v7, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 138
    invoke-virtual {v4, v3}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 139
    const v7, 0x7f0a010e

    invoke-virtual {v5, v7, v4}, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V

    .line 140
    return-object v5
.end method

.method public getViewTypeCount()I
    .registers 4

    .prologue
    .line 152
    const-string v0, "MusicWidgetList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " getViewTypeCount"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    const/4 v0, 0x1

    return v0
.end method

.method public hasStableIds()Z
    .registers 4

    .prologue
    .line 164
    const-string v0, "MusicWidgetList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " hasStableIds"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const/4 v0, 0x1

    return v0
.end method

.method public onCreate()V
    .registers 4

    .prologue
    .line 77
    const-string v0, "MusicWidgetList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " onCreate"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    return-void
.end method

.method public onDataSetChanged()V
    .registers 5

    .prologue
    .line 170
    const-string v1, "MusicWidgetList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " onDataSetChanged"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    if-eqz v1, :cond_24

    .line 173
    iget-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 174
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    .line 177
    :cond_24
    invoke-static {}, Lcom/samsung/musicplus/service/PlayerService;->getInstance()Lcom/samsung/musicplus/service/PlayerService;

    move-result-object v0

    .line 178
    .local v0, "s":Lcom/samsung/musicplus/service/PlayerService;
    invoke-direct {p0, v0}, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->prepareDefaultCursorAndIndex(Lcom/samsung/musicplus/service/PlayerService;)V

    .line 179
    return-void
.end method

.method public onDestroy()V
    .registers 4

    .prologue
    .line 85
    const-string v0, "MusicWidgetList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " onDestroy"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_2c

    .line 87
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-nez v0, :cond_29

    .line 88
    iget-object v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 90
    :cond_29
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/android/app/music/appwidget/ListRemoteViewsFactory;->mCursor:Landroid/database/Cursor;

    .line 92
    :cond_2c
    return-void
.end method
