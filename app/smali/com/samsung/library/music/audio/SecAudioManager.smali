.class public Lcom/samsung/library/music/audio/SecAudioManager;
.super Ljava/lang/Object;
.source "SecAudioManager.java"


# static fields
.field public static final ACTION_AUDIO_BECOMING_NOISY_SEC:Ljava/lang/String; = "android.media.AUDIO_BECOMING_NOISY"

.field public static final DEVICE_OUT_BT:I = 0x380

.field private static final DEVICE_OUT_BT_SCO:I = 0x20

.field public static final DEVICE_OUT_EAR_JACK:I = 0xc

.field public static final DEVICE_OUT_HDMI:I = 0x400

.field public static final DEVICE_OUT_LINE_OUT:I = 0x1800

.field public static final DEVICE_OUT_SPEAKER:I = 0x2

.field public static final DEVICE_OUT_UNKOWN:I = -0xa

.field public static final EXTRA_RINGER_MODE:Ljava/lang/String; = "android.media.EXTRA_RINGER_MODE"

.field public static final EXTRA_VOLUME_STREAM_TYPE:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_TYPE"

.field public static final EXTRA_VOLUME_STREAM_VALUE:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_VALUE"

.field private static final HEADSET_VOLUME:Ljava/lang/String; = ";device=2"

.field private static final IMPLICIT:Ljava/lang/String; = ";device=0"

.field public static final RINGER_MODE_CHANGED_ACTION:Ljava/lang/String; = "android.media.RINGER_MODE_CHANGED"

.field private static final SITUATION_MIDI:Ljava/lang/String; = "situation=6"

.field private static final SPEAKER_VOLUME:Ljava/lang/String; = ";device=1"

.field public static final VOLUME_CHANGED_ACTION:Ljava/lang/String; = "android.media.VOLUME_CHANGED_ACTION"

.field private static sSecAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    .line 121
    return-void
.end method

.method private getAudioPath()I
    .registers 7

    .prologue
    const/16 v0, -0xa

    .line 257
    iget-object v3, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    const-string v4, "audioParam;outDevice"

    invoke-virtual {v3, v4}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 260
    .local v2, "path":Ljava/lang/String;
    if-eqz v2, :cond_14

    const-string v3, ""

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 261
    :cond_14
    const-string v3, "AudioManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AudioManager.getParameters(\'audioParam;outDevice\') is wrong so return as Speaker. Path is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    :goto_2c
    return v0

    .line 268
    :cond_2d
    :try_start_2d
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I
    :try_end_34
    .catch Ljava/lang/NumberFormatException; {:try_start_2d .. :try_end_34} :catch_36

    move-result v0

    .local v0, "audio":I
    goto :goto_2c

    .line 269
    .end local v0    # "audio":I
    :catch_36
    move-exception v1

    .line 270
    .local v1, "e":Ljava/lang/NumberFormatException;
    const-string v3, "AudioManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AudioManager.getParameters(\'audioParam;outDevice\') is wrong so return as Speaker. Path is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2c
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 133
    sget-object v0, Lcom/samsung/library/music/audio/SecAudioManager;->sSecAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    if-nez v0, :cond_b

    .line 134
    new-instance v0, Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-direct {v0, p0}, Lcom/samsung/library/music/audio/SecAudioManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/samsung/library/music/audio/SecAudioManager;->sSecAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    .line 136
    :cond_b
    sget-object v0, Lcom/samsung/library/music/audio/SecAudioManager;->sSecAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    return-object v0
.end method

.method public static isAllSoundOff(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 494
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "all_sound_off"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_f

    .line 497
    :goto_e
    return v0

    :cond_f
    move v0, v1

    goto :goto_e
.end method

.method private isBt(I)Z
    .registers 3
    .param p1, "path"    # I

    .prologue
    .line 308
    and-int/lit16 v0, p1, 0x380

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private isBtSco(I)Z
    .registers 3
    .param p1, "path"    # I

    .prologue
    .line 312
    and-int/lit8 v0, p1, 0x20

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private isEarjack(I)Z
    .registers 3
    .param p1, "path"    # I

    .prologue
    .line 304
    and-int/lit8 v0, p1, 0xc

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private isHdmi(I)Z
    .registers 3
    .param p1, "path"    # I

    .prologue
    .line 320
    and-int/lit16 v0, p1, 0x400

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private isLineOut(I)Z
    .registers 3
    .param p1, "path"    # I

    .prologue
    .line 324
    and-int/lit16 v0, p1, 0x1800

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private isSpeaker(I)Z
    .registers 3
    .param p1, "path"    # I

    .prologue
    .line 316
    and-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private selectRouteInt(ILandroid/content/Context;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x1

    .line 644
    const-string v2, "media_router"

    invoke-virtual {p2, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaRouter;

    .line 646
    .local v0, "mediaRouter":Landroid/media/MediaRouter;
    if-nez v0, :cond_13

    .line 647
    const-string v2, "AudioManager"

    const-string v3, "selectRouteInt : mediaRouter is NULL!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    :goto_12
    return-void

    .line 650
    :cond_13
    const/4 v1, 0x0

    .line 651
    .local v1, "routeInfo":Landroid/media/MediaRouter$RouteInfo;
    if-nez p1, :cond_20

    .line 652
    invoke-virtual {v0}, Landroid/media/MediaRouter;->getDefaultRoute()Landroid/media/MediaRouter$RouteInfo;

    move-result-object v1

    .line 656
    :cond_1a
    :goto_1a
    if-eqz v1, :cond_27

    .line 657
    invoke-virtual {v0, v3, v1}, Landroid/media/MediaRouter;->selectRoute(ILandroid/media/MediaRouter$RouteInfo;)V

    goto :goto_12

    .line 653
    :cond_20
    if-ne p1, v3, :cond_1a

    .line 654
    invoke-static {v0}, Lcom/sori/shim/S;->MediaRouter_getA2dpRoute(Landroid/media/MediaRouter;)Landroid/media/MediaRouter$RouteInfo;

    move-result-object v1

    goto :goto_1a

    .line 659
    :cond_27
    const-string v2, "AudioManager"

    const-string v3, "selectRouteInt : routeInfo is NULL!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12
.end method


# virtual methods
.method public abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    .registers 3
    .param p1, "l"    # Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .prologue
    .line 160
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    move-result v0

    return v0
.end method

.method public adjustStreamVolume(III)V
    .registers 5
    .param p1, "streamType"    # I
    .param p2, "direction"    # I
    .param p3, "flags"    # I

    .prologue
    .line 577
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 578
    return-void
.end method

.method public dismissVolumePanel()V
    .registers 2

    .prologue
    .line 210
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0}, Lcom/sori/shim/S;->AudioManager_dismissVolumePanel(Landroid/media/AudioManager;)V

    .line 211
    return-void
.end method

.method public getCurrentAudioPath()I
    .registers 4

    .prologue
    const/4 v1, 0x2

    .line 287
    invoke-direct {p0}, Lcom/samsung/library/music/audio/SecAudioManager;->getAudioPath()I

    move-result v0

    .line 288
    .local v0, "path":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isSpeaker(I)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 300
    :cond_b
    :goto_b
    return v1

    .line 290
    :cond_c
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isBt(I)Z

    move-result v2

    if-nez v2, :cond_18

    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isBtSco(I)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 291
    :cond_18
    const/16 v1, 0x380

    goto :goto_b

    .line 292
    :cond_1b
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isLineOut(I)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 293
    const/16 v1, 0x1800

    goto :goto_b

    .line 294
    :cond_24
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isHdmi(I)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 295
    const/16 v1, 0x400

    goto :goto_b

    .line 296
    :cond_2d
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isEarjack(I)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 297
    const/16 v1, 0xc

    goto :goto_b
.end method

.method public getLastAudibleStreamVolume(I)I
    .registers 3
    .param p1, "streamType"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 541
    const/4 v0, -0x1

    return v0
.end method

.method public getMidiHeadsetVolume()F
    .registers 3

    .prologue
    .line 252
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    const-string v1, "situation=6;device=2"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method public getMidiSpeakerVolume()F
    .registers 3

    .prologue
    .line 238
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    const-string v1, "situation=6;device=1"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method public getMidiVolume()F
    .registers 3

    .prologue
    .line 224
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    const-string v1, "situation=6;device=0"

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method public getStreamMaxVolume(I)I
    .registers 3
    .param p1, "streamType"    # I

    .prologue
    .line 555
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    return v0
.end method

.method public getStreamVolume(I)I
    .registers 3
    .param p1, "streamType"    # I

    .prologue
    .line 609
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    return v0
.end method

.method public isAudioPathBT()Z
    .registers 3

    .prologue
    .line 404
    invoke-direct {p0}, Lcom/samsung/library/music/audio/SecAudioManager;->getAudioPath()I

    move-result v0

    .line 405
    .local v0, "path":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isBt(I)Z

    move-result v1

    return v1
.end method

.method public isAudioPathBtModeSco()Z
    .registers 3

    .prologue
    .line 421
    invoke-direct {p0}, Lcom/samsung/library/music/audio/SecAudioManager;->getAudioPath()I

    move-result v0

    .line 422
    .local v0, "path":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isBtSco(I)Z

    move-result v1

    return v1
.end method

.method public isAudioPathEarjack()Z
    .registers 3

    .prologue
    .line 391
    invoke-direct {p0}, Lcom/samsung/library/music/audio/SecAudioManager;->getAudioPath()I

    move-result v0

    .line 392
    .local v0, "path":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isEarjack(I)Z

    move-result v1

    return v1
.end method

.method public isAudioPathLineOut()Z
    .registers 3

    .prologue
    .line 447
    invoke-direct {p0}, Lcom/samsung/library/music/audio/SecAudioManager;->getAudioPath()I

    move-result v0

    .line 448
    .local v0, "path":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isLineOut(I)Z

    move-result v1

    return v1
.end method

.method public isAudioPathSpeaker()Z
    .registers 3

    .prologue
    .line 434
    invoke-direct {p0}, Lcom/samsung/library/music/audio/SecAudioManager;->getAudioPath()I

    move-result v0

    .line 435
    .local v0, "path":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isSpeaker(I)Z

    move-result v1

    return v1
.end method

.method public isExtraSpeakerDockOn()Z
    .registers 2

    .prologue
    .line 190
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0}, Lcom/sori/shim/S;->AudioManager_isExtraSpeakerDockOn(Landroid/media/AudioManager;)Z

    move-result v0

    return v0
.end method

.method public isFMActive()Z
    .registers 2

    .prologue
    .line 180
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0}, Lcom/sori/shim/S;->AudioManager_isFMActive(Landroid/media/AudioManager;)Z

    move-result v0

    return v0
.end method

.method public isHDMIConnect()Z
    .registers 3

    .prologue
    .line 458
    invoke-direct {p0}, Lcom/samsung/library/music/audio/SecAudioManager;->getAudioPath()I

    move-result v0

    .line 459
    .local v0, "path":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isHdmi(I)Z

    move-result v1

    return v1
.end method

.method public isMediaSilentMode()Z
    .registers 2

    .prologue
    .line 481
    const/4 v0, 0x0

    return v0
.end method

.method public isRecordActive()Z
    .registers 2

    .prologue
    .line 170
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0}, Lcom/sori/shim/S;->AudioManager_isRecordActive(Landroid/media/AudioManager;)Z

    move-result v0

    return v0
.end method

.method public isStreamMute(I)Z
    .registers 3
    .param p1, "streamType"    # I

    .prologue
    .line 511
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public isWiredHeadsetOn()Z
    .registers 2

    .prologue
    .line 200
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    return v0
.end method

.method public registerMediaButtonEventReceiver(Landroid/content/ComponentName;)V
    .registers 3
    .param p1, "cp"    # Landroid/content/ComponentName;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0, p1}, Lcom/sori/shim/S;->AudioManager_registerMediaButtonEventReceiver(Landroid/media/AudioManager;Landroid/content/ComponentName;)V

    .line 149
    return-void
.end method

.method public registerRemoteControlClient(Landroid/media/RemoteControlClient;)V
    .registers 3
    .param p1, "rcClient"    # Landroid/media/RemoteControlClient;

    .prologue
    .line 140
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0, p1}, Lcom/sori/shim/S;->AudioManager_registerRemoteControlClient(Landroid/media/AudioManager;Landroid/media/RemoteControlClient;)V

    .line 141
    return-void
.end method

.method public requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I
    .registers 5
    .param p1, "l"    # Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .param p2, "streamType"    # I
    .param p3, "durationHint"    # I

    .prologue
    .line 156
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v0

    return v0
.end method

.method public setMediaSilentMode(Z)V
    .registers 2
    .param p1, "isMediaSilentMode"    # Z

    .prologue
    .line 469
    nop

    .line 470
    return-void
.end method

.method public setRingerMode(I)V
    .registers 3
    .param p1, "ringerModeNormal"    # I

    .prologue
    .line 526
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setRingerMode(I)V

    .line 527
    return-void
.end method

.method public setSoundPathToBT(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 621
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/samsung/library/music/audio/SecAudioManager;->selectRouteInt(ILandroid/content/Context;)V

    .line 622
    return-void
.end method

.method public setSoundPathToDevice(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 633
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/samsung/library/music/audio/SecAudioManager;->selectRouteInt(ILandroid/content/Context;)V

    .line 634
    return-void
.end method

.method public setStreamVolume(III)V
    .registers 5
    .param p1, "streamType"    # I
    .param p2, "index"    # I
    .param p3, "flags"    # I

    .prologue
    .line 594
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 595
    return-void
.end method

.method public unregisterMediaButtonEventReceiver(Landroid/content/ComponentName;)V
    .registers 3
    .param p1, "cp"    # Landroid/content/ComponentName;

    .prologue
    .line 152
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0, p1}, Lcom/sori/shim/S;->AudioManager_unregisterMediaButtonEventReceiver(Landroid/media/AudioManager;Landroid/content/ComponentName;)V

    .line 153
    return-void
.end method

.method public unregisterRemoteControlClient(Landroid/media/RemoteControlClient;)V
    .registers 3
    .param p1, "rcClient"    # Landroid/media/RemoteControlClient;

    .prologue
    .line 144
    iget-object v0, p0, Lcom/samsung/library/music/audio/SecAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-static {v0, p1}, Lcom/sori/shim/S;->AudioManager_unregisterRemoteControlClient(Landroid/media/AudioManager;Landroid/media/RemoteControlClient;)V

    .line 145
    return-void
.end method
