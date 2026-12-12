.class Lcom/samsung/musicplus/service/MultiPlayer;
.super Ljava/lang/Object;
.source "MultiPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;,
        Lcom/samsung/musicplus/service/MultiPlayer$PlayerState;,
        Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;
    }
.end annotation


# static fields
.field static final BY_USER:Ljava/lang/String; = "byUser"

.field static final DRM_REQUEST:I = 0x4

.field static final ERROR_IO:I = -0x3ec

.field static final INTERNAL_PLAYER_STATE_CHANGED:I = 0x8

.field static final LAST_MSG:I = 0x8

.field static final MEDIA_ERROR:I = 0x3

.field static final MEDIA_ERROR_CONNECTION_LOST:I = -0x3ed

.field private static final MEDIA_ERROR_NORMAL:I = -0x1

.field private static final MEDIA_ERROR_NO_INIT:I = -0x13

.field static final MODE_DMR_PLAYER:I = 0x2

.field static final MODE_MEDIA_PLAYER:I = 0x1

.field static final PLAYER_BUFFERING_START:I = 0x5

.field static final PLAYER_BUFFERING_STOP:I = 0x6

.field private static final PREPARE_CURRENT:I = 0x0

.field private static final PREPARE_NEXT:I = 0x1

.field static final SERVER_DIED:I = 0x2

.field private static final TAG:Ljava/lang/String; = "MusicPlayer"

.field static final TRACK_ENDED:I = 0x1

.field private static final UNKNOWN_EXTRA_ERROR:I = -0x1


# instance fields
.field private mAudioSession:I

.field private mBufferPercent:I

.field private final mBufferingUpdateListener:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

.field private final mCompleteListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private mContext:Landroid/content/Context;

.field private mCurrentState:I

.field private mDuration:J

.field private final mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field private mHandler:Landroid/os/Handler;

.field private final mInfoListener:Landroid/media/MediaPlayer$OnInfoListener;

.field private mIsBuffering:Z

.field private mIsDrm:Z

.field private mIsOpenSession:Z

.field private mIsPauseRequest:Z

.field private mIsPlayRequest:Z

.field private mIsPrepareRequest:Z

.field private mIsSeekRequest:Z

.field private mIsSupposedToBePlaying:Z

.field private mLastSoundAliveGenre:I

.field private mLastSoundAliveSessionId:I

.field private mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

.field private mMediaPlayer:Landroid/media/MediaPlayer;

.field private mMode:I

.field private mMultiPlayerPreparedListener:Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;

.field private mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

.field private mPath:Ljava/lang/String;

.field private mPosition:J

.field private final mPrepareHandler:Landroid/os/Handler;

.field private mPrepareRadio:Z

.field private final mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

.field private mRestorePlaySpeed:Z

.field private mSeekPosition:J

.field private mSkipDrmPath:Ljava/lang/String;

.field private mSpeed:F

.field private mUri:Landroid/net/Uri;

.field private mWakeLock:Landroid/os/PowerManager$WakeLock;

.field private mWasPlaying:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v5, -0x1

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 328
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    iput v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    .line 172
    iput v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mBufferPercent:I

    .line 174
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSeekPosition:J

    .line 178
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    .line 182
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsDrm:Z

    .line 188
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareRadio:Z

    .line 190
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsOpenSession:Z

    .line 200
    new-instance v1, Lcom/samsung/musicplus/service/MultiPlayer$1;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/MultiPlayer$1;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareHandler:Landroid/os/Handler;

    .line 223
    new-instance v1, Lcom/samsung/musicplus/service/MultiPlayer$2;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/MultiPlayer$2;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mBufferingUpdateListener:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    .line 231
    new-instance v1, Lcom/samsung/musicplus/service/MultiPlayer$3;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/MultiPlayer$3;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mInfoListener:Landroid/media/MediaPlayer$OnInfoListener;

    .line 249
    new-instance v1, Lcom/samsung/musicplus/service/MultiPlayer$4;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/MultiPlayer$4;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 271
    new-instance v1, Lcom/samsung/musicplus/service/MultiPlayer$5;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/MultiPlayer$5;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCompleteListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 284
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mRestorePlaySpeed:Z

    .line 299
    new-instance v1, Lcom/samsung/musicplus/service/MultiPlayer$6;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/MultiPlayer$6;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    .line 642
    iput v5, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveGenre:I

    .line 643
    iput v5, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveSessionId:I

    .line 895
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSpeed:F

    .line 927
    iput v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    .line 941
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsPrepareRequest:Z

    .line 943
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSeekRequest:Z

    .line 945
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsPlayRequest:Z

    .line 947
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsPauseRequest:Z

    .line 949
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsBuffering:Z

    .line 329
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 330
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p1, v4}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 331
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v1

    iput v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mAudioSession:I

    .line 332
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    .line 333
    const-string v1, "power"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 334
    .local v0, "pm":Landroid/os/PowerManager;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 335
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1, v3}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 336
    iput v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    .line 341
    invoke-virtual {p0, v4, v3}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyOpenSessionForSoundAlive(ZZ)V

    .line 343
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/service/MultiPlayer;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # Z

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/MultiPlayer;->reset(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/service/MultiPlayer;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    return v0
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/service/MultiPlayer;)Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMultiPlayerPreparedListener:Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/service/MultiPlayer;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->playComplete()V

    return-void
.end method

.method static synthetic access$1200(Lcom/samsung/musicplus/service/MultiPlayer;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/samsung/musicplus/service/MultiPlayer;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->recreateMediaPlayer()V

    return-void
.end method

.method static synthetic access$1400(Lcom/samsung/musicplus/service/MultiPlayer;II)Z
    .registers 4
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 37
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/service/MultiPlayer;->handlingExtraErrors(II)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Lcom/samsung/musicplus/service/MultiPlayer;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/samsung/musicplus/service/MultiPlayer;)Landroid/net/Uri;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/samsung/musicplus/service/MultiPlayer;Landroid/net/Uri;Ljava/lang/String;ZJ)Z
    .registers 7
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # Landroid/net/Uri;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Z
    .param p4, "x4"    # J

    .prologue
    .line 37
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSourceInternal(Landroid/net/Uri;Ljava/lang/String;ZJ)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1900(Lcom/samsung/musicplus/service/MultiPlayer;)Lcom/samsung/musicplus/widget/NextMediaPlayer;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/service/MultiPlayer;Landroid/net/Uri;Ljava/lang/String;ZJ)Z
    .registers 7
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # Landroid/net/Uri;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Z
    .param p4, "x4"    # J

    .prologue
    .line 37
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSource(Landroid/net/Uri;Ljava/lang/String;ZJ)Z

    move-result v0

    return v0
.end method

.method static synthetic access$2000(Lcom/samsung/musicplus/service/MultiPlayer;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->releaseNextMedia()V

    return-void
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/service/MultiPlayer;Landroid/net/Uri;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # Landroid/net/Uri;

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/MultiPlayer;->prepareNextMedia(Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic access$402(Lcom/samsung/musicplus/service/MultiPlayer;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # I

    .prologue
    .line 37
    iput p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mBufferPercent:I

    return p1
.end method

.method static synthetic access$500(Lcom/samsung/musicplus/service/MultiPlayer;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->startBuffering()V

    return-void
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/service/MultiPlayer;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->stopBuffering()V

    return-void
.end method

.method static synthetic access$702(Lcom/samsung/musicplus/service/MultiPlayer;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # I

    .prologue
    .line 37
    iput p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    return p1
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/service/MultiPlayer;)J
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget-wide v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSeekPosition:J

    return-wide v0
.end method

.method static synthetic access$802(Lcom/samsung/musicplus/service/MultiPlayer;J)J
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;
    .param p1, "x1"    # J

    .prologue
    .line 37
    iput-wide p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSeekPosition:J

    return-wide p1
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/service/MultiPlayer;)F
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/MultiPlayer;

    .prologue
    .line 37
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSpeed:F

    return v0
.end method

.method private convertToPathFromContentUri(Landroid/net/Uri;Z)Ljava/lang/String;
    .registers 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "isDmr"    # Z

    .prologue
    .line 625
    if-nez p1, :cond_4

    .line 626
    const/4 v0, 0x0

    .line 630
    :goto_3
    return-object v0

    .line 629
    :cond_4
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/samsung/musicplus/util/UiUtils;->getAudioFilePath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 630
    .local v0, "path":Ljava/lang/String;
    goto :goto_3
.end method

.method private enableGoogleAudioEffect()V
    .registers 1

    .prologue
    .line 1149
    return-void
.end method

.method private getNextMedia()Lcom/samsung/musicplus/widget/NextMediaPlayer;
    .registers 2

    .prologue
    .line 1137
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    return-object v0
.end method

.method private handlingExtraErrors(II)Z
    .registers 7
    .param p1, "what"    # I
    .param p2, "extra"    # I

    .prologue
    const v3, 0x7f0e00d0

    const/4 v0, 0x1

    const/4 v2, 0x3

    .line 975
    sparse-switch p1, :sswitch_data_22

    .line 998
    const/4 v0, 0x0

    :goto_9
    return v0

    .line 978
    :sswitch_a
    invoke-direct {p0, v2, v3, p1, p2}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyError(IIII)V

    goto :goto_9

    .line 983
    :sswitch_e
    const/16 v1, -0x3ed

    if-ne p2, v1, :cond_19

    .line 987
    const v1, 0x7f0e0064

    invoke-direct {p0, v2, v1, p1, p2}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyError(IIII)V

    goto :goto_9

    .line 989
    :cond_19
    invoke-direct {p0, v2, v3, p1, p2}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyError(IIII)V

    goto :goto_9

    .line 993
    :sswitch_1d
    invoke-direct {p0, v2, v3, p1, p2}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyError(IIII)V

    goto :goto_9

    .line 975
    nop

    :sswitch_data_22
    .sparse-switch
        -0x13 -> :sswitch_1d
        -0x1 -> :sswitch_a
        0x1 -> :sswitch_e
    .end sparse-switch
.end method

.method private hasNextPlayer(Landroid/net/Uri;)Z
    .registers 3
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 1141
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-eqz v0, :cond_14

    if-eqz p1, :cond_14

    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method private isPlayableDrm(Ljava/lang/String;ZLcom/samsung/library/music/drm/DrmManager;)Z
    .registers 11
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "byUser"    # Z
    .param p3, "dm"    # Lcom/samsung/library/music/drm/DrmManager;

    .prologue
    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 448
    const/4 v4, 0x3

    iput v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    .line 449
    iput-boolean v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsDrm:Z

    .line 450
    iput-object v6, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSkipDrmPath:Ljava/lang/String;

    .line 451
    const-string v4, "MusicPlayer"

    const-string v5, "setDataSource() this is DRM case"

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    if-eqz p2, :cond_3b

    .line 458
    invoke-direct {p0, p3}, Lcom/samsung/musicplus/service/MultiPlayer;->setPlayReadyListener(Lcom/samsung/library/music/drm/DrmManager;)V

    .line 462
    :goto_16
    invoke-virtual {p3, p1, v2}, Lcom/samsung/library/music/drm/DrmManager;->getDrmInfo(Ljava/lang/String;Z)Landroid/os/Bundle;

    move-result-object v0

    .line 463
    .local v0, "data":Landroid/os/Bundle;
    const-string v4, "type"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 464
    .local v1, "type":I
    const-string v4, "MusicPlayer"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setDataSource() drm type :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    if-nez v1, :cond_3f

    .line 481
    :goto_3a
    return v2

    .line 460
    .end local v0    # "data":Landroid/os/Bundle;
    .end local v1    # "type":I
    :cond_3b
    invoke-virtual {p3, v6}, Lcom/samsung/library/music/drm/DrmManager;->setPlayReadyListener(Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;)V

    goto :goto_16

    .line 468
    .restart local v0    # "data":Landroid/os/Bundle;
    .restart local v1    # "type":I
    :cond_3f
    const/16 v2, 0x18

    if-ne v1, v2, :cond_45

    move v2, v3

    .line 471
    goto :goto_3a

    .line 473
    :cond_45
    const/16 v2, 0xb

    if-ne v1, v2, :cond_4b

    .line 475
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSkipDrmPath:Ljava/lang/String;

    .line 478
    :cond_4b
    const-string v2, "byUser"

    invoke-virtual {v0, v2, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 479
    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x4

    invoke-virtual {v4, v5, v1, v3, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 480
    const-string v2, "MusicPlayer"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setDataSource() send drm type :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v2, v3

    .line 481
    goto :goto_3a
.end method

.method private notifyError(IIII)V
    .registers 7
    .param p1, "what"    # I
    .param p2, "errorMsg"    # I
    .param p3, "arg1"    # I
    .param p4, "arg2"    # I

    .prologue
    .line 1020
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->recreateMediaPlayer()V

    .line 1022
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1023
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->what:I

    .line 1024
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1025
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 1026
    iput p4, v0, Landroid/os/Message;->arg2:I

    .line 1027
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1028
    return-void
.end method

.method private playComplete()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 287
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mRestorePlaySpeed:Z

    .line 293
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_e

    .line 294
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 296
    :cond_e
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 297
    return-void
.end method

.method private prepareNextMedia(Landroid/net/Uri;)V
    .registers 8
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 1054
    const-string v4, "MusicPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "prepareNextMedia() path : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez p1, :cond_2f

    const-string v3, "null"

    :goto_11
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1056
    if-eqz p1, :cond_2e

    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-eqz v3, :cond_31

    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v3}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->getUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 1117
    :cond_2e
    :goto_2e
    return-void

    :cond_2f
    move-object v3, p1

    .line 1054
    goto :goto_11

    .line 1061
    :cond_31
    const/4 v1, 0x0

    .line 1062
    .local v1, "path":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1063
    .local v2, "uriString":Ljava/lang/String;
    const-string v3, "content://"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 1064
    const/4 v3, 0x0

    invoke-direct {p0, p1, v3}, Lcom/samsung/musicplus/service/MultiPlayer;->convertToPathFromContentUri(Landroid/net/Uri;Z)Ljava/lang/String;

    move-result-object v1

    .line 1067
    :cond_43
    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2e

    .line 1071
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-nez v3, :cond_8a

    .line 1072
    new-instance v3, Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-direct {v3}, Lcom/samsung/musicplus/widget/NextMediaPlayer;-><init>()V

    iput-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    .line 1073
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    iget-object v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 1078
    :goto_5e
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mAudioSession:I

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->setAudioSessionId(I)V

    .line 1081
    :try_start_65
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    iget-object v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v4, p1, v1}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_65 .. :try_end_6c} :catch_90
    .catch Ljava/lang/SecurityException; {:try_start_65 .. :try_end_6c} :catch_95
    .catch Ljava/lang/IllegalStateException; {:try_start_65 .. :try_end_6c} :catch_9a
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_6c} :catch_9f

    .line 1091
    :goto_6c
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-eqz v3, :cond_2e

    .line 1092
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    new-instance v4, Lcom/samsung/musicplus/service/MultiPlayer$11;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/service/MultiPlayer$11;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 1105
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    new-instance v4, Lcom/samsung/musicplus/service/MultiPlayer$12;

    invoke-direct {v4, p0}, Lcom/samsung/musicplus/service/MultiPlayer$12;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 1115
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v3}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->prepareAsync()V

    goto :goto_2e

    .line 1075
    :cond_8a
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v3}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->reset()V

    goto :goto_5e

    .line 1082
    :catch_90
    move-exception v0

    .line 1083
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->releaseNextMedia()V

    goto :goto_6c

    .line 1084
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_95
    move-exception v0

    .line 1085
    .local v0, "e":Ljava/lang/SecurityException;
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->releaseNextMedia()V

    goto :goto_6c

    .line 1086
    .end local v0    # "e":Ljava/lang/SecurityException;
    :catch_9a
    move-exception v0

    .line 1087
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->releaseNextMedia()V

    goto :goto_6c

    .line 1088
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :catch_9f
    move-exception v0

    .line 1089
    .local v0, "e":Ljava/io/IOException;
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->releaseNextMedia()V

    goto :goto_6c
.end method

.method private recreateMediaPlayer()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 1036
    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    .line 1037
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_d

    .line 1038
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 1043
    :cond_d
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 1044
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 1045
    iput v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    .line 1046
    return-void
.end method

.method private registerListeners(Landroid/media/MediaPlayer;)V
    .registers 3
    .param p1, "mp"    # Landroid/media/MediaPlayer;

    .prologue
    .line 634
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 635
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mBufferingUpdateListener:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    .line 636
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mInfoListener:Landroid/media/MediaPlayer$OnInfoListener;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 637
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCompleteListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 638
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 639
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 640
    return-void
.end method

.method private releaseNextMedia()V
    .registers 4

    .prologue
    .line 1123
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-eqz v0, :cond_2a

    .line 1124
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NextMediaPlayer releaseNextMedia() uri : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1125
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->release()V

    .line 1126
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    .line 1128
    :cond_2a
    return-void
.end method

.method private reset(Z)V
    .registers 6
    .param p1, "changeState"    # Z

    .prologue
    .line 768
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reset() state : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Lcom/samsung/musicplus/service/MultiPlayer$10;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/service/MultiPlayer$10;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iget v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    invoke-static {v2, v3}, Lcom/samsung/musicplus/util/DebugUtils;->getFieldsStringValueNameForDebugging(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 772
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_28

    .line 789
    :cond_27
    :goto_27
    return-void

    .line 780
    :cond_28
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 781
    if-eqz p1, :cond_33

    .line 782
    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    .line 784
    :cond_33
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 785
    const-string v0, "MusicPlayer"

    const-string v1, "reset() completed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 786
    if-eqz p1, :cond_27

    .line 787
    const/4 v0, 0x1

    iput v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    goto :goto_27
.end method

.method private setDataSource(Landroid/net/Uri;Ljava/lang/String;ZJ)Z
    .registers 13
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "play"    # Z
    .param p4, "position"    # J

    .prologue
    .line 390
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSource(Landroid/net/Uri;Ljava/lang/String;ZJZ)Z

    move-result v0

    return v0
.end method

.method private setDataSourceAfterPrepared(Landroid/net/Uri;Ljava/lang/String;J)V
    .registers 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "position"    # J

    .prologue
    .line 534
    const-string v1, "MusicPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setDataSourceAfterPrepared() path : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " position : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 535
    new-instance v0, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;-><init>(Lcom/samsung/musicplus/service/MultiPlayer$1;)V

    .line 536
    .local v0, "info":Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;
    iput-object p1, v0, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;->uri:Landroid/net/Uri;

    .line 537
    iput-object p2, v0, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;->path:Ljava/lang/String;

    .line 538
    iput-wide p3, v0, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;->seekPosition:J

    .line 539
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    const-wide/16 v3, 0x1f4

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 541
    return-void
.end method

.method private setDataSourceInternal(Landroid/net/Uri;Ljava/lang/String;ZJ)Z
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "play"    # Z
    .param p4, "position"    # J

    .prologue
    .line 530
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSourceMediaPlayer(Landroid/net/Uri;Ljava/lang/String;ZJ)Z

    move-result v0

    return v0
.end method

.method private setDataSourceMediaPlayer(Landroid/net/Uri;Ljava/lang/String;ZJ)Z
    .registers 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "play"    # Z
    .param p4, "position"    # J

    .prologue
    const/4 v2, 0x0

    const/4 v5, -0x1

    .line 554
    const-string v1, "MusicPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setDataSourceMediaPlayer() path : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " makeToPlay : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " position : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mAudioSession "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mAudioSession:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-nez v1, :cond_47

    .line 557
    const-string v1, "MusicPlayer"

    const-string v3, "setDataSourceMediaPlayer() mMediaPlayer is null, so this service looks going to destroy. If this method call did not intented then check the logic."

    invoke-static {v1, v3}, Lcom/samsung/library/music/iLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    move v1, v2

    .line 621
    :goto_46
    return v1

    .line 563
    :cond_47
    const/4 v1, 0x4

    :try_start_48
    iput v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    .line 567
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->reset(Z)V

    .line 575
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/MultiPlayer;->hasNextPlayer(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_b6

    .line 576
    const-string v3, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "switchNextMedia() uri : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " mNextMedia uri "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-nez v1, :cond_af

    const-string v1, "null"

    :goto_71
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-eqz v1, :cond_88

    .line 579
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    .line 581
    :cond_88
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->getNextMedia()Lcom/samsung/musicplus/widget/NextMediaPlayer;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 582
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    .line 583
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->registerListeners(Landroid/media/MediaPlayer;)V

    .line 584
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    instance-of v1, v1, Lcom/samsung/musicplus/widget/NextMediaPlayer;

    if-eqz v1, :cond_ad

    .line 585
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    check-cast v1, Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->isPrepared()Z

    move-result v1

    if-eqz v1, :cond_ad

    .line 586
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-interface {v1, v3}, Landroid/media/MediaPlayer$OnPreparedListener;->onPrepared(Landroid/media/MediaPlayer;)V

    .line 621
    :cond_ad
    :goto_ad
    const/4 v1, 0x1

    goto :goto_46

    .line 576
    :cond_af
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mNextMedia:Lcom/samsung/musicplus/widget/NextMediaPlayer;

    invoke-virtual {v1}, Lcom/samsung/musicplus/widget/NextMediaPlayer;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_71

    .line 592
    :cond_b6
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mAudioSession:I

    invoke-virtual {v1, v3}, Landroid/media/MediaPlayer;->setAudioSessionId(I)V

    .line 595
    const-string v1, "content://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ca

    .line 596
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->convertToPathFromContentUri(Landroid/net/Uri;Z)Ljava/lang/String;

    move-result-object p2

    .line 598
    :cond_ca
    if-nez p2, :cond_d4

    .line 599
    const/4 v1, -0x1

    const/4 v3, -0x1

    invoke-direct {p0, v1, v3}, Lcom/samsung/musicplus/service/MultiPlayer;->handlingExtraErrors(II)Z

    move v1, v2

    .line 600
    goto/16 :goto_46

    .line 602
    :cond_d4
    iput-object p2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    .line 603
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-static {p2}, Lcom/sori/plus/Streaming;->path(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 604
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->registerListeners(Landroid/media/MediaPlayer;)V

    .line 605
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_e5
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_e5} :catch_e6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_48 .. :try_end_e5} :catch_f4
    .catch Ljava/lang/IllegalStateException; {:try_start_48 .. :try_end_e5} :catch_102

    goto :goto_ad

    .line 608
    :catch_e6
    move-exception v0

    .line 609
    .local v0, "ex":Ljava/io/IOException;
    const-string v1, "MusicPlayer"

    const-string v3, "MP-setDataSourceAsync:IOException"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    invoke-direct {p0, v5, v5}, Lcom/samsung/musicplus/service/MultiPlayer;->handlingExtraErrors(II)Z

    move v1, v2

    .line 611
    goto/16 :goto_46

    .line 612
    .end local v0    # "ex":Ljava/io/IOException;
    :catch_f4
    move-exception v0

    .line 613
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    const-string v1, "MusicPlayer"

    const-string v3, "MP-setDataSourceAsync:IllegalArgumentException"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    invoke-direct {p0, v5, v5}, Lcom/samsung/musicplus/service/MultiPlayer;->handlingExtraErrors(II)Z

    move v1, v2

    .line 615
    goto/16 :goto_46

    .line 616
    .end local v0    # "ex":Ljava/lang/IllegalArgumentException;
    :catch_102
    move-exception v0

    .line 617
    .local v0, "ex":Ljava/lang/IllegalStateException;
    const-string v1, "MusicPlayer"

    const-string v3, "MP-setDataSourceAsync:IllegalStateException"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    invoke-direct {p0, v5, v5}, Lcom/samsung/musicplus/service/MultiPlayer;->handlingExtraErrors(II)Z

    move v1, v2

    .line 619
    goto/16 :goto_46
.end method

.method private setPlayReadyListener(Lcom/samsung/library/music/drm/DrmManager;)V
    .registers 3
    .param p1, "dm"    # Lcom/samsung/library/music/drm/DrmManager;

    .prologue
    .line 486
    new-instance v0, Lcom/samsung/musicplus/service/MultiPlayer$8;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/MultiPlayer$8;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    invoke-virtual {p1, v0}, Lcom/samsung/library/music/drm/DrmManager;->setPlayReadyListener(Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;)V

    .line 527
    return-void
.end method

.method private startBuffering()V
    .registers 3

    .prologue
    .line 938
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 939
    return-void
.end method

.method private stopBuffering()V
    .registers 3

    .prologue
    .line 934
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 935
    return-void
.end method


# virtual methods
.method duration()J
    .registers 6

    .prologue
    .line 815
    const-wide/16 v0, -0x1

    .line 816
    .local v0, "duration":J
    iget v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v3, 0x4

    if-le v2, v3, :cond_12

    .line 817
    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_12

    .line 818
    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    int-to-long v0, v2

    .line 821
    :cond_12
    iget-wide v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mDuration:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_4a

    .line 822
    iput-wide v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mDuration:J

    .line 823
    const-string v2, "MusicPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "duration() : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mCurrentState : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mode : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    :cond_4a
    return-wide v0
.end method

.method getAudioSessionId()I
    .registers 5

    .prologue
    .line 887
    const/4 v0, -0x1

    .line 888
    .local v0, "id":I
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_b

    .line 889
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    .line 891
    :cond_b
    const-string v1, "MusicPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAudioSessionId() : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    return v0
.end method

.method getBufferingPercent()I
    .registers 2

    .prologue
    .line 359
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mBufferPercent:I

    return v0
.end method

.method getMode()I
    .registers 2

    .prologue
    .line 930
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    return v0
.end method

.method getPath()Ljava/lang/String;
    .registers 2

    .prologue
    .line 376
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method getPlaySpeed()F
    .registers 2

    .prologue
    .line 898
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSpeed:F

    return v0
.end method

.method getState()I
    .registers 2

    .prologue
    .line 363
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    return v0
.end method

.method isDrm()Z
    .registers 2

    .prologue
    .line 705
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsDrm:Z

    return v0
.end method

.method isInitialized()Z
    .registers 3

    .prologue
    .line 355
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_7

    const/4 v0, 0x1

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method isNetworkPath()Z
    .registers 4

    .prologue
    .line 1002
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isNetworkPath path : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1004
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    const-string v1, "http:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    const-string v1, "ntcl:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    const-string v1, "slhttp:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    :cond_3c
    const/4 v0, 0x1

    :goto_3d
    return v0

    :cond_3e
    const/4 v0, 0x0

    goto :goto_3d
.end method

.method isPlaying()Z
    .registers 4

    .prologue
    .line 697
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWasPlaying:Z

    iget-boolean v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    if-eq v0, v1, :cond_24

    .line 698
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWasPlaying:Z

    .line 699
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPlaying() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    :cond_24
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    return v0
.end method

.method isPreparing()Z
    .registers 3

    .prologue
    .line 957
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_d

    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSeekRequest:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareRadio:Z

    if-eqz v0, :cond_f

    :cond_d
    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method isReqestingDmrCommend()Z
    .registers 2

    .prologue
    .line 965
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsPauseRequest:Z

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsPlayRequest:Z

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSeekRequest:Z

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsPrepareRequest:Z

    if-nez v0, :cond_14

    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsBuffering:Z

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method isStop()Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 758
    iget v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_a

    iget v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    if-ne v1, v0, :cond_b

    :cond_a
    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method public notifyOpenSessionForSoundAlive(ZZ)V
    .registers 10
    .param p1, "openSession"    # Z
    .param p2, "force"    # Z

    .prologue
    .line 647
    iget-object v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v3

    .line 648
    .local v3, "sessionId":I
    const/4 v0, -0x1

    .line 650
    .local v0, "genre":I
    iget-object v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    if-eqz v4, :cond_15

    .line 651
    iget-object v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->getGenre()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/musicplus/util/SoundAliveUtils;->getSoundaliveAudioEffect(Ljava/lang/String;)I

    move-result v0

    .line 654
    :cond_15
    if-nez p2, :cond_24

    iget-boolean v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsOpenSession:Z

    if-ne p1, v4, :cond_24

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveGenre:I

    if-ne v4, v0, :cond_24

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveSessionId:I

    if-ne v3, v4, :cond_24

    .line 672
    :goto_23
    return-void

    .line 657
    :cond_24
    iput v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveGenre:I

    .line 658
    iput v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveSessionId:I

    .line 659
    iput-boolean p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsOpenSession:Z

    .line 661
    iget-boolean v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsOpenSession:Z

    if-eqz v4, :cond_6c

    const-string v2, "android.media.action.OPEN_AUDIO_EFFECT_CONTROL_SESSION"

    .line 664
    .local v2, "intentString":Ljava/lang/String;
    :goto_30
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 665
    .local v1, "i":Landroid/content/Intent;
    const-string v4, "android.media.extra.AUDIO_SESSION"

    iget v5, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveSessionId:I

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 666
    const-string v4, "android.media.extra.PACKAGE_NAME"

    iget-object v5, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 667
    const-string v4, "com.sec.android.app.Auto"

    iget v5, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mLastSoundAliveGenre:I

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 669
    iget-object v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 670
    const-string v4, "MusicPlayer"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "notifyOpenSessionForSoundAlive OPEN ? "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 661
    .end local v1    # "i":Landroid/content/Intent;
    .end local v2    # "intentString":Ljava/lang/String;
    :cond_6c
    const-string v2, "android.media.action.CLOSE_AUDIO_EFFECT_CONTROL_SESSION"

    goto :goto_30
.end method

.method public notifyReopenSessionForSoundAlive()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 676
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyOpenSessionForSoundAlive(ZZ)V

    .line 677
    invoke-virtual {p0, v1, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyOpenSessionForSoundAlive(ZZ)V

    .line 678
    return-void
.end method

.method pause()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 728
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pause() mode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mCurrentState : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Lcom/samsung/musicplus/service/MultiPlayer$9;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/service/MultiPlayer$9;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iget v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    invoke-static {v2, v3}, Lcom/samsung/musicplus/util/DebugUtils;->getFieldsStringValueNameForDebugging(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 734
    iput-boolean v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    .line 735
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v1, 0x4

    if-le v0, v1, :cond_4b

    .line 736
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_4b

    .line 737
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 740
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 741
    invoke-virtual {p0, v4, v4}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyOpenSessionForSoundAlive(ZZ)V

    .line 746
    :cond_4b
    return-void
.end method

.method position()J
    .registers 7

    .prologue
    .line 835
    const-wide/16 v0, 0x0

    .line 837
    .local v0, "position":J
    iget v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v3, 0x4

    if-le v2, v3, :cond_12

    .line 838
    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_12

    .line 839
    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    int-to-long v0, v2

    .line 843
    :cond_12
    iget-wide v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPosition:J

    const-wide/16 v4, 0x1388

    sub-long v4, v0, v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_4e

    .line 844
    iput-wide v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPosition:J

    .line 845
    const-string v2, "MusicPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "position() : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mCurrentState : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mode : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    :cond_4e
    return-wide v0
.end method

.method release()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 796
    const-string v0, "MusicPlayer"

    const-string v1, "release()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 798
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->stop()V

    .line 799
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_16

    .line 800
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 801
    iput-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 803
    :cond_16
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_21

    .line 804
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 805
    iput-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 807
    :cond_21
    return-void
.end method

.method seek(J)J
    .registers 8
    .param p1, "whereto"    # J

    .prologue
    .line 852
    const-string v2, "MusicPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "seek() : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->duration()J

    move-result-wide v0

    .line 854
    .local v0, "duration":J
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-gez v2, :cond_24

    .line 855
    const-wide/16 p1, 0x0

    .line 857
    :cond_24
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_32

    cmp-long v2, p1, v0

    if-lez v2, :cond_32

    .line 858
    invoke-direct {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->playComplete()V

    .line 867
    .end local v0    # "duration":J
    :goto_31
    return-wide v0

    .line 862
    .restart local v0    # "duration":J
    :cond_32
    iget v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v3, 0x4

    if-le v2, v3, :cond_41

    .line 863
    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_41

    .line 864
    iget-object v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    long-to-int v3, p1

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_41
    move-wide v0, p1

    .line 867
    goto :goto_31
.end method

.method setAudioSessionId(I)V
    .registers 5
    .param p1, "sessionId"    # I

    .prologue
    .line 880
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAudioSessionId() : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_21

    .line 882
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setAudioSessionId(I)V

    .line 884
    :cond_21
    return-void
.end method

.method setDataSource(Landroid/net/Uri;Ljava/lang/String;ZJZ)Z
    .registers 14
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "play"    # Z
    .param p4, "position"    # J
    .param p6, "byUser"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 405
    const-string v3, "MusicPlayer"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setDataSource() uri : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " path : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " makeToPlay : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " position : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " byUser : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mCurrentState : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Lcom/samsung/musicplus/service/MultiPlayer$7;

    invoke-direct {v5, p0}, Lcom/samsung/musicplus/service/MultiPlayer$7;-><init>(Lcom/samsung/musicplus/service/MultiPlayer;)V

    iget v6, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    invoke-static {v5, v6}, Lcom/samsung/musicplus/util/DebugUtils;->getFieldsStringValueNameForDebugging(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    if-nez p2, :cond_5a

    .line 443
    :cond_59
    :goto_59
    return v1

    .line 413
    :cond_5a
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareRadio:Z

    .line 414
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mUri:Landroid/net/Uri;

    .line 415
    iput-object p2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPath:Ljava/lang/String;

    .line 416
    iput-boolean p3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    .line 417
    iput-wide p4, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSeekPosition:J

    .line 418
    iput v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mBufferPercent:I

    .line 420
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareHandler:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 421
    iget v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_75

    .line 424
    invoke-direct {p0, p1, p2, p4, p5}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSourceAfterPrepared(Landroid/net/Uri;Ljava/lang/String;J)V

    move v1, v2

    .line 425
    goto :goto_59

    .line 428
    :cond_75
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/library/music/drm/DrmManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/drm/DrmManager;

    move-result-object v0

    .line 429
    .local v0, "dm":Lcom/samsung/library/music/drm/DrmManager;
    const-string v3, "MusicPlayer"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setDataSource() drm path :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mSkipDrmPath : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSkipDrmPath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSkipDrmPath:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b8

    invoke-virtual {v0, p2}, Lcom/samsung/library/music/drm/DrmManager;->isDrm(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b8

    .line 431
    invoke-direct {p0, p2, p6, v0}, Lcom/samsung/musicplus/service/MultiPlayer;->isPlayableDrm(Ljava/lang/String;ZLcom/samsung/library/music/drm/DrmManager;)Z

    move-result v2

    if-eqz v2, :cond_59

    .line 432
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSourceInternal(Landroid/net/Uri;Ljava/lang/String;ZJ)Z

    move-result v1

    goto :goto_59

    .line 436
    :cond_b8
    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSkipDrmPath:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ca

    .line 437
    iput-boolean v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsDrm:Z

    .line 441
    :goto_c2
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSkipDrmPath:Ljava/lang/String;

    .line 443
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSourceInternal(Landroid/net/Uri;Ljava/lang/String;ZJ)Z

    move-result v1

    goto :goto_59

    .line 439
    :cond_ca
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsDrm:Z

    goto :goto_c2
.end method

.method setHandler(Landroid/os/Handler;)V
    .registers 2
    .param p1, "handler"    # Landroid/os/Handler;

    .prologue
    .line 367
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mHandler:Landroid/os/Handler;

    .line 368
    return-void
.end method

.method setListManager(Lcom/samsung/musicplus/service/PlayerListManager;)V
    .registers 2
    .param p1, "manager"    # Lcom/samsung/musicplus/service/PlayerListManager;

    .prologue
    .line 688
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    .line 689
    return-void
.end method

.method setOnPreparedListener(Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;)V
    .registers 2
    .param p1, "l"    # Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;

    .prologue
    .line 351
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMultiPlayerPreparedListener:Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;

    .line 352
    return-void
.end method

.method setPlaySpeed(F)V
    .registers 4
    .param p1, "speed"    # F

    .prologue
    .line 907
    iput p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSpeed:F

    .line 908
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 909
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v1, 0x4

    if-le v0, v1, :cond_f

    .line 912
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mRestorePlaySpeed:Z

    .line 915
    :cond_f
    return-void
.end method

.method setRadioPrepare(Z)V
    .registers 2
    .param p1, "prepare"    # Z

    .prologue
    .line 961
    iput-boolean p1, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mPrepareRadio:Z

    .line 962
    return-void
.end method

.method setVolume(F)V
    .registers 5
    .param p1, "vol"    # F

    .prologue
    .line 871
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVolume() : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v1, 0x4

    if-le v0, v1, :cond_26

    .line 873
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_26

    .line 874
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 877
    :cond_26
    return-void
.end method

.method start()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 709
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "start() mode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMode:I

    .line 713
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    .line 714
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mCurrentState:I

    const/4 v1, 0x4

    if-le v0, v1, :cond_3a

    .line 715
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_3a

    .line 716
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mRestorePlaySpeed:Z

    if-eqz v0, :cond_31

    .line 717
    iget v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mSpeed:F

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/MultiPlayer;->setPlaySpeed(F)V

    .line 719
    :cond_31
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 720
    const/4 v0, 0x0

    invoke-virtual {p0, v3, v0}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyOpenSessionForSoundAlive(ZZ)V

    .line 725
    :cond_3a
    return-void
.end method

.method stop()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 749
    const-string v0, "MusicPlayer"

    const-string v1, "stop()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/MultiPlayer;->isStop()Z

    move-result v0

    if-nez v0, :cond_15

    .line 751
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/MultiPlayer;->reset(Z)V

    .line 752
    invoke-virtual {p0, v2, v2}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyOpenSessionForSoundAlive(ZZ)V

    .line 754
    :cond_15
    iput-boolean v2, p0, Lcom/samsung/musicplus/service/MultiPlayer;->mIsSupposedToBePlaying:Z

    .line 755
    return-void
.end method
