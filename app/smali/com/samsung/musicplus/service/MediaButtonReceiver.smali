.class public Lcom/samsung/musicplus/service/MediaButtonReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MediaButtonReceiver.java"

# interfaces
.implements Lcom/samsung/musicplus/service/PlayerServiceCommandAction;
.implements Lcom/samsung/musicplus/service/PlayerServiceStateAction;


# static fields
.field private static ACCEPT_ONLY_DOWN_UP:Z = false

.field private static final ACTION_MUSIC_BUTTON:Ljava/lang/String; = "android.intent.action.MUSIC_BUTTON"

.field public static final ACTION_PAUSE:Ljava/lang/String; = "com.sec.android.app.music.musicservicecommand.pause"

.field public static final ACTION_PLAY:Ljava/lang/String; = "com.sec.android.app.music.musicservicecommand.play"

.field public static final ACTION_PLAY_NEXT:Ljava/lang/String; = "com.sec.android.app.music.musicservicecommand.playnext"

.field public static final ACTION_PLAY_PREVIOUS:Ljava/lang/String; = "com.sec.android.app.music.musicservicecommand.playprevious"

.field public static final TAG:Ljava/lang/String; = "MusicButton"

.field private static sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

.field private static sDown:Z

.field private static sLastClickTime:J

.field private static sLastHookClickTime:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const-wide/16 v1, 0x0

    .line 47
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    .line 52
    sput-wide v1, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastHookClickTime:J

    .line 57
    sput-wide v1, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastClickTime:J

    .line 268
    const/4 v0, 0x1

    sput-boolean v0, Lcom/samsung/musicplus/service/MediaButtonReceiver;->ACCEPT_ONLY_DOWN_UP:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private getMusicCommand(II)Ljava/lang/String;
    .registers 4
    .param p1, "keycode"    # I
    .param p2, "action"    # I

    .prologue
    .line 334
    const/4 v0, 0x0

    .line 335
    .local v0, "command":Ljava/lang/String;
    sparse-switch p1, :sswitch_data_1e

    .line 364
    :goto_4
    return-object v0

    .line 338
    :sswitch_5
    const-string v0, "togglepause"

    .line 339
    goto :goto_4

    .line 341
    :sswitch_8
    const-string v0, "play"

    .line 342
    goto :goto_4

    .line 344
    :sswitch_b
    const-string v0, "pause"

    .line 345
    goto :goto_4

    .line 347
    :sswitch_e
    const-string v0, "next"

    .line 348
    goto :goto_4

    .line 350
    :sswitch_11
    const-string v0, "previous"

    .line 351
    goto :goto_4

    .line 353
    :sswitch_14
    const-string v0, "rewind"

    .line 354
    goto :goto_4

    .line 356
    :sswitch_17
    const-string v0, "fastforward"

    .line 357
    goto :goto_4

    .line 359
    :sswitch_1a
    const-string v0, "stop"

    .line 360
    goto :goto_4

    .line 335
    nop

    :sswitch_data_1e
    .sparse-switch
        0x4f -> :sswitch_5
        0x55 -> :sswitch_5
        0x56 -> :sswitch_1a
        0x57 -> :sswitch_e
        0x58 -> :sswitch_11
        0x59 -> :sswitch_14
        0x5a -> :sswitch_17
        0x7e -> :sswitch_8
        0x7f -> :sswitch_b
    .end sparse-switch
.end method

.method private getMusicProviderAudioIds(Landroid/content/Context;[JI)Lcom/samsung/musicplus/util/ListUtils$SongList;
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaIds"    # [J
    .param p3, "position"    # I

    .prologue
    .line 387
    aget-wide v0, p2, p3

    invoke-direct {p0, p1, v0, v1}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->getSelectedMusicProvidersId(Landroid/content/Context;J)J

    move-result-wide v7

    .line 389
    .local v7, "musicId":J
    const/4 v9, 0x0

    .line 390
    .local v9, "song":Lcom/samsung/musicplus/util/ListUtils$SongList;
    const/4 v6, 0x0

    .line 392
    .local v6, "c":Landroid/database/Cursor;
    :try_start_8
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/musicplus/provider/MusicContents;->MUSIC_CONTENTS_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const-string v3, "source_id"

    invoke-static {v3, p2}, Lcom/samsung/musicplus/util/UiUtils;->convertAudioIdsToSelection(Ljava/lang/String;[J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 397
    invoke-static {v6, v7, v8}, Lcom/samsung/musicplus/util/ListUtils;->getListIdForCursor(Landroid/database/Cursor;J)Lcom/samsung/musicplus/util/ListUtils$SongList;
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_2c

    move-result-object v9

    .line 399
    if-eqz v6, :cond_2b

    .line 400
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 403
    :cond_2b
    return-object v9

    .line 399
    :catchall_2c
    move-exception v0

    if-eqz v6, :cond_32

    .line 400
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_32
    throw v0
.end method

.method private getSelectedMusicProvidersId(Landroid/content/Context;J)J
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "mediaId"    # J

    .prologue
    const/4 v4, 0x0

    .line 414
    const/4 v3, 0x1

    new-array v3, v3, [J

    aput-wide p2, v3, v4

    invoke-static {p1, v3}, Lcom/samsung/musicplus/util/UiUtils;->getMusicProviderAudioIds(Landroid/content/Context;[J)[J

    move-result-object v0

    .line 418
    .local v0, "id":[J
    const-wide/16 v1, 0x0

    .line 419
    .local v1, "selectedId":J
    if-eqz v0, :cond_13

    array-length v3, v0

    if-lez v3, :cond_13

    .line 420
    aget-wide v1, v0, v4

    .line 422
    :cond_13
    const-string v3, "MusicButton"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSelectedMusicProvidersId mediaId : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " selectedId(id[0]) : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    return-wide v1
.end method

.method private handleForwardRewind(Landroid/content/Context;Landroid/view/KeyEvent;ILjava/lang/String;)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "event"    # Landroid/view/KeyEvent;
    .param p3, "action"    # I
    .param p4, "command"    # Ljava/lang/String;

    .prologue
    const-wide/16 v8, 0x0

    const/4 v4, 0x2

    const/4 v7, 0x0

    const/4 v3, 0x1

    .line 277
    sget-boolean v5, Lcom/samsung/musicplus/service/MediaButtonReceiver;->ACCEPT_ONLY_DOWN_UP:Z

    if-eqz v5, :cond_5a

    .line 278
    if-nez p3, :cond_4c

    .line 284
    sget-boolean v5, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    if-nez v5, :cond_49

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v5

    if-nez v5, :cond_49

    .line 285
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v1

    .line 287
    .local v1, "time":J
    sput-boolean v3, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    .line 288
    sput-wide v1, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastClickTime:J

    .line 289
    sget-object v5, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    if-eqz v5, :cond_26

    .line 290
    sget-object v5, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-virtual {v5}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    .line 292
    :cond_26
    const-string v5, "fastforward"

    invoke-virtual {v5, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4a

    move v0, v3

    .line 294
    .local v0, "direction":I
    :goto_2f
    new-instance v5, Lcom/samsung/musicplus/widget/control/FowardRewindControlTaskMediaButton;

    invoke-direct {v5, p1, v0}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTaskMediaButton;-><init>(Landroid/content/Context;I)V

    sput-object v5, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    .line 295
    sget-object v5, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v7

    const/4 v7, 0x0

    aput-object v7, v6, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v4

    invoke-virtual {v5, v6}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 331
    .end local v0    # "direction":I
    .end local v1    # "time":J
    :cond_49
    :goto_49
    return-void

    .restart local v1    # "time":J
    :cond_4a
    move v0, v4

    .line 292
    goto :goto_2f

    .line 302
    .end local v1    # "time":J
    :cond_4c
    sget-object v3, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    if-eqz v3, :cond_55

    .line 303
    sget-object v3, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-virtual {v3}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    .line 305
    :cond_55
    sput-boolean v7, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    .line 308
    sput-wide v8, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastClickTime:J

    goto :goto_49

    .line 311
    :cond_5a
    if-nez p3, :cond_81

    .line 312
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v1

    .line 313
    .restart local v1    # "time":J
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v4

    if-nez v4, :cond_6d

    .line 314
    sput-boolean v3, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    .line 315
    invoke-direct {p0, p1, p4}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;)V

    .line 316
    sput-wide v1, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastClickTime:J

    .line 318
    :cond_6d
    sget-boolean v3, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    if-eqz v3, :cond_49

    sget-wide v3, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastClickTime:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x190

    cmp-long v3, v3, v5

    if-lez v3, :cond_49

    .line 321
    invoke-direct {p0, p1, p4}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;)V

    .line 322
    sput-wide v1, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastClickTime:J

    goto :goto_49

    .line 325
    .end local v1    # "time":J
    :cond_81
    sput-boolean v7, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    .line 328
    sput-wide v8, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastClickTime:J

    goto :goto_49
.end method

.method private handleMediaKey(Landroid/content/Context;Landroid/view/KeyEvent;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 172
    if-nez p2, :cond_3

    .line 218
    :cond_2
    :goto_2
    return-void

    .line 176
    :cond_3
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    .line 177
    .local v3, "keycode":I
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    .line 179
    .local v4, "action":I
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->getMusicCommand(II)Ljava/lang/String;

    move-result-object v5

    .line 180
    .local v5, "command":Ljava/lang/String;
    const-string v0, "MusicButton"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMediaKey() keycode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " action : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " command : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    if-eqz v5, :cond_2

    .line 188
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/media/AudioManager;

    .line 189
    .local v6, "am":Landroid/media/AudioManager;
    invoke-virtual {v6}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v0

    if-nez v0, :cond_63

    .line 204
    const-string v0, "MusicButton"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isBluetoothA2dpOn() is false, playing with speaker and key code : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    :cond_63
    const/16 v0, 0x59

    if-eq v3, v0, :cond_6b

    const/16 v0, 0x5a

    if-ne v3, v0, :cond_78

    .line 210
    :cond_6b
    invoke-direct {p0, p1, p2, v4, v5}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->handleForwardRewind(Landroid/content/Context;Landroid/view/KeyEvent;ILjava/lang/String;)V

    .line 215
    :goto_6e
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->isOrderedBroadcast()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 216
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->abortBroadcast()V

    goto :goto_2

    :cond_78
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 212
    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->handleNormalKey(Landroid/content/Context;Landroid/view/KeyEvent;IILjava/lang/String;)V

    goto :goto_6e
.end method

.method private handleMusicKey(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 376
    return-void
.end method

.method private handleNormalKey(Landroid/content/Context;Landroid/view/KeyEvent;IILjava/lang/String;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "event"    # Landroid/view/KeyEvent;
    .param p3, "keycode"    # I
    .param p4, "action"    # I
    .param p5, "command"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    .line 222
    if-nez p4, :cond_3e

    .line 223
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_33

    .line 224
    sget-boolean v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;->ACCEPT_ONLY_DOWN_UP:Z

    if-eqz v2, :cond_16

    .line 226
    sget-object v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    if-eqz v2, :cond_16

    .line 227
    sget-object v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    .line 230
    :cond_16
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v0

    .line 241
    .local v0, "time":J
    const/16 v2, 0x4f

    if-ne p3, v2, :cond_3a

    .line 242
    sget-wide v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastHookClickTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_34

    .line 245
    const-string v2, "next"

    invoke-direct {p0, p1, v2, v6}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 246
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastHookClickTime:J

    .line 254
    :goto_31
    sput-boolean v6, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    .line 259
    .end local v0    # "time":J
    :cond_33
    :goto_33
    return-void

    .line 248
    .restart local v0    # "time":J
    :cond_34
    invoke-direct {p0, p1, p5}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;)V

    .line 249
    sput-wide v0, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sLastHookClickTime:J

    goto :goto_31

    .line 252
    :cond_3a
    invoke-direct {p0, p1, p5}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_31

    .line 257
    .end local v0    # "time":J
    :cond_3e
    const/4 v2, 0x0

    sput-boolean v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;->sDown:Z

    goto :goto_33
.end method

.method private handlePlayContents(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 78
    const-string v0, "base_uri"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v6

    check-cast v6, Landroid/net/Uri;

    .line 83
    .local v6, "uri":Landroid/net/Uri;
    if-nez v6, :cond_b

    .line 111
    :cond_a
    :goto_a
    return-void

    .line 87
    :cond_b
    const-string v0, "listPosition"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 88
    .local v5, "position":I
    const-string v0, "list"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getLongArrayExtra(Ljava/lang/String;)[J

    move-result-object v4

    .line 101
    .local v4, "list":[J
    if-eqz v4, :cond_a

    array-length v0, v4

    if-eqz v0, :cond_a

    .line 106
    const-string v0, "listQueryKey"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 109
    .local v3, "key":Ljava/lang/String;
    const v2, 0x20001

    .local v2, "listType":I
    move-object v0, p0

    move-object v1, p1

    .line 110
    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->play(Landroid/content/Context;ILjava/lang/String;[JI)V

    goto :goto_a
.end method

.method private handleVoiceCommand(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "action"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    .line 139
    const-string v0, "com.sec.android.app.music.musicservicecommand.play"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 140
    const-string v0, "play"

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;)V

    .line 148
    :cond_e
    :goto_e
    return-void

    .line 141
    :cond_f
    const-string v0, "com.sec.android.app.music.musicservicecommand.pause"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 142
    const-string v0, "pause"

    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_e

    .line 143
    :cond_1d
    const-string v0, "com.sec.android.app.music.musicservicecommand.playprevious"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 144
    const-string v0, "previous"

    invoke-direct {p0, p1, v0, v1}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_e

    .line 145
    :cond_2b
    const-string v0, "com.sec.android.app.music.musicservicecommand.playnext"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 146
    const-string v0, "next"

    invoke-direct {p0, p1, v0, v1}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_e
.end method

.method private play(Landroid/content/Context;ILjava/lang/String;[JI)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listType"    # I
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "list"    # [J
    .param p5, "position"    # I

    .prologue
    .line 114
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->play(Landroid/content/Context;ILjava/lang/String;[JILjava/lang/String;)V

    .line 115
    return-void
.end method

.method private play(Landroid/content/Context;ILjava/lang/String;[JILjava/lang/String;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listType"    # I
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "list"    # [J
    .param p5, "position"    # I
    .param p6, "deviceId"    # Ljava/lang/String;

    .prologue
    .line 119
    const-string v1, "MusicButton"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "play() list type : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " position : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " deviceId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 123
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "com.samsung.musicplus.action.SERVICE_COMMAND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    const-string v1, "command"

    const-string v2, "openList"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    const-string v1, "listType"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 126
    const-string v1, "listQueryKey"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 127
    const-string v1, "list"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    .line 128
    const-string v1, "listPosition"

    invoke-virtual {v0, v1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 129
    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 130
    return-void
.end method

.method private startService(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "command"    # Ljava/lang/String;

    .prologue
    .line 151
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->startService(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 152
    return-void
.end method

.method private startService(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "command"    # Ljava/lang/String;
    .param p3, "force"    # Z

    .prologue
    .line 164
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 165
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "com.samsung.musicplus.action.SERVICE_COMMAND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 166
    const-string v1, "command"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 167
    const-string v1, "force"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 168
    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 169
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 61
    const-string v2, "MusicButton"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReceive() intent  : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 63
    .local v0, "action":Ljava/lang/String;
    const-string v2, "android.intent.action.MEDIA_BUTTON"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v2, "com.samsung.android.intent.action.MEDIA_BUTTON"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 65
    :cond_2c
    const-string v2, "android.intent.extra.KEY_EVENT"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/view/KeyEvent;

    .line 66
    .local v1, "event":Landroid/view/KeyEvent;
    invoke-direct {p0, p1, v1}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->handleMediaKey(Landroid/content/Context;Landroid/view/KeyEvent;)V

    .line 74
    .end local v1    # "event":Landroid/view/KeyEvent;
    :goto_37
    return-void

    .line 67
    :cond_38
    const-string v2, "android.intent.action.MUSIC_BUTTON"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 68
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->handleMusicKey(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_37

    .line 69
    :cond_44
    const-string v2, "com.samsung.musicplus.intent.action.PLAY_CONTENTS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->handlePlayContents(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_37

    .line 72
    :cond_50
    invoke-direct {p0, p1, v0}, Lcom/samsung/musicplus/service/MediaButtonReceiver;->handleVoiceCommand(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37
.end method
