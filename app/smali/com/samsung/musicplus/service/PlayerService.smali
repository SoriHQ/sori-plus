.class public Lcom/samsung/musicplus/service/PlayerService;
.super Landroid/app/Service;
.source "PlayerService.java"

# interfaces
.implements Lcom/samsung/musicplus/service/PlayerServiceCommandAction;
.implements Lcom/samsung/musicplus/service/PlayerServiceStateAction;
.implements Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;
.implements Lcom/samsung/musicplus/settings/PlayerSettingPreference;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/service/PlayerService$ServiceStub;,
        Lcom/samsung/musicplus/service/PlayerService$ActivityManagerCompat;,
        Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;,
        Lcom/samsung/musicplus/service/PlayerService$ToastHandler;,
        Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;
    }
.end annotation


# static fields
.field private static final CHANGE_PLAYER:I = 0x9

.field private static final CHANGE_PLAYER_AUTO_PLAY:I = 0x64

.field private static final CLASSNAME:Ljava/lang/String;

.field private static final COMPONENT_NAME:Landroid/content/ComponentName;

.field private static final DRM_REQUEST:I = 0x4

.field private static final FADE_DOWN:I = 0xa

.field private static final FADE_UP:I = 0xb

.field private static final FOCUS_CHANGE:I = 0xc

.field private static final IDLE_DELAY:I = 0xea60

.field private static final IGNORE_BY_USER:Z = true

.field private static final INTERNAL_PLAYER_STATE_CHANGED:I = 0x8

.field private static final MAX_VOLUME:F = 1.0f

.field private static final MEDIA_ERROR:I = 0x3

.field private static final NOTIFICATION_PERFORMANCE_LOG:Z = true

.field private static final NOTI_STATUS:I = 0x7010002

.field private static final NOTI_STATUS_FOR_NOX:I = 0x7010003

.field private static final PLAYER_BUFFERING_START:I = 0x5

.field private static final PLAYER_BUFFERING_STOP:I = 0x6

.field private static final PREV_MOVE:I = 0xbb8

.field private static final REFRESH_DEVICE:I = 0x1

.field public static final REPEAT_ALL:I = 0x2

.field public static final REPEAT_OFF:I = 0x0

.field public static final REPEAT_ONE:I = 0x1

.field private static final REPEAT_RATIO:I = 0x2

.field private static final RESET_REPEAT_COUNT:I = 0xd

.field private static final SAVE_QUEUE:I = 0xf

.field private static final SEEK_READY:I = 0xe

.field private static final SELECT_DEVICE:I = 0x0

.field private static final SERVER_DIED:I = 0x2

.field public static final SHUFFLE_NONE:I = 0x0

.field public static final SHUFFLE_NORMAL:I = 0x1

.field private static final STOP_MSG_KILL_PROCESS:I = 0xb

.field private static final SUPPORT_CONTROL_CLIENT:Z

.field private static final TAG:Ljava/lang/String; = "MusicService"

.field private static final TEST_FLAG_REWIND_WITH_DB_DURATION:Z = true

.field private static final TIME_SKIP_MIDDLE_INDEX:I = 0x2

.field private static final TIME_SKIP_VALUE:[I

.field private static final TRACK_ENDED:I = 0x1

.field private static final UNDEFINED:I = -0x1

.field private static sService:Lcom/samsung/musicplus/service/PlayerService;


# instance fields
.field private final mAlbumArtHandler:Landroid/os/Handler;

.field private mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

.field private final mAudioPathHandler:Landroid/os/Handler;

.field private mBaeVolume:I

.field private final mBinder:Landroid/os/IBinder;

.field private mBluetoothA2dp:Landroid/bluetooth/BluetoothA2dp;

.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

.field private final mCommandReceiver:Landroid/content/BroadcastReceiver;

.field private mControlClient:Landroid/media/RemoteControlClient;

.field private mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

.field private mCurrentSongObserver:Landroid/database/ContentObserver;

.field private final mDelayedStopHandler:Landroid/os/Handler;

.field private mErrorCount:I

.field private mFirstLoader:Z

.field private final mHeadsetReceiver:Landroid/content/BroadcastReceiver;

.field private mIgnoreNoisy:Z

.field private mIsConnectingWfd:Z

.field private mIsRegistered:Z

.field private mIsSeekReady:Z

.field private mIsShowNotification:Z

.field private final mListLoader:Landroid/os/Handler;

.field private mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

.field private mMaxVolume:F

.field private mNotiManager:Landroid/app/NotificationManager;

.field private mNotification:Landroid/app/Notification;

.field private mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

.field private mObserverForUpsmChange:Landroid/database/ContentObserver;

.field private mOpenUriFailed:I

.field private final mPackageStopHandler:Landroid/os/Handler;

.field private mPausedByTransientLossOfFocus:Z

.field private mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

.field private final mPlayerHandler:Landroid/os/Handler;

.field private mPreferences:Landroid/content/SharedPreferences;

.field private mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

.field private mRepeatCount:I

.field private mServiceAppWidggetManger:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

.field private mServiceInUse:Z

.field private mServiceStartId:I

.field private final mSettingReceiver:Landroid/content/BroadcastReceiver;

.field private final mSystemReceiver:Landroid/content/BroadcastReceiver;

.field private mToast:Landroid/widget/Toast;

.field private mToastHandler:Lcom/samsung/musicplus/service/PlayerService$ToastHandler;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 114
    const-class v0, Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/service/PlayerService;->CLASSNAME:Ljava/lang/String;

    .line 116
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.sori.music"

    const-class v2, Lcom/samsung/musicplus/service/MediaButtonReceiver;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/musicplus/service/PlayerService;->COMPONENT_NAME:Landroid/content/ComponentName;

    .line 169
    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_24

    sput-object v0, Lcom/samsung/musicplus/service/PlayerService;->TIME_SKIP_VALUE:[I

    .line 221
    sget-boolean v0, Lcom/samsung/musicplus/util/Version;->LIBRARY_OVER_API_1:Z

    sput-boolean v0, Lcom/samsung/musicplus/service/PlayerService;->SUPPORT_CONTROL_CLIENT:Z

    return-void

    .line 169
    :array_24
    .array-data 4
        0x7d0
        0xbb8
        0xfa0
        0x1f40
        0x3e80
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 110
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 154
    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceStartId:I

    .line 185
    iput v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mRepeatCount:I

    .line 192
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    .line 199
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$ServiceStub;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$ServiceStub;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mBinder:Landroid/os/IBinder;

    .line 205
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    .line 229
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceInUse:Z

    .line 232
    iput v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I

    .line 235
    iput v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mOpenUriFailed:I

    .line 241
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F

    .line 290
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsConnectingWfd:Z

    .line 299
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsSeekReady:Z

    .line 301
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$1;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$1;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    .line 537
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$2;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$2;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 544
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$3;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAlbumArtHandler:Landroid/os/Handler;

    .line 559
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$4;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$4;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mDelayedStopHandler:Landroid/os/Handler;

    .line 580
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$5;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$5;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mCommandReceiver:Landroid/content/BroadcastReceiver;

    .line 587
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$6;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$6;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioPathHandler:Landroid/os/Handler;

    .line 599
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$7;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$7;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mHeadsetReceiver:Landroid/content/BroadcastReceiver;

    .line 670
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$8;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$8;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mSettingReceiver:Landroid/content/BroadcastReceiver;

    .line 711
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$9;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$9;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mSystemReceiver:Landroid/content/BroadcastReceiver;

    .line 998
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mFirstLoader:Z

    .line 1001
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$14;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$14;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListLoader:Landroid/os/Handler;

    .line 1845
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$17;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$17;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    .line 2354
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mIgnoreNoisy:Z

    .line 2389
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$19;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$19;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPackageStopHandler:Landroid/os/Handler;

    .line 2974
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsRegistered:Z

    .line 2991
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$20;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/service/PlayerService$20;-><init>(Lcom/samsung/musicplus/service/PlayerService;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mCurrentSongObserver:Landroid/database/ContentObserver;

    .line 3016
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$21;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/samsung/musicplus/service/PlayerService$21;-><init>(Lcom/samsung/musicplus/service/PlayerService;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mObserverForUpsmChange:Landroid/database/ContentObserver;

    .line 3027
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$ToastHandler;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/PlayerService$ToastHandler;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mToastHandler:Lcom/samsung/musicplus/service/PlayerService$ToastHandler;

    .line 3204
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/musicplus/service/PlayerService;)F
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F

    return v0
.end method

.method static synthetic access$002(Lcom/samsung/musicplus/service/PlayerService;F)F
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # F

    .prologue
    .line 110
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F

    return p1
.end method

.method static synthetic access$100(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/PlayerListManager;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/samsung/musicplus/service/PlayerService;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->nextInternal(Z)V

    return-void
.end method

.method static synthetic access$1100(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/samsung/musicplus/service/PlayerService;ZZJF)V
    .registers 6
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z
    .param p2, "x2"    # Z
    .param p3, "x3"    # J
    .param p5, "x4"    # F

    .prologue
    .line 110
    invoke-direct/range {p0 .. p5}, Lcom/samsung/musicplus/service/PlayerService;->setPlaybackState(ZZJF)V

    return-void
.end method

.method static synthetic access$1302(Lcom/samsung/musicplus/service/PlayerService;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # I

    .prologue
    .line 110
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mRepeatCount:I

    return p1
.end method

.method static synthetic access$1400(Lcom/samsung/musicplus/service/PlayerService;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    return v0
.end method

.method static synthetic access$1402(Lcom/samsung/musicplus/service/PlayerService;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    iput-boolean p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/samsung/musicplus/service/PlayerService;Landroid/graphics/Bitmap;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Landroid/graphics/Bitmap;

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->updateNotificationAlbumArt(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/media/RemoteControlClient;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/samsung/musicplus/service/PlayerService;Landroid/graphics/Bitmap;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Landroid/graphics/Bitmap;

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->updateRemoteClient(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/samsung/musicplus/service/PlayerService;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceInUse:Z

    return v0
.end method

.method static synthetic access$1900(Lcom/samsung/musicplus/service/PlayerService;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    return v0
.end method

.method static synthetic access$200(Lcom/samsung/musicplus/service/PlayerService;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I

    return v0
.end method

.method static synthetic access$2000(Lcom/samsung/musicplus/service/PlayerService;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceStartId:I

    return v0
.end method

.method static synthetic access$202(Lcom/samsung/musicplus/service/PlayerService;I)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # I

    .prologue
    .line 110
    iput p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I

    return p1
.end method

.method static synthetic access$208(Lcom/samsung/musicplus/service/PlayerService;)I
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I

    return v0
.end method

.method static synthetic access$2100(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPackageStopHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Intent;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Landroid/content/Intent;

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->handleCommandIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioPathHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/library/music/audio/SecAudioManager;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    return-object v0
.end method

.method static synthetic access$2500(Lcom/samsung/musicplus/service/PlayerService;)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->isMidi()Z

    move-result v0

    return v0
.end method

.method static synthetic access$2600(Lcom/samsung/musicplus/service/PlayerService;Z)F
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->getMidiVolumeRatio(Z)F

    move-result v0

    return v0
.end method

.method static synthetic access$2700(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->updateNotificationAllInfo()V

    return-void
.end method

.method static synthetic access$2800(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->stop()V

    return-void
.end method

.method static synthetic access$2900(Lcom/samsung/musicplus/service/PlayerService;I)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # I

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->simpleWarningNoti(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/samsung/musicplus/service/PlayerService;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V

    return-void
.end method

.method static synthetic access$3000(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->notifySettingToRemoteClient()V

    return-void
.end method

.method static synthetic access$3200(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->reloadQueue()V

    return-void
.end method

.method static synthetic access$3302(Lcom/samsung/musicplus/service/PlayerService;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    iput-boolean p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mFirstLoader:Z

    return p1
.end method

.method static synthetic access$3400(Lcom/samsung/musicplus/service/PlayerService;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->saveQueue(Z)V

    return-void
.end method

.method static synthetic access$3502(Lcom/samsung/musicplus/service/PlayerService;Landroid/bluetooth/BluetoothA2dp;)Landroid/bluetooth/BluetoothA2dp;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Landroid/bluetooth/BluetoothA2dp;

    .prologue
    .line 110
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothA2dp:Landroid/bluetooth/BluetoothA2dp;

    return-object p1
.end method

.method static synthetic access$3602(Lcom/samsung/musicplus/service/PlayerService;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    iput-boolean p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mIgnoreNoisy:Z

    return p1
.end method

.method static synthetic access$3700(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->setAgingTimer()V

    return-void
.end method

.method static synthetic access$3800(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->updateNotificationPlayStatus()V

    return-void
.end method

.method static synthetic access$3900(Lcom/samsung/musicplus/service/PlayerService;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->notifyMusicInfo(Z)V

    return-void
.end method

.method static synthetic access$400(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/service/MultiPlayer;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    return-object v0
.end method

.method static synthetic access$4000(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->handleMetaEdited()V

    return-void
.end method

.method static synthetic access$4100(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/IBinder;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mBinder:Landroid/os/IBinder;

    return-object v0
.end method

.method static synthetic access$4200(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;I)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # I

    .prologue
    .line 110
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/service/PlayerService;->savePreferences(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$4300(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;F)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # F

    .prologue
    .line 110
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/service/PlayerService;->savePreferences(Ljava/lang/String;F)V

    return-void
.end method

.method static synthetic access$4400(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;Z)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Z

    .prologue
    .line 110
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/service/PlayerService;->savePreferences(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$4500(Lcom/samsung/musicplus/service/PlayerService;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;

    .prologue
    .line 110
    invoke-direct {p0, p1, p2}, Lcom/samsung/musicplus/service/PlayerService;->savePreferences(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$502(Lcom/samsung/musicplus/service/PlayerService;Z)Z
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    iput-boolean p1, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsSeekReady:Z

    return p1
.end method

.method static synthetic access$600(Lcom/samsung/musicplus/service/PlayerService;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Lcom/samsung/musicplus/service/PlayerService;)Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    return-object v0
.end method

.method static synthetic access$800(Lcom/samsung/musicplus/service/PlayerService;Z)V
    .registers 2
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;
    .param p1, "x1"    # Z

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->sendPlayerBuffering(Z)V

    return-void
.end method

.method static synthetic access$900(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 1
    .param p0, "x0"    # Lcom/samsung/musicplus/service/PlayerService;

    .prologue
    .line 110
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->savePlayPosition()V

    return-void
.end method

.method private cancelAgingTimeOut()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 2964
    const-string v1, "alarm"

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 2965
    .local v0, "am":Landroid/app/AlarmManager;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.android.app.music.intent.action.WRITE_LOG"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v3, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 2966
    return-void
.end method

.method private cancelServiceTimeOut()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 2941
    const-string v1, "MusicService"

    const-string v2, "cancelServiceTimeOut()"

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2942
    const-string v1, "alarm"

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 2943
    .local v0, "am":Landroid/app/AlarmManager;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.musicplus.musicservicecommand.ACTION_MUSIC_CLOSE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v3, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 2944
    return-void
.end method

.method private createControlClient(Landroid/content/ComponentName;)V
    .registers 6
    .param p1, "cm"    # Landroid/content/ComponentName;

    .prologue
    const/4 v3, 0x0

    .line 932
    sget-boolean v2, Lcom/samsung/musicplus/util/Version;->ANDROID_UNDER_KITKAT:Z

    if-eqz v2, :cond_6

    .line 992
    :goto_5
    return-void

    .line 936
    :cond_6
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 937
    .local v0, "mediaButton":Landroid/content/Intent;
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 938
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 940
    .local v1, "pi":Landroid/app/PendingIntent;
    new-instance v2, Landroid/media/RemoteControlClient;

    invoke-direct {v2, v1}, Landroid/media/RemoteControlClient;-><init>(Landroid/app/PendingIntent;)V

    iput-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    .line 941
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    const/16 v3, 0x1ff

    invoke-static {v2, v3}, Lcom/sori/shim/S;->RemoteControlClient_setTransportControlFlags(Landroid/media/RemoteControlClient;I)V

    .line 950
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    new-instance v3, Lcom/samsung/musicplus/service/PlayerService$11;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/service/PlayerService$11;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    invoke-virtual {v2, v3}, Landroid/media/RemoteControlClient;->setPlaybackPositionUpdateListener(Landroid/media/RemoteControlClient$OnPlaybackPositionUpdateListener;)V

    .line 960
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    new-instance v3, Lcom/samsung/musicplus/service/PlayerService$12;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/service/PlayerService$12;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    invoke-virtual {v2, v3}, Landroid/media/RemoteControlClient;->setOnGetPlaybackPositionListener(Landroid/media/RemoteControlClient$OnGetPlaybackPositionListener;)V

    .line 968
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    new-instance v3, Lcom/samsung/musicplus/service/PlayerService$13;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/service/PlayerService$13;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    invoke-static {v2, v3}, Lcom/samsung/library/music/audio/RemoteControlClientCompat;->setCommandSetListener(Landroid/media/RemoteControlClient;Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;)V

    .line 991
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    invoke-virtual {v2, v3}, Lcom/samsung/library/music/audio/SecAudioManager;->registerRemoteControlClient(Landroid/media/RemoteControlClient;)V

    goto :goto_5
.end method

.method private createNotificationView()Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;
    .registers 4

    .prologue
    .line 2758
    new-instance v0, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f04004f

    invoke-direct {v0, p0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;-><init>(Lcom/samsung/musicplus/service/PlayerService;Landroid/content/Context;I)V

    return-object v0
.end method

.method private forward()V
    .registers 7

    .prologue
    .line 2038
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->isSupportForward()Z

    move-result v2

    if-nez v2, :cond_7

    .line 2044
    :goto_6
    return-void

    .line 2042
    :cond_7
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/MultiPlayer;->position()J

    move-result-wide v2

    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->getSkippingTime()I

    move-result v4

    int-to-long v4, v4

    add-long v0, v2, v4

    .line 2043
    .local v0, "time":J
    invoke-virtual {p0, v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->seek(J)J

    goto :goto_6
.end method

.method private getDurationFromDb()J
    .registers 3

    .prologue
    .line 2233
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getInstance()Lcom/samsung/musicplus/service/PlayerService;
    .registers 1

    .prologue
    .line 791
    sget-object v0, Lcom/samsung/musicplus/service/PlayerService;->sService:Lcom/samsung/musicplus/service/PlayerService;

    return-object v0
.end method

.method private getMaxVolumeRatio()F
    .registers 3

    .prologue
    .line 2411
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->isMidi()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 2414
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v1}, Lcom/samsung/library/music/audio/SecAudioManager;->isAudioPathEarjack()Z

    move-result v1

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->getMidiVolumeRatio(Z)F

    move-result v0

    .line 2418
    .local v0, "volume":F
    :goto_10
    return v0

    .line 2416
    .end local v0    # "volume":F
    :cond_11
    const/high16 v0, 0x3f800000    # 1.0f

    .restart local v0    # "volume":F
    goto :goto_10
.end method

.method private getMidiVolumeRatio(Z)F
    .registers 6
    .param p1, "isEarJackConnected"    # Z

    .prologue
    .line 2430
    if-eqz p1, :cond_2b

    .line 2431
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v1}, Lcom/samsung/library/music/audio/SecAudioManager;->getMidiHeadsetVolume()F

    move-result v0

    .line 2435
    .local v0, "volume":F
    :goto_8
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMidiVolume "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " isEarJackConnected : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2436
    return v0

    .line 2433
    .end local v0    # "volume":F
    :cond_2b
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v1}, Lcom/samsung/library/music/audio/SecAudioManager;->getMidiSpeakerVolume()F

    move-result v0

    .restart local v0    # "volume":F
    goto :goto_8
.end method

.method private getResizedBitmapForNotification(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 5
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    .line 2838
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0c012e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 2839
    .local v0, "size":I
    const/4 v1, 0x1

    invoke-static {p1, v0, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    return-object v1
.end method

.method private getSkippingTime()I
    .registers 6

    .prologue
    const/16 v4, 0xd

    .line 2024
    iget v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mRepeatCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mRepeatCount:I

    div-int/lit8 v0, v1, 0x2

    .line 2026
    .local v0, "index":I
    sget-object v1, Lcom/samsung/musicplus/service/PlayerService;->TIME_SKIP_VALUE:[I

    array-length v1, v1

    if-lt v0, v1, :cond_14

    .line 2027
    sget-object v1, Lcom/samsung/musicplus/service/PlayerService;->TIME_SKIP_VALUE:[I

    array-length v1, v1

    add-int/lit8 v0, v1, -0x1

    .line 2031
    :cond_14
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2032
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2033
    sget-object v1, Lcom/samsung/musicplus/service/PlayerService;->TIME_SKIP_VALUE:[I

    aget v1, v1, v0

    return v1
.end method

.method private handleCommandIntent(Landroid/content/Intent;)V
    .registers 25
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 1179
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v15

    .line 1180
    .local v15, "action":Ljava/lang/String;
    const-string v2, "command"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1181
    .local v16, "cmd":Ljava/lang/String;
    const-string v2, "MusicService"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " handleCommandIntent action "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, " "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v0, p0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, " command : "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v0, v16

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1185
    const-string v2, "MusicPlayer"

    const-string v10, "from"

    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 1344
    :cond_4c
    :goto_4c
    return-void

    .line 1189
    :cond_4d
    const-string v2, "com.samsung.musicplus.musicservicecommand.togglepause"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5f

    const-string v2, "togglepause"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_70

    .line 1190
    :cond_5f
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 1191
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    goto :goto_4c

    .line 1193
    :cond_69
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->play(Z)V

    goto :goto_4c

    .line 1195
    :cond_70
    const-string v2, "play"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_81

    .line 1196
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->play(Z)V

    goto :goto_4c

    .line 1197
    :cond_81
    const-string v2, "com.samsung.musicplus.musicservicecommand.pause"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_93

    const-string v2, "pause"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_97

    .line 1198
    :cond_93
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    goto :goto_4c

    .line 1199
    :cond_97
    const-string v2, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a7

    const-string v2, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b1

    .line 1201
    :cond_a7
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mIgnoreNoisy:Z

    if-nez v2, :cond_4c

    .line 1202
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    goto :goto_4c

    .line 1204
    :cond_b1
    const-string v2, "com.samsung.musicplus.musicservicecommand.next"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c3

    const-string v2, "next"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ed

    .line 1205
    :cond_c3
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->reloadQueueIfNoList()V

    .line 1206
    const-string v2, "force"

    const/4 v10, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v10}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v17

    .line 1207
    .local v17, "force":Z
    if-eqz v17, :cond_e5

    .line 1208
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v20

    .line 1209
    .local v20, "wasPlaying":Z
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->next(Z)V

    .line 1210
    if-nez v20, :cond_4c

    .line 1212
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->play(Z)V

    goto/16 :goto_4c

    .line 1215
    .end local v20    # "wasPlaying":Z
    :cond_e5
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->next(Z)V

    goto/16 :goto_4c

    .line 1217
    .end local v17    # "force":Z
    :cond_ed
    const-string v2, "com.samsung.musicplus.musicservicecommand.previous"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ff

    const-string v2, "previous"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_129

    .line 1218
    :cond_ff
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->reloadQueueIfNoList()V

    .line 1219
    const-string v2, "force"

    const/4 v10, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v10}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v17

    .line 1220
    .restart local v17    # "force":Z
    if-eqz v17, :cond_121

    .line 1221
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v20

    .line 1223
    .restart local v20    # "wasPlaying":Z
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->prev(Z)V

    .line 1224
    if-nez v20, :cond_4c

    .line 1226
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->play(Z)V

    goto/16 :goto_4c

    .line 1229
    .end local v20    # "wasPlaying":Z
    :cond_121
    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->prev(Z)V

    goto/16 :goto_4c

    .line 1231
    .end local v17    # "force":Z
    :cond_129
    const-string v2, "fastforward_down"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13b

    const-string v2, "com.samsung.musicplus.musicservicecommand.ff.down"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_170

    .line 1232
    :cond_13b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    if-eqz v2, :cond_148

    .line 1233
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    .line 1235
    :cond_148
    new-instance v2, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-direct {v2}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;-><init>()V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    .line 1236
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    const/4 v10, 0x3

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v13, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    aput-object v14, v10, v13

    const/4 v13, 0x1

    const/4 v14, 0x0

    aput-object v14, v10, v13

    const/4 v13, 0x2

    const/4 v14, 0x1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    aput-object v14, v10, v13

    invoke-virtual {v2, v10}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_4c

    .line 1238
    :cond_170
    const-string v2, "fastforward_up"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_182

    const-string v2, "com.samsung.musicplus.musicservicecommand.ff.up"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_191

    .line 1239
    :cond_182
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    if-eqz v2, :cond_4c

    .line 1240
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    goto/16 :goto_4c

    .line 1242
    :cond_191
    const-string v2, "rewind_down"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a3

    const-string v2, "com.samsung.musicplus.musicservicecommand.rew.down"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d8

    .line 1243
    :cond_1a3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    if-eqz v2, :cond_1b0

    .line 1244
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    .line 1246
    :cond_1b0
    new-instance v2, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-direct {v2}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;-><init>()V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    .line 1247
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    const/4 v10, 0x3

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v13, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    aput-object v14, v10, v13

    const/4 v13, 0x1

    const/4 v14, 0x0

    aput-object v14, v10, v13

    const/4 v13, 0x2

    const/4 v14, 0x2

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    aput-object v14, v10, v13

    invoke-virtual {v2, v10}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto/16 :goto_4c

    .line 1248
    :cond_1d8
    const-string v2, "rewind_up"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1ea

    const-string v2, "com.samsung.musicplus.musicservicecommand.rew.up"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f9

    .line 1249
    :cond_1ea
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    if-eqz v2, :cond_4c

    .line 1250
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mControlTask:Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;

    invoke-virtual {v2}, Lcom/samsung/musicplus/widget/control/FowardRewindControlTask;->setCancel()V

    goto/16 :goto_4c

    .line 1252
    :cond_1f9
    const-string v2, "com.samsung.musicplus.action.PLAYBACK_FORWARD"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20b

    const-string v2, "fastforward"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_210

    .line 1253
    :cond_20b
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->forward()V

    goto/16 :goto_4c

    .line 1254
    :cond_210
    const-string v2, "com.samsung.musicplus.action.PLAYBACK_REWIND"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_222

    const-string v2, "rewind"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_227

    .line 1255
    :cond_222
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->rewind()V

    goto/16 :goto_4c

    .line 1256
    :cond_227
    const-string v2, "stop"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25a

    .line 1257
    const-string v2, "from"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 1258
    .local v18, "from":Ljava/lang/String;
    if-eqz v18, :cond_255

    .line 1259
    const-string v2, "MusicService"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "EXTRA_CMD_STOP from : "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1261
    :cond_255
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->stop()V

    goto/16 :goto_4c

    .line 1262
    .end local v18    # "from":Ljava/lang/String;
    :cond_25a
    const-string v2, "com.samsung.musicplus.musicservicecommand.ACTION_MUSIC_CLOSE"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29a

    .line 1263
    const-string v2, "from"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 1264
    .restart local v18    # "from":Ljava/lang/String;
    if-eqz v18, :cond_286

    .line 1265
    const-string v2, "MusicService"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "ACTION_MUSIC_CLOSE from : "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v0, v18

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1267
    :cond_286
    const-string v2, "time_out"

    move-object/from16 v0, v18

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_295

    .line 1269
    invoke-direct/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->hideNotification()V

    goto/16 :goto_4c

    .line 1271
    :cond_295
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->stopMusicPackage()V

    goto/16 :goto_4c

    .line 1273
    .end local v18    # "from":Ljava/lang/String;
    :cond_29a
    const-string v2, "com.samsung.musicplus.intent.action.UPDATE_WIDGET"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b8

    .line 1277
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mServiceAppWidggetManger:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    const-string v10, "com.android.music.metachanged"

    invoke-virtual {v2, v10}, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;->performUpdate(Ljava/lang/String;)V

    .line 1278
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/samsung/musicplus/service/PlayerService;->mDelayedStopHandler:Landroid/os/Handler;

    const/16 v10, 0xb

    const-wide/16 v13, 0x7d0

    invoke-virtual {v2, v10, v13, v14}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_4c

    .line 1279
    :cond_2b8
    const-string v2, "com.samsung.musicplus.intent.action.PLAY_WIDGET_LIST"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d9

    .line 1280
    const-string v2, "list"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getLongArrayExtra(Ljava/lang/String;)[J

    move-result-object v5

    .line 1281
    .local v5, "list":[J
    const-string v2, "listPosition"

    const/4 v10, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 1282
    .local v6, "position":I
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v5, v6, v2}, Lcom/samsung/musicplus/service/PlayerService;->open([JIZ)V

    goto/16 :goto_4c

    .line 1283
    .end local v5    # "list":[J
    .end local v6    # "position":I
    :cond_2d9
    const-string v2, "com.samsung.musicplus.action.SERVICE_COMMAND"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32c

    const-string v2, "openList"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32c

    .line 1284
    const-string v2, "listType"

    const v10, 0x20001

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 1285
    .local v3, "type":I
    const-string v2, "listQueryKey"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1286
    .local v4, "key":Ljava/lang/String;
    const-string v2, "list"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getLongArrayExtra(Ljava/lang/String;)[J

    move-result-object v5

    .line 1287
    .restart local v5    # "list":[J
    const-string v2, "listPosition"

    const/4 v10, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 1289
    .restart local v6    # "position":I
    const-wide/16 v7, 0x0

    .line 1290
    .local v7, "seekPosition":J
    if-eqz v5, :cond_324

    array-length v2, v5

    if-lez v2, :cond_324

    aget-wide v13, v5, v6

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v21

    cmp-long v2, v13, v21

    if-nez v2, :cond_324

    .line 1291
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v7

    .line 1293
    :cond_324
    const/4 v9, 0x1

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v9}, Lcom/samsung/musicplus/service/PlayerService;->open(ILjava/lang/String;[JIJZ)V

    goto/16 :goto_4c

    .line 1294
    .end local v3    # "type":I
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "list":[J
    .end local v6    # "position":I
    .end local v7    # "seekPosition":J
    :cond_32c
    const-string v2, "com.samsung.musicplus.intent.action.MUSIC_AUTO_OFF"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_349

    .line 1295
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    .line 1296
    const-string v2, "MusicService"

    const-string v10, "Music Playing paused because of music auto off setting"

    invoke-static {v2, v10}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1298
    const-string v2, "music_auto_off"

    const-string v10, "completed"

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v10}, Lcom/samsung/musicplus/service/PlayerService;->savePreferences(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4c

    .line 1299
    :cond_349
    const-string v2, "com.android.music.settingchanged"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_370

    .line 1302
    const-string v2, "shuffle"

    const/4 v10, -0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v19

    .line 1303
    .local v19, "shuffle":I
    const/4 v2, -0x1

    move/from16 v0, v19

    if-eq v0, v2, :cond_4c

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v2

    move/from16 v0, v19

    if-eq v2, v0, :cond_4c

    .line 1304
    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->setShuffle(I)V

    goto/16 :goto_4c

    .line 1306
    .end local v19    # "shuffle":I
    :cond_370
    const-string v2, "com.samsung.musicplus.musicservicecommand.shuffle"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37d

    .line 1307
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->toggleShuffle()V

    goto/16 :goto_4c

    .line 1308
    :cond_37d
    const-string v2, "com.samsung.musicplus.musicservicecommand.repeat"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38a

    .line 1309
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->toggleRepeat()V

    goto/16 :goto_4c

    .line 1310
    :cond_38a
    const-string v2, "volume_up"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a5

    .line 1311
    new-instance v2, Ljava/lang/Thread;

    new-instance v10, Lcom/samsung/musicplus/service/PlayerService$15;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Lcom/samsung/musicplus/service/PlayerService$15;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    invoke-direct {v2, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto/16 :goto_4c

    .line 1317
    :cond_3a5
    const-string v2, "volume_down"

    move-object/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c0

    .line 1318
    new-instance v2, Ljava/lang/Thread;

    new-instance v10, Lcom/samsung/musicplus/service/PlayerService$16;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Lcom/samsung/musicplus/service/PlayerService$16;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    invoke-direct {v2, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto/16 :goto_4c

    .line 1324
    :cond_3c0
    const-string v2, "com.samsung.musicplus.action.TOGGLE_FAVORITE"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3fe

    .line 1325
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v11

    .line 1326
    .local v11, "id":J
    const-wide/16 v13, 0x0

    cmp-long v2, v11, v13

    if-gez v2, :cond_3ec

    .line 1327
    const-string v2, "MusicService"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "handleCommandIntent : Toggle favourite song failed! - id : "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4c

    .line 1330
    :cond_3ec
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    .line 1331
    .local v9, "context":Landroid/content/Context;
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/musicplus/service/PlayerService;->getCurrentPath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v11, v12}, Lcom/samsung/musicplus/util/UiUtils;->isFavorite(Landroid/content/Context;J)Z

    move-result v13

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lcom/samsung/musicplus/util/FileOperationTask;->toggleFavorites(Landroid/content/Context;Ljava/lang/String;JZZ)Z

    goto/16 :goto_4c

    .line 1333
    .end local v9    # "context":Landroid/content/Context;
    .end local v11    # "id":J
    :cond_3fe
    const-string v2, "com.sec.android.app.music.musicservicecommand.checkplaystatus"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40e

    .line 1334
    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/samsung/musicplus/service/PlayerService;->notifyMusicInfo(Z)V

    goto/16 :goto_4c

    .line 1335
    :cond_40e
    const-string v2, "com.sec.android.app.music.intent.action.WRITE_LOG"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 1337
    const-string v2, "AgingTest"

    const-string v10, "Disabled AGING_LOG_WRITER feature"

    invoke-static {v2, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4c
.end method

.method private handleMetaEdited()V
    .registers 3

    .prologue
    .line 696
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->updateMediaInfo()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 697
    const-string v1, "com.samsung.musicplus.action.META_EDITED"

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 698
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->parsingAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 699
    .local v0, "bm":Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    if-eqz v1, :cond_1b

    .line 700
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->updateNotificationTitle()V

    .line 701
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->updateNotificationAlbumArt(Landroid/graphics/Bitmap;)V

    .line 703
    :cond_1b
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz v1, :cond_22

    .line 704
    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->updateRemoteClient(Landroid/graphics/Bitmap;)V

    .line 707
    .end local v0    # "bm":Landroid/graphics/Bitmap;
    :cond_22
    return-void
.end method

.method private hideNotification()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 2889
    const-string v0, "MusicService"

    const-string v1, "hideNotification()"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2890
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    if-eqz v0, :cond_16

    .line 2891
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.android.app.music.intent.action.HIDE_CONTEXTUAL_WIDGET"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    .line 2896
    :cond_16
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz v0, :cond_1f

    .line 2897
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    invoke-static {v0, v2}, Lcom/sori/shim/S;->RemoteControlClient_setPlaybackState(Landroid/media/RemoteControlClient;I)V

    .line 2903
    :cond_1f
    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/service/PlayerService;->stopForeground(Z)V

    .line 2904
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    .line 2905
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_37

    .line 2906
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 2907
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    const v1, 0x7010002

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 2910
    :cond_37
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->cancelServiceTimeOut()V

    .line 2911
    return-void
.end method

.method private isEnableToPlaying()Z
    .registers 4

    .prologue
    .line 1905
    sget-boolean v1, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PLAYING_MUSIC_DURING_CALL:Z

    if-nez v1, :cond_26

    .line 1906
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/library/music/hardware/CallStateChecker;->isCallIdle(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 1907
    const-string v1, "MusicService"

    const-string v2, "startPlay Can\'t play during call"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1908
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mToastHandler:Lcom/samsung/musicplus/service/PlayerService$ToastHandler;

    const v2, 0x7f0e00cf

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/service/PlayerService$ToastHandler;->showToast(I)V

    .line 1910
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    .line 1911
    .local v0, "focus":Z
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    .line 1912
    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    .line 1913
    const/4 v1, 0x0

    .line 1917
    .end local v0    # "focus":Z
    :goto_25
    return v1

    :cond_26
    const/4 v1, 0x1

    goto :goto_25
.end method

.method private isMidi()Z
    .registers 6

    .prologue
    .line 2445
    const/4 v1, 0x0

    .line 2446
    .local v1, "isMidi":Z
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getMime()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/library/music/audio/MediaFileCompat;->getFileType(Ljava/lang/String;)I

    move-result v0

    .line 2447
    .local v0, "fileType":I
    const/16 v2, 0xc

    if-eq v0, v2, :cond_17

    const/16 v2, 0xd

    if-eq v0, v2, :cond_17

    const/16 v2, 0xe

    if-ne v0, v2, :cond_18

    .line 2450
    :cond_17
    const/4 v1, 0x1

    .line 2452
    :cond_18
    const-string v2, "MusicService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isMidi() "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " fileType : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2453
    return v1
.end method

.method private isOtherContnetsList()Z
    .registers 2

    .prologue
    .line 1451
    const/4 v0, 0x0

    return v0
.end method

.method private isSupportForward()Z
    .registers 2

    .prologue
    .line 2047
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isLocalMediaTrack()Z

    move-result v0

    if-nez v0, :cond_e

    .line 2052
    const v0, 0x7f0e00d1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->showToast(I)V

    .line 2053
    const/4 v0, 0x0

    .line 2055
    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x1

    goto :goto_d
.end method

.method private isSupportRewind()Z
    .registers 2

    .prologue
    .line 2059
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isLocalMediaTrack()Z

    move-result v0

    if-nez v0, :cond_e

    .line 2064
    const v0, 0x7f0e00d2

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->showToast(I)V

    .line 2065
    const/4 v0, 0x0

    .line 2067
    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x1

    goto :goto_d
.end method

.method private loadSavedValues()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 1015
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    const-string v1, "shuffle"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->setShuffle(I)V

    .line 1016
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    const-string v1, "repeat"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->setRepeat(I)V

    .line 1020
    return-void
.end method

.method private nextInternal(Z)V
    .registers 6
    .param p1, "ignoreRepeatOne"    # Z

    .prologue
    .line 2110
    monitor-enter p0

    .line 2111
    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->moveToNext(Z)Z

    .line 2112
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/samsung/musicplus/service/PlayerService;->openCurrent(ZJZ)V

    .line 2113
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyReopenSessionForSoundAlive()V

    .line 2114
    monitor-exit p0

    .line 2115
    return-void

    .line 2114
    :catchall_17
    move-exception v0

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_17

    throw v0
.end method

.method private notifyChange(Ljava/lang/String;)V
    .registers 6
    .param p1, "what"    # Ljava/lang/String;

    .prologue
    .line 2470
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyChange() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2471
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2472
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "base_uri"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getCurrentBaseUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2473
    const-string v1, "id"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 2475
    const-string v1, "com.android.music.metachanged"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 2476
    const-string v1, "artist"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2477
    const-string v1, "album"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getAlbum()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2478
    const-string v1, "track"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2479
    const-string v1, "playing"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2480
    const-string v1, "mediaCount"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getListItemCount()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2483
    const-string v1, "listPosition"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getListPosition()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2486
    :cond_6f
    const-string v1, "com.android.music.playstatechanged"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9b

    .line 2487
    const-string v1, "playing"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2488
    const-string v1, "trackLength"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->duration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 2489
    const-string v1, "position"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 2490
    const-string v1, "artist"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2493
    :cond_9b
    const-string v1, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b0

    .line 2497
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->sendStickyBroadcast(Landroid/content/Intent;)V

    .line 2498
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->saveQueue(Z)V

    .line 2504
    :goto_aa
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceAppWidggetManger:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    invoke-virtual {v1, p1}, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;->performUpdate(Ljava/lang/String;)V

    .line 2505
    return-void

    .line 2500
    :cond_b0
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->sendStickyBroadcast(Landroid/content/Intent;)V

    goto :goto_aa
.end method

.method private notifyMusicInfo(Z)V
    .registers 7
    .param p1, "isStopped"    # Z

    .prologue
    .line 2509
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.android.music.musicservicecommnad.mediainfo"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2511
    .local v1, "i":Landroid/content/Intent;
    const-string v2, "uri"

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2512
    const-string v3, "isPlaying"

    if-eqz p1, :cond_3d

    const/4 v2, 0x0

    :goto_17
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2513
    const-string v2, "isStopped"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2514
    const-string v2, "artist"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getArtist()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2516
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v3

    invoke-static {v2, v3, v4}, Lcom/samsung/musicplus/util/UiUtils;->isFavorite(Landroid/content/Context;J)Z

    move-result v0

    .line 2517
    .local v0, "favorite":Z
    const-string v2, "isfavorite"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2518
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->sendStickyBroadcast(Landroid/content/Intent;)V

    .line 2519
    return-void

    .line 2512
    .end local v0    # "favorite":Z
    :cond_3d
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    goto :goto_17
.end method

.method private notifyNotification()V
    .registers 5

    .prologue
    .line 2870
    :try_start_0
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    const v2, 0x7010002

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    invoke-virtual {v1, v2, v3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_a
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_a} :catch_b

    .line 2875
    :goto_a
    return-void

    .line 2871
    :catch_b
    move-exception v0

    .line 2873
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "updateNotificationAlbumArt : IllegalStateException occurred"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a
.end method

.method private notifySettingChange()V
    .registers 4

    .prologue
    .line 2670
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.music.settingchanged"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2671
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "from"

    const-string v2, "MusicPlayer"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2672
    const-string v1, "repeat"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getRepeat()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2673
    const-string v1, "shuffle"

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2674
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    .line 2675
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceAppWidggetManger:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    const-string v2, "com.android.music.settingchanged"

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;->performUpdate(Ljava/lang/String;)V

    .line 2677
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->notifySettingToRemoteClient()V

    .line 2678
    return-void
.end method

.method private notifySettingToRemoteClient()V
    .registers 4

    .prologue
    .line 2681
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz v0, :cond_18

    .line 2682
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getRepeat()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/audio/RemoteControlClientCompat;->setCommandToDisplay(Landroid/media/RemoteControlClient;II)V

    .line 2684
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/samsung/library/music/audio/RemoteControlClientCompat;->setCommandToDisplay(Landroid/media/RemoteControlClient;II)V

    .line 2687
    :cond_18
    return-void
.end method

.method private open(Z)V
    .registers 5
    .param p1, "play"    # Z

    .prologue
    .line 1576
    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->openCurrent(ZJZ)V

    .line 1577
    return-void
.end method

.method private open([JIZ)V
    .registers 7
    .param p1, "list"    # [J
    .param p2, "position"    # I
    .param p3, "play"    # Z

    .prologue
    .line 1559
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open position : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " play : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1560
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->resetListPreset()V

    .line 1561
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/service/PlayerListManager;->setList([JI)V

    .line 1562
    invoke-direct {p0, p3}, Lcom/samsung/musicplus/service/PlayerService;->open(Z)V

    .line 1563
    return-void
.end method

.method private openCurrent(ZJZ)V
    .registers 15
    .param p1, "play"    # Z
    .param p2, "position"    # J
    .param p4, "byUser"    # Z

    .prologue
    .line 1753
    monitor-enter p0

    .line 1755
    :try_start_1
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "openCurrent() set byUser as true by force, because I have doubt byUser parameter the real value is  : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1758
    const/4 p4, 0x1

    .line 1760
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "open play : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1766
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->updateMediaInfo()Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 1767
    const-string v0, "MusicService"

    const-string v1, "Current media info is normal, so try to setDataSource"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1768
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mOpenUriFailed:I

    .line 1770
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v9

    .line 1771
    .local v9, "wasPlaying":Z
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getFilePath()Ljava/lang/String;

    move-result-object v2

    .line 1772
    .local v2, "path":Ljava/lang/String;
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "open path : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1774
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentUri()Landroid/net/Uri;

    move-result-object v1

    move v3, p1

    move-wide v4, p2

    move v6, p4

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/musicplus/service/MultiPlayer;->setDataSource(Landroid/net/Uri;Ljava/lang/String;ZJZ)Z

    move-result v0

    if-eqz v0, :cond_b0

    .line 1777
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->getMaxVolumeRatio()F

    move-result v0

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F

    .line 1778
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    iget v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mMaxVolume:F

    invoke-virtual {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->setVolume(F)V

    .line 1782
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyMetaChanged()V

    .line 1783
    if-eq v9, p1, :cond_9a

    .line 1784
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyPlayStatusChanged()V

    .line 1786
    :cond_9a
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getCurrentUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->registerCurrentSongObserver(Landroid/net/Uri;)V

    .line 1794
    :goto_a5
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mFirstLoader:Z

    if-nez v0, :cond_ae

    .line 1796
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->updateNotificationAllInfo()V

    .line 1822
    .end local v2    # "path":Ljava/lang/String;
    .end local v9    # "wasPlaying":Z
    :cond_ae
    :goto_ae
    monitor-exit p0

    .line 1823
    :goto_af
    return-void

    .line 1790
    .restart local v2    # "path":Ljava/lang/String;
    .restart local v9    # "wasPlaying":Z
    :cond_b0
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyMetaChanged()V

    .line 1791
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyPlayStatusChanged()V

    .line 1792
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyPrepareCompleted()V

    goto :goto_a5

    .line 1822
    .end local v2    # "path":Ljava/lang/String;
    .end local v9    # "wasPlaying":Z
    :catchall_c0
    move-exception v0

    monitor-exit p0
    :try_end_c2
    .catchall {:try_start_1 .. :try_end_c2} :catchall_c0

    throw v0

    .line 1800
    :cond_c3
    :try_start_c3
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Current media info is abnormal, it looks current uri is wrong "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1801
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getListItemCount()I

    move-result v0

    if-nez v0, :cond_f4

    .line 1802
    const-string v0, "MusicService"

    const-string v1, ", but list item count is 0 ! Do stop remove loof!"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1803
    const-string v0, "com.android.music.metachanged"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1804
    const-string v0, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1805
    monitor-exit p0

    goto :goto_af

    .line 1808
    :cond_f4
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mOpenUriFailed:I

    const/16 v1, 0x14

    if-le v0, v1, :cond_fc

    .line 1811
    monitor-exit p0

    goto :goto_af

    .line 1813
    :cond_fc
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v7

    .line 1814
    .local v7, "id":J
    iget v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mOpenUriFailed:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mOpenUriFailed:I

    .line 1815
    if-eqz p4, :cond_110

    .line 1816
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->next(Z)V

    .line 1820
    :goto_10c
    invoke-virtual {p0, v7, v8}, Lcom/samsung/musicplus/service/PlayerService;->removeTrack(J)I

    goto :goto_ae

    .line 1818
    :cond_110
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->nextInternal(Z)V
    :try_end_114
    .catchall {:try_start_c3 .. :try_end_114} :catchall_c0

    goto :goto_10c
.end method

.method private openInternal(Z)V
    .registers 5
    .param p1, "play"    # Z

    .prologue
    .line 1572
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->openCurrent(ZJZ)V

    .line 1573
    return-void
.end method

.method private parsingAlbumArt()Landroid/graphics/Bitmap;
    .registers 10

    .prologue
    const/4 v8, 0x0

    .line 2763
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAlbumArtHandler:Landroid/os/Handler;

    invoke-virtual {v0, v8}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 2765
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getListType()I

    move-result v2

    .line 2766
    .local v2, "listType":I
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getAlbumId()J

    move-result-wide v6

    .line 2775
    .local v6, "id":J
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0c01c7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    .line 2777
    .local v4, "size":I
    invoke-static {v2}, Lcom/samsung/musicplus/util/ListUtils;->isDefaultMusicContent(I)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 2778
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v6, v7, v4, v4}, Lcom/samsung/musicplus/util/AlbumArtUtils;->getArtworkQuick(Landroid/content/Context;JII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2783
    :goto_2b
    return-object v0

    .line 2781
    :cond_2c
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v5, p0, Lcom/samsung/musicplus/service/PlayerService;->mAlbumArtHandler:Landroid/os/Handler;

    invoke-interface/range {v0 .. v5}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->loadArtwork(Landroid/content/Context;ILjava/lang/Object;ILandroid/os/Handler;)V

    move-object v0, v8

    .line 2783
    goto :goto_2b
.end method

.method private prev(J)V
    .registers 5
    .param p1, "position"    # J

    .prologue
    .line 2137
    monitor-enter p0

    .line 2138
    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->moveToPrev()V

    .line 2139
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/samsung/musicplus/service/PlayerService;->openCurrent(ZJZ)V

    .line 2140
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyReopenSessionForSoundAlive()V

    .line 2141
    monitor-exit p0

    .line 2142
    return-void

    .line 2141
    :catchall_15
    move-exception v0

    monitor-exit p0
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_15

    throw v0
.end method

.method private registerCommandReceiver()V
    .registers 3

    .prologue
    .line 1149
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1150
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.musicplus.musicservicecommand.togglepause"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1151
    const-string v1, "com.samsung.musicplus.musicservicecommand.pause"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1152
    const-string v1, "com.samsung.musicplus.musicservicecommand.next"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1153
    const-string v1, "com.samsung.musicplus.musicservicecommand.previous"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1154
    const-string v1, "com.samsung.musicplus.musicservicecommand.ff.down"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1155
    const-string v1, "com.samsung.musicplus.musicservicecommand.ff.up"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1156
    const-string v1, "com.android.music.musicservicecommand"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1157
    const-string v1, "com.samsung.musicplus.musicservicecommand.rew.down"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1158
    const-string v1, "com.samsung.musicplus.musicservicecommand.rew.up"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1159
    const-string v1, "com.samsung.musicplus.action.PLAYBACK_FORWARD"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1160
    const-string v1, "com.samsung.musicplus.action.PLAYBACK_REWIND"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1161
    const-string v1, "com.samsung.musicplus.musicservicecommand.ACTION_MUSIC_CLOSE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1162
    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1163
    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1164
    const-string v1, "com.samsung.musicplus.intent.action.MUSIC_AUTO_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1165
    const-string v1, "com.samsung.musicplus.action.TOGGLE_FAVORITE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1166
    const-string v1, "com.sec.android.app.music.musicservicecommand.checkplaystatus"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1167
    const-string v1, "com.sec.android.app.music.intent.action.WRITE_LOG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1168
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mCommandReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/samsung/musicplus/service/PlayerService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1169
    return-void
.end method

.method private registerCurrentSongObserver(Landroid/net/Uri;)V
    .registers 5
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 2977
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterCurrentSongObserver()V

    .line 2978
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mCurrentSongObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 2979
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsRegistered:Z

    .line 2980
    return-void
.end method

.method private registerHeadsetStateReceiver()V
    .registers 3

    .prologue
    .line 1136
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1137
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1138
    const-string v1, "android.bluetooth.a2dp.profile.action.PLAYING_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1139
    const-string v1, "com.sec.android.intent.action.INTERNAL_SPEAKER"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1140
    const-string v1, "android.intent.action.HDMI_AUDIO_PLUG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1144
    const-string v1, "android.intent.action.HEADSET_PLUG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1145
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mHeadsetReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/samsung/musicplus/service/PlayerService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1146
    return-void
.end method

.method private registerSettingReceiver()V
    .registers 3

    .prologue
    .line 1172
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1173
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "com.android.music.settingchanged"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1174
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mSettingReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/samsung/musicplus/service/PlayerService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1175
    return-void
.end method

.method private registerSystemReceiver()V
    .registers 3

    .prologue
    .line 1121
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1122
    .local v0, "f":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1123
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1124
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1125
    const-string v1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1126
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1129
    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1130
    const-string v1, "android.intent.action.PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1131
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1132
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mSystemReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/samsung/musicplus/service/PlayerService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1133
    return-void
.end method

.method private registerUltraPowerSaveObserver()V
    .registers 5

    .prologue
    .line 3008
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterCurrentSongObserver()V

    .line 3009
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "ultra_powersaving_mode"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mObserverForUpsmChange:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 3010
    return-void
.end method

.method private reloadQueue()V
    .registers 12

    .prologue
    const-wide/16 v6, 0x0

    .line 1486
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    const-string v9, "queue"

    const-string v10, ""

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1487
    .local v2, "q":Ljava/lang/String;
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    const-string v9, "list_type"

    const v10, 0x20001

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 1488
    .local v5, "type":I
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    const-string v9, "query_key"

    const/4 v10, 0x0

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1489
    .local v0, "key":Ljava/lang/String;
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    const-string v9, "list_position"

    const/4 v10, 0x0

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1491
    .local v1, "position":I
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v8, v5, v0, v2, v1}, Lcom/samsung/musicplus/service/PlayerListManager;->reloadList(ILjava/lang/String;Ljava/lang/String;I)V

    .line 1493
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    const-string v9, "seekpos"

    invoke-interface {v8, v9, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 1494
    .local v3, "seekpos":J
    cmp-long v8, v3, v6

    if-ltz v8, :cond_43

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->duration()J

    move-result-wide v8

    cmp-long v8, v3, v8

    if-gez v8, :cond_43

    move-wide v6, v3

    :cond_43
    invoke-virtual {p0, v6, v7}, Lcom/samsung/musicplus/service/PlayerService;->seek(J)J

    .line 1495
    const-string v6, "MusicService"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "restored queue, currently at seek position "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->duration()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " (requested "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1497
    return-void
.end method

.method private reloadQueueIfNoList()V
    .registers 2

    .prologue
    .line 1347
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getListItemCount()I

    move-result v0

    if-nez v0, :cond_c

    .line 1348
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->resetListPreset()V

    .line 1349
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->reloadQueue()V

    .line 1351
    :cond_c
    return-void
.end method

.method private resetListPreset()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 1566
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListLoader:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1567
    iput v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mOpenUriFailed:I

    .line 1568
    iput v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mErrorCount:I

    .line 1569
    return-void
.end method

.method private rewind()V
    .registers 14

    .prologue
    const/4 v12, 0x2

    const-wide/16 v6, 0x0

    .line 2072
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->isSupportRewind()Z

    move-result v8

    if-nez v8, :cond_a

    .line 2099
    :goto_9
    return-void

    .line 2076
    :cond_a
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v8}, Lcom/samsung/musicplus/service/MultiPlayer;->position()J

    move-result-wide v8

    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->getSkippingTime()I

    move-result v10

    int-to-long v10, v10

    sub-long v3, v8, v10

    .line 2077
    .local v3, "time":J
    cmp-long v8, v3, v6

    if-gtz v8, :cond_4b

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v8

    if-eqz v8, :cond_4b

    .line 2079
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v8}, Lcom/samsung/musicplus/service/PlayerListManager;->getPrevMediaUri()Landroid/net/Uri;

    move-result-object v5

    .line 2080
    .local v5, "uri":Landroid/net/Uri;
    if-eqz v5, :cond_4b

    .line 2081
    iget-object v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v8, v5}, Lcom/samsung/musicplus/service/PlayerListManager;->getMediaInfo(Landroid/net/Uri;)Lcom/samsung/musicplus/util/ListUtils$MediaInfo;

    move-result-object v2

    .line 2082
    .local v2, "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    if-eqz v2, :cond_47

    iget-wide v0, v2, Lcom/samsung/musicplus/util/ListUtils$MediaInfo;->duration:J

    .line 2083
    .local v0, "duration":J
    :goto_33
    sget-object v8, Lcom/samsung/musicplus/service/PlayerService;->TIME_SKIP_VALUE:[I

    aget v8, v8, v12

    int-to-long v8, v8

    cmp-long v8, v0, v8

    if-lez v8, :cond_49

    sget-object v6, Lcom/samsung/musicplus/service/PlayerService;->TIME_SKIP_VALUE:[I

    aget v6, v6, v12

    int-to-long v6, v6

    sub-long v3, v0, v6

    .line 2085
    :goto_43
    invoke-direct {p0, v3, v4}, Lcom/samsung/musicplus/service/PlayerService;->prev(J)V

    goto :goto_9

    .end local v0    # "duration":J
    :cond_47
    move-wide v0, v6

    .line 2082
    goto :goto_33

    .restart local v0    # "duration":J
    :cond_49
    move-wide v3, v6

    .line 2083
    goto :goto_43

    .line 2098
    .end local v0    # "duration":J
    .end local v2    # "info":Lcom/samsung/musicplus/util/ListUtils$MediaInfo;
    .end local v5    # "uri":Landroid/net/Uri;
    :cond_4b
    invoke-virtual {p0, v3, v4}, Lcom/samsung/musicplus/service/PlayerService;->seek(J)J

    goto :goto_9
.end method

.method private savePlayPosition()V
    .registers 4

    .prologue
    .line 1472
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->isOtherContnetsList()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1475
    const-string v1, "MusicService"

    const-string v2, "this is not local list, so do not save playing position."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    :goto_d
    return-void

    .line 1478
    :cond_e
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1479
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "list_position"

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getListPosition()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1480
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_d
.end method

.method private savePreferences(Ljava/lang/String;F)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # F

    .prologue
    .line 2292
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreferences key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2293
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2294
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 2295
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2296
    return-void
.end method

.method private savePreferences(Ljava/lang/String;I)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # I

    .prologue
    .line 2285
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreferences key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2286
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2287
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 2288
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2289
    return-void
.end method

.method private savePreferences(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 2306
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreferences key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2307
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2308
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2309
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2310
    return-void
.end method

.method private savePreferences(Ljava/lang/String;Z)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .prologue
    .line 2299
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savePreferences key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2300
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2301
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 2302
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2303
    return-void
.end method

.method private saveQueue(Z)V
    .registers 7
    .param p1, "force"    # Z

    .prologue
    const/16 v4, 0xf

    .line 1419
    const-string v1, "MusicService"

    const-string v2, "saveQueue"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1420
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->isOtherContnetsList()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1423
    const-string v1, "MusicService"

    const-string v2, "this is not local list, so do not save queue."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1443
    :goto_16
    return-void

    .line 1427
    :cond_17
    if-eqz p1, :cond_6d

    .line 1428
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getOrganizedQueue()[J

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/musicplus/service/NowPlayingDbUpdater;->saveNowPlayingQueue(Landroid/content/Context;[J)V

    .line 1434
    :goto_24
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1435
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "queue"

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getQueueToSave()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1436
    const-string v1, "list_position"

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getListPosition()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1437
    const-string v1, "list_type"

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getListType()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1438
    const-string v1, "query_key"

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getKeyWord()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1439
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/MultiPlayer;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_69

    .line 1440
    const-string v1, "seekpos"

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/MultiPlayer;->position()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 1442
    :cond_69
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_16

    .line 1430
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_6d
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1431
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_24
.end method

.method private sendPlayerBuffering(Z)V
    .registers 4
    .param p1, "isBuffring"    # Z

    .prologue
    .line 2969
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.musicplus.action.PLAYER_BUFFERING"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2970
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "is_buffering"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2971
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    .line 2972
    return-void
.end method

.method private setAgingTimeOut()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    .line 2957
    const v0, 0x493e0

    .line 2958
    .local v0, "PAUSE_TIMEOUT":I
    const-string v2, "alarm"

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/service/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    .line 2959
    .local v1, "am":Landroid/app/AlarmManager;
    const/4 v2, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/32 v5, 0x493e0

    add-long/2addr v3, v5

    new-instance v5, Landroid/content/Intent;

    const-string v6, "com.sec.android.app.music.intent.action.WRITE_LOG"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v7, v5, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    .line 2961
    return-void
.end method

.method private setAgingTimer()V
    .registers 1

    .prologue
    .line 2954
    return-void
.end method

.method private setPlaybackState(ZZJF)V
    .registers 9
    .param p1, "isPreparing"    # Z
    .param p2, "isPlaying"    # Z
    .param p3, "position"    # J
    .param p5, "speed"    # F

    .prologue
    .line 1882
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPlaybackState isPreparing ? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " isPlaying ? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " position : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " speed : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1884
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz v0, :cond_43

    .line 1887
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz p1, :cond_44

    const/16 v0, 0x8

    :goto_40
    invoke-static {v1, v0, p3, p4, p5}, Lcom/sori/shim/S;->RemoteControlClient_setPlaybackState(Landroid/media/RemoteControlClient;IJF)V

    .line 1892
    :cond_43
    return-void

    .line 1887
    :cond_44
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->isStop()Z

    move-result v0

    if-eqz v0, :cond_4e

    const/4 v0, 0x1

    goto :goto_40

    :cond_4e
    if-eqz p2, :cond_52

    const/4 v0, 0x3

    goto :goto_40

    :cond_52
    const/4 v0, 0x2

    goto :goto_40
.end method

.method private setServiceTimeout()V
    .registers 9

    .prologue
    .line 2920
    const-string v3, "MusicService"

    const-string v4, "setServiceTimeout() notification will hide after 120000 milli sec"

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2923
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.samsung.musicplus.musicservicecommand.ACTION_MUSIC_CLOSE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2926
    .local v2, "i":Landroid/content/Intent;
    const-string v3, "from"

    const-string v4, "time_out"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2929
    const/4 v3, 0x0

    const/high16 v4, 0x8000000

    invoke-static {p0, v3, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 2931
    .local v1, "close":Landroid/app/PendingIntent;
    const-string v3, "alarm"

    invoke-virtual {p0, v3}, Lcom/samsung/musicplus/service/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 2932
    .local v0, "am":Landroid/app/AlarmManager;
    const/4 v3, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/32 v6, 0x1d4c0

    add-long/2addr v4, v6

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    .line 2934
    return-void
.end method

.method private showToast(I)V
    .registers 4
    .param p1, "stringId"    # I

    .prologue
    .line 1371
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mToast:Landroid/widget/Toast;

    if-nez v0, :cond_15

    .line 1372
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mToast:Landroid/widget/Toast;

    .line 1376
    :goto_f
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1377
    return-void

    .line 1374
    :cond_15
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0, p1}, Landroid/widget/Toast;->setText(I)V

    goto :goto_f
.end method

.method private simpleWarningNoti(I)V
    .registers 6
    .param p1, "strId"    # I

    .prologue
    .line 773
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 774
    .local v0, "builder":Landroid/app/Notification$Builder;
    const v2, 0x108008a

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 776
    const-string v2, "notification"

    invoke-virtual {p0, v2}, Lcom/samsung/musicplus/service/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 779
    .local v1, "nm":Landroid/app/NotificationManager;
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 780
    invoke-virtual {v1, p1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 781
    return-void
.end method

.method private startForeground()V
    .registers 5

    .prologue
    .line 2736
    const v1, 0x7010002

    :try_start_3
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->startForeground(ILandroid/app/Notification;)V
    :try_end_8
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_8} :catch_9

    .line 2741
    :goto_8
    return-void

    .line 2737
    :catch_9
    move-exception v0

    .line 2739
    .local v0, "e":Ljava/lang/IllegalStateException;
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "startForeground : IllegalStateException occurred"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8
.end method

.method private stop()V
    .registers 3

    .prologue
    .line 1357
    const-string v0, "MusicService"

    const-string v1, "stop()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1358
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->pause()V

    .line 1359
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->stop()V

    .line 1361
    const-string v0, "com.android.music.playstatechanged"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1363
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->hideNotification()V

    .line 1364
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->removeMusicInfoMsg()V

    .line 1365
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyMusicInfo(Z)V

    .line 1366
    return-void
.end method

.method private unregisterCurrentSongObserver()V
    .registers 3

    .prologue
    .line 2983
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsRegistered:Z

    if-eqz v0, :cond_10

    .line 2984
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mCurrentSongObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 2985
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsRegistered:Z

    .line 2987
    :cond_10
    return-void
.end method

.method private unregisterUltraPowerSaveObserver()V
    .registers 3

    .prologue
    .line 3013
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mObserverForUpsmChange:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 3014
    return-void
.end method

.method private updateAllViews(ILandroid/graphics/Bitmap;)V
    .registers 6
    .param p1, "listType"    # I
    .param p2, "album"    # Landroid/graphics/Bitmap;

    .prologue
    .line 2744
    if-eqz p2, :cond_6

    .line 2745
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/service/PlayerService;->getResizedBitmapForNotification(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 2747
    :cond_6
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    invoke-virtual {v0, p2}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getTitle()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/widget/RemoteViewBuilder;->setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 2750
    return-void
.end method

.method private updateNotificationAlbumArt(Landroid/graphics/Bitmap;)V
    .registers 5
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    const/4 v2, 0x1

    .line 2817
    if-eqz p1, :cond_7

    .line 2818
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->getResizedBitmapForNotification(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 2820
    :cond_7
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->setAlbumArt(Landroid/graphics/Bitmap;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 2822
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_23

    .line 2823
    const-string v0, "MusicService"

    const-string v1, "updateNotificationAlbumArt notify start "

    invoke-static {v2, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 2824
    iput-boolean v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    .line 2825
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->notifyNotification()V

    .line 2826
    const-string v0, "MusicService"

    const-string v1, "updateNotificationAlbumArt notify end "

    invoke-static {v2, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 2828
    :cond_23
    return-void
.end method

.method private updateNotificationAllInfo()V
    .registers 10

    .prologue
    const/4 v8, 0x1

    .line 2695
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateNotificationAllInfo mNotification "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2697
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    if-nez v0, :cond_39

    .line 2698
    new-instance v7, Landroid/app/Notification$Builder;

    invoke-direct {v7, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 2699
    .local v7, "builder":Landroid/app/Notification$Builder;
    invoke-virtual {v7}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    .line 2700
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    invoke-static {v0}, Lcom/samsung/library/music/view/NotificationCompat;->setMusicTwNotificationId(Landroid/app/Notification;)V

    .line 2703
    .end local v7    # "builder":Landroid/app/Notification$Builder;
    :cond_39
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->createNotificationView()Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    .line 2704
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->build()Landroid/widget/RemoteViews;

    move-result-object v1

    iput-object v1, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 2707
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->parsingAlbumArt()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 2708
    .local v6, "bm":Landroid/graphics/Bitmap;
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getListType()I

    move-result v0

    invoke-direct {p0, v0, v6}, Lcom/samsung/musicplus/service/PlayerService;->updateAllViews(ILandroid/graphics/Bitmap;)V

    .line 2709
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz v0, :cond_71

    .line 2710
    invoke-direct {p0, v6}, Lcom/samsung/musicplus/service/PlayerService;->updateRemoteClient(Landroid/graphics/Bitmap;)V

    .line 2711
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPreparing()Z

    move-result v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getPlaySpeed()F

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/PlayerService;->setPlaybackState(ZZJF)V

    .line 2716
    :cond_71
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_a4

    .line 2717
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    const v1, 0x7f0200b3

    iput v1, v0, Landroid/app/Notification;->icon:I

    .line 2723
    :goto_7e
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_a3

    .line 2724
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    if-nez v0, :cond_90

    .line 2725
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.android.app.music.intent.action.SHOW_CONTEXTUAL_WIDGET"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->sendBroadcast(Landroid/content/Intent;)V

    .line 2727
    :cond_90
    const-string v0, "MusicService"

    const-string v1, "updateNotificationAllInfo notify start "

    invoke-static {v8, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 2728
    iput-boolean v8, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    .line 2729
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->startForeground()V

    .line 2730
    const-string v0, "MusicService"

    const-string v1, "updateNotificationAllInfo notify end "

    invoke-static {v8, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 2732
    :cond_a3
    return-void

    .line 2719
    :cond_a4
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    const v1, 0x7f0200b2

    iput v1, v0, Landroid/app/Notification;->icon:I

    goto :goto_7e
.end method

.method private updateNotificationPlayStatus()V
    .registers 6

    .prologue
    const/4 v4, 0x1

    .line 2843
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    if-nez v2, :cond_6

    .line 2866
    :cond_5
    :goto_5
    return-void

    .line 2847
    :cond_6
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getListType()I

    move-result v1

    .line 2848
    .local v1, "listType":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    .line 2850
    .local v0, "isPlaying":Z
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    invoke-virtual {v2, v1, v0}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->setPlayStatus(IZ)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 2851
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    invoke-virtual {v2, v1}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->setPlayController(I)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 2855
    if-eqz v0, :cond_3b

    .line 2856
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    const v3, 0x7f0200b3

    iput v3, v2, Landroid/app/Notification;->icon:I

    .line 2860
    :goto_23
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    if-eqz v2, :cond_5

    .line 2861
    const-string v2, "MusicService"

    const-string v3, "updateNotificationPlayStatus notify start "

    invoke-static {v4, v2, v3}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 2862
    iput-boolean v4, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    .line 2863
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->notifyNotification()V

    .line 2864
    const-string v2, "MusicService"

    const-string v3, "updateNotificationPlayStatus notify end "

    invoke-static {v4, v2, v3}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 2858
    :cond_3b
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    const v3, 0x7f0200b2

    iput v3, v2, Landroid/app/Notification;->icon:I

    goto :goto_23
.end method

.method private updateNotificationTitle()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 2878
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mRemoteViewBuilder:Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getTitle()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/PlayerListManager;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService$NotificationRemoteViewBuilder;->setTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/musicplus/widget/RemoteViewBuilder;

    .line 2880
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_29

    .line 2881
    const-string v0, "MusicService"

    const-string v1, "updateNotificationTitle notify start "

    invoke-static {v3, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 2882
    iput-boolean v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsShowNotification:Z

    .line 2883
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->notifyNotification()V

    .line 2884
    const-string v0, "MusicService"

    const-string v1, "updateNotificationTitle notify end "

    invoke-static {v3, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 2886
    :cond_29
    return-void
.end method

.method private updateRemoteClient(Landroid/graphics/Bitmap;)V
    .registers 7
    .param p1, "bm"    # Landroid/graphics/Bitmap;

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 2789
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    invoke-static {v1, v3}, Lcom/sori/shim/S;->RemoteControlClient_editMetadata(Landroid/media/RemoteControlClient;Z)Landroid/media/RemoteControlClient$MetadataEditor;

    move-result-object v0

    .line 2790
    .local v0, "ed":Landroid/media/RemoteControlClient$MetadataEditor;
    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sori/shim/S;->MetadataEditor_putString(Landroid/media/RemoteControlClient$MetadataEditor;ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2791
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getAlbum()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/sori/shim/S;->MetadataEditor_putString(Landroid/media/RemoteControlClient$MetadataEditor;ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2792
    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sori/shim/S;->MetadataEditor_putString(Landroid/media/RemoteControlClient$MetadataEditor;ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2793
    const/16 v1, 0xd

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getArtist()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sori/shim/S;->MetadataEditor_putString(Landroid/media/RemoteControlClient$MetadataEditor;ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2794
    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getGenre()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sori/shim/S;->MetadataEditor_putString(Landroid/media/RemoteControlClient$MetadataEditor;ILjava/lang/String;)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2795
    const/16 v1, 0xe

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getListItemCount()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lcom/sori/shim/S;->MetadataEditor_putLong(Landroid/media/RemoteControlClient$MetadataEditor;IJ)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2798
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getListPosition()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    int-to-long v1, v1

    invoke-static {v0, v4, v1, v2}, Lcom/sori/shim/S;->MetadataEditor_putLong(Landroid/media/RemoteControlClient$MetadataEditor;IJ)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2803
    const/16 v1, 0x9

    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->getDurationFromDb()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/sori/shim/S;->MetadataEditor_putLong(Landroid/media/RemoteControlClient$MetadataEditor;IJ)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2805
    if-nez p1, :cond_63

    .line 2806
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020028

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 2812
    :goto_5a
    const/16 v1, 0x64

    invoke-static {v0, v1, p1}, Lcom/sori/shim/S;->MetadataEditor_putBitmap(Landroid/media/RemoteControlClient$MetadataEditor;ILandroid/graphics/Bitmap;)Landroid/media/RemoteControlClient$MetadataEditor;

    .line 2813
    invoke-static {v0}, Lcom/sori/shim/S;->MetadataEditor_apply(Landroid/media/RemoteControlClient$MetadataEditor;)V

    .line 2814
    return-void

    .line 2809
    :cond_63
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    if-nez v1, :cond_70

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    :goto_6f
    goto :goto_5a

    :cond_70
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_6f
.end method


# virtual methods
.method public buffering()I
    .registers 2

    .prologue
    .line 2149
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->getBufferingPercent()I

    move-result v0

    return v0
.end method

.method public changeToDefaultPlayer(Z)V
    .registers 7
    .param p1, "autoPlay"    # Z

    .prologue
    const/4 v4, 0x1

    .line 2357
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    const/16 v3, 0x9

    if-eqz p1, :cond_2c

    const/16 v0, 0x64

    :goto_b
    invoke-virtual {v2, v3, v4, v0}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2359
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->getMode()I

    move-result v0

    if-ne v0, v4, :cond_2b

    .line 2364
    iput-boolean v4, p0, Lcom/samsung/musicplus/service/PlayerService;->mIgnoreNoisy:Z

    .line 2365
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/samsung/musicplus/service/PlayerService$18;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/PlayerService$18;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2373
    :cond_2b
    return-void

    .line 2357
    :cond_2c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method public changeToDmrPlayer(Ljava/lang/String;)V
    .registers 7
    .param p1, "dmrId"    # Ljava/lang/String;

    .prologue
    .line 2350
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    const/16 v2, 0x9

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2352
    return-void
.end method

.method public duration()J
    .registers 5

    .prologue
    .line 2153
    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v2}, Lcom/samsung/musicplus/service/MultiPlayer;->duration()J

    move-result-wide v0

    .line 2154
    .local v0, "duration":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_10

    .line 2158
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->getDurationFromDb()J

    move-result-wide v0

    .line 2160
    :cond_10
    return-wide v0
.end method

.method public enqueue([JI)V
    .registers 4
    .param p1, "list"    # [J
    .param p2, "action"    # I

    .prologue
    .line 1600
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/service/PlayerListManager;->enqueue([JI)V

    .line 1601
    const-string v0, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1602
    return-void
.end method

.method public getAlbum()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2217
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getAlbum()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAlbumArt()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2237
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getAlbumArt()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAlbumId()J
    .registers 3

    .prologue
    .line 2221
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getAlbumId()J

    move-result-wide v0

    return-wide v0
.end method

.method public getArtist()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2213
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getArtist()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAudioId()J
    .registers 3

    .prologue
    .line 2173
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurAudioId()J

    move-result-wide v0

    return-wide v0
.end method

.method public getAudioSessionId()I
    .registers 2

    .prologue
    .line 1870
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->getAudioSessionId()I

    move-result v0

    return v0
.end method

.method public getBitDepth()I
    .registers 2

    .prologue
    .line 2197
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getBitDepth()I

    move-result v0

    return v0
.end method

.method public getCurrentBaseUri()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2327
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentBaseUriString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentPath()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2189
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getFilePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentUri()Ljava/lang/String;
    .registers 3

    .prologue
    .line 2319
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getCurrentUri()Landroid/net/Uri;

    move-result-object v0

    .line 2320
    .local v0, "uri":Landroid/net/Uri;
    if-eqz v0, :cond_d

    .line 2321
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2323
    :goto_c
    return-object v1

    :cond_d
    const/4 v1, 0x0

    goto :goto_c
.end method

.method public getDeviceId()J
    .registers 3

    .prologue
    .line 2229
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getDeviceId()J

    move-result-wide v0

    return-wide v0
.end method

.method public getGenre()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2225
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getGenre()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKeyWord()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2245
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getKeyWord()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getListItemCount()I
    .registers 2

    .prologue
    .line 2253
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getListItemCount()I

    move-result v0

    return v0
.end method

.method public getListPosition()I
    .registers 2

    .prologue
    .line 2257
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getListPosition()I

    move-result v0

    return v0
.end method

.method public getListType()I
    .registers 2

    .prologue
    .line 2241
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getListType()I

    move-result v0

    return v0
.end method

.method public getMediaType()I
    .registers 2

    .prologue
    .line 2193
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getMediaType()I

    move-result v0

    return v0
.end method

.method public getMimeType()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2205
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getMime()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMoodValue()I
    .registers 2

    .prologue
    .line 2277
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getMoodValue()I

    move-result v0

    return v0
.end method

.method public getNextUri()Ljava/lang/String;
    .registers 3

    .prologue
    .line 2331
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getNextMediaUri()Landroid/net/Uri;

    move-result-object v0

    .line 2332
    .local v0, "uri":Landroid/net/Uri;
    if-eqz v0, :cond_d

    .line 2333
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2335
    :goto_c
    return-object v1

    :cond_d
    const/4 v1, 0x0

    goto :goto_c
.end method

.method public getOrganizedQueue()[J
    .registers 2

    .prologue
    .line 1587
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getOrganizedQueue()[J

    move-result-object v0

    return-object v0
.end method

.method public getPersonalMode()I
    .registers 2

    .prologue
    .line 2281
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getPersonalMode()I

    move-result v0

    return v0
.end method

.method public getPlaySpeed()F
    .registers 2

    .prologue
    .line 1895
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->getPlaySpeed()F

    move-result v0

    return v0
.end method

.method public getPreferencesFloat(Ljava/lang/String;F)F
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # F

    .prologue
    .line 2313
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 2314
    .local v0, "realValue":F
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPreferencesFloat key : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " value : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2315
    return v0
.end method

.method public getPrevUri()Ljava/lang/String;
    .registers 3

    .prologue
    .line 2339
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1}, Lcom/samsung/musicplus/service/PlayerListManager;->getPrevMediaUri()Landroid/net/Uri;

    move-result-object v0

    .line 2340
    .local v0, "uri":Landroid/net/Uri;
    if-eqz v0, :cond_d

    .line 2341
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2343
    :goto_c
    return-object v1

    :cond_d
    const/4 v1, 0x0

    goto :goto_c
.end method

.method public getQueue()[J
    .registers 2

    .prologue
    .line 1591
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getQueue()[J

    move-result-object v0

    return-object v0
.end method

.method public getRepeat()I
    .registers 2

    .prologue
    .line 2261
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getRepeatMode()I

    move-result v0

    return v0
.end method

.method public getSamplingRate()I
    .registers 2

    .prologue
    .line 2201
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getSamplingRate()I

    move-result v0

    return v0
.end method

.method public getShuffle()I
    .registers 2

    .prologue
    .line 2249
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getShuffle()I

    move-result v0

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .prologue
    .line 2209
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->getTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isAudioShockWarningEnabled()Z
    .registers 2

    .prologue
    .line 596
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isAudioPathEarjack()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    invoke-virtual {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->isAudioPathBT()Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method public isBtConnected()Z
    .registers 3

    .prologue
    .line 1859
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothA2dp:Landroid/bluetooth/BluetoothA2dp;

    if-eqz v1, :cond_14

    .line 1860
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothA2dp;->getConnectedDevices()Ljava/util/List;

    move-result-object v0

    .line 1861
    .local v0, "deviceList":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    if-eqz v0, :cond_14

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_14

    .line 1862
    const/4 v1, 0x1

    .line 1865
    .end local v0    # "deviceList":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    :goto_13
    return v1

    :cond_14
    const/4 v1, 0x0

    goto :goto_13
.end method

.method public isConnectingWfd()Z
    .registers 2

    .prologue
    .line 2185
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsConnectingWfd:Z

    return v0
.end method

.method public isLocalMediaTrack()Z
    .registers 2

    .prologue
    .line 1468
    const/4 v0, 0x1

    return v0
.end method

.method public isPlaying()Z
    .registers 2

    .prologue
    .line 2177
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->isPlaying()Z

    move-result v0

    return v0
.end method

.method public isPreparing()Z
    .registers 2

    .prologue
    .line 2181
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->isPreparing()Z

    move-result v0

    return v0
.end method

.method public moveQueueItem(II)V
    .registers 4
    .param p1, "from"    # I
    .param p2, "to"    # I

    .prologue
    .line 1595
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/service/PlayerListManager;->moveQueueItem(II)V

    .line 1596
    const-string v0, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1597
    return-void
.end method

.method public next(Z)V
    .registers 6
    .param p1, "ignoreRepeatOne"    # Z

    .prologue
    .line 2102
    monitor-enter p0

    .line 2103
    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->moveToNext(Z)Z

    .line 2104
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/samsung/musicplus/service/PlayerService;->openCurrent(ZJZ)V

    .line 2105
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->notifyReopenSessionForSoundAlive()V

    .line 2106
    monitor-exit p0

    .line 2107
    return-void

    .line 2106
    :catchall_17
    move-exception v0

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_17

    throw v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 1072
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBind "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1074
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mDelayedStopHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1075
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceInUse:Z

    .line 1076
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mBinder:Landroid/os/IBinder;

    return-object v0
.end method

.method public onCreate()V
    .registers 6

    .prologue
    .line 799
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCreate "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 800
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 801
    .local v0, "context":Landroid/content/Context;
    invoke-static {v0}, Lcom/samsung/library/music/audio/SecAudioManager;->getInstance(Landroid/content/Context;)Lcom/samsung/library/music/audio/SecAudioManager;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    .line 802
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    sget-object v2, Lcom/samsung/musicplus/service/PlayerService;->COMPONENT_NAME:Landroid/content/ComponentName;

    invoke-virtual {v1, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->registerMediaButtonEventReceiver(Landroid/content/ComponentName;)V

    .line 803
    new-instance v1, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    .line 804
    new-instance v1, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    invoke-direct {v1, p0}, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceAppWidggetManger:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    .line 806
    sget-boolean v1, Lcom/samsung/musicplus/service/PlayerService;->SUPPORT_CONTROL_CLIENT:Z

    if-eqz v1, :cond_40

    .line 807
    sget-object v1, Lcom/samsung/musicplus/service/PlayerService;->COMPONENT_NAME:Landroid/content/ComponentName;

    invoke-direct {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->createControlClient(Landroid/content/ComponentName;)V

    .line 816
    :cond_40
    new-instance v1, Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-direct {v1, v0}, Lcom/samsung/musicplus/service/MultiPlayer;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    .line 817
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v1, p0}, Lcom/samsung/musicplus/service/MultiPlayer;->setOnPreparedListener(Lcom/samsung/musicplus/service/MultiPlayer$OnPreparedListener;)V

    .line 818
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/service/MultiPlayer;->setHandler(Landroid/os/Handler;)V

    .line 823
    new-instance v1, Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-direct {v1, v0}, Lcom/samsung/musicplus/service/PlayerListManager;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    .line 824
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/service/MultiPlayer;->setListManager(Lcom/samsung/musicplus/service/PlayerListManager;)V

    .line 825
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    new-instance v2, Lcom/samsung/musicplus/service/PlayerService$10;

    invoke-direct {v2, p0}, Lcom/samsung/musicplus/service/PlayerService$10;-><init>(Lcom/samsung/musicplus/service/PlayerService;)V

    invoke-virtual {v1, v2}, Lcom/samsung/musicplus/service/PlayerListManager;->startContentObserving(Lcom/samsung/musicplus/service/PlayerListManager$OnListChangeListener;)V

    .line 867
    const-string v1, "music_service_pref"

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/PlayerService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPreferences:Landroid/content/SharedPreferences;

    .line 871
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->loadSavedValues()V

    .line 884
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mListLoader:Landroid/os/Handler;

    const/4 v2, 0x0

    const-wide/16 v3, 0x12c

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 893
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/PlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotiManager:Landroid/app/NotificationManager;

    .line 899
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->registerCommandReceiver()V

    .line 900
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->registerHeadsetStateReceiver()V

    .line 901
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->registerSystemReceiver()V

    .line 902
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->registerSettingReceiver()V

    .line 903
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->registerUltraPowerSaveObserver()V

    .line 912
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 913
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v1, :cond_b4

    .line 914
    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/4 v3, 0x2

    invoke-virtual {v1, v0, v2, v3}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    move-result v1

    if-nez v1, :cond_b4

    .line 916
    const-string v1, "MusicService"

    const-string v2, "onStart. Getting Headset Proxy failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 923
    :cond_b4
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 927
    const-string v1, "MusicService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCreate end"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 928
    sput-object p0, Lcom/samsung/musicplus/service/PlayerService;->sService:Lcom/samsung/musicplus/service/PlayerService;

    .line 929
    return-void
.end method

.method public onDestroy()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 1024
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDestroy "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1025
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0, v3}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1026
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioPathHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1027
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1029
    sput-object v3, Lcom/samsung/musicplus/service/PlayerService;->sService:Lcom/samsung/musicplus/service/PlayerService;

    .line 1030
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->saveQueue(Z)V

    .line 1032
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->release()V

    .line 1034
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->hideNotification()V

    .line 1036
    const-string v0, "com.android.music.playstatechanged"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1039
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 1040
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz v0, :cond_4d

    .line 1041
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    invoke-virtual {v0, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->unregisterRemoteControlClient(Landroid/media/RemoteControlClient;)V

    .line 1044
    :cond_4d
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mCommandReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1045
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mHeadsetReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1046
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mSystemReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1047
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mSettingReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1048
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterCurrentSongObserver()V

    .line 1049
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->unregisterUltraPowerSaveObserver()V

    .line 1051
    sget-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_SET_BATTERY_ADC:Z

    if-eqz v0, :cond_6f

    .line 1052
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/samsung/library/music/hardware/BatteryState;->setTemperatureCheck(Z)V

    .line 1055
    :cond_6f
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->release()V

    .line 1057
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothA2dp:Landroid/bluetooth/BluetoothA2dp;

    if-eqz v0, :cond_86

    .line 1058
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_84

    .line 1059
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v0, v1, v2}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(ILandroid/bluetooth/BluetoothProfile;)V

    .line 1061
    :cond_84
    iput-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mBluetoothA2dp:Landroid/bluetooth/BluetoothA2dp;

    .line 1063
    :cond_86
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 1064
    return-void
.end method

.method public onPrepared(Z)V
    .registers 5
    .param p1, "needToPlay"    # Z

    .prologue
    .line 1827
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPrepared needToPlay : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1828
    monitor-enter p0

    .line 1829
    if-eqz p1, :cond_1f

    .line 1830
    const/4 v0, 0x0

    :try_start_1c
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->play(Z)V

    .line 1835
    :cond_1f
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->savePlayedInfo()V

    .line 1836
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyPrepareCompleted()V

    .line 1837
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->savePlayPosition()V

    .line 1838
    monitor-exit p0

    .line 1839
    return-void

    .line 1838
    :catchall_2e
    move-exception v0

    monitor-exit p0
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2e

    throw v0
.end method

.method public onRebind(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 1085
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBind "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1087
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mDelayedStopHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1088
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceInUse:Z

    .line 1089
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .prologue
    .line 1110
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onStartCommand intent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " flags "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " startId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    iput p3, p0, Lcom/samsung/musicplus/service/PlayerService;->mServiceStartId:I

    .line 1114
    if-eqz p1, :cond_3d

    .line 1115
    invoke-direct {p0, p1}, Lcom/samsung/musicplus/service/PlayerService;->handleCommandIntent(Landroid/content/Intent;)V

    .line 1117
    :cond_3d
    const/4 v0, 0x1

    return v0
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 1093
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUnbind "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1099
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mDelayedStopHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mDelayedStopHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1100
    const/4 v0, 0x1

    return v0
.end method

.method public open(ILjava/lang/String;[JIJZ)V
    .registers 11
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I
    .param p5, "seekPosition"    # J
    .param p7, "play"    # Z

    .prologue
    .line 1526
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " open listType : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " key : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " position : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " seekPosition "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " play : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1528
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->resetListPreset()V

    .line 1529
    monitor-enter p0

    .line 1530
    :try_start_4e
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/samsung/musicplus/service/PlayerListManager;->setList(ILjava/lang/String;[JI)V

    .line 1531
    const/4 v0, 0x1

    invoke-direct {p0, p7, p5, p6, v0}, Lcom/samsung/musicplus/service/PlayerService;->openCurrent(ZJZ)V

    .line 1532
    const-string v0, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1533
    monitor-exit p0

    .line 1534
    return-void

    .line 1533
    :catchall_5e
    move-exception v0

    monitor-exit p0
    :try_end_60
    .catchall {:try_start_4e .. :try_end_60} :catchall_5e

    throw v0
.end method

.method public open(ILjava/lang/String;[JIZ)V
    .registers 14
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I
    .param p5, "play"    # Z

    .prologue
    .line 1510
    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v7, p5

    invoke-virtual/range {v0 .. v7}, Lcom/samsung/musicplus/service/PlayerService;->open(ILjava/lang/String;[JIJZ)V

    .line 1511
    return-void
.end method

.method public pause()V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 1998
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 2000
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 2001
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->pause()V

    .line 2002
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getPlaySpeed()F

    move-result v5

    move-object v0, p0

    move v2, v1

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/PlayerService;->setPlaybackState(ZZJF)V

    .line 2004
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyPlayStatusChanged()V

    .line 2005
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->updateNotificationPlayStatus()V

    .line 2006
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    if-nez v0, :cond_31

    .line 2007
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->setServiceTimeout()V

    .line 2009
    :cond_31
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->isGateEnable()Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 2010
    const-string v0, "GATE"

    const-string v2, "<GATE-M> PAUSE_MUSIC </GATE-M>"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2017
    :cond_3e
    :goto_3e
    sget-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_SET_BATTERY_ADC:Z

    if-eqz v0, :cond_45

    .line 2018
    invoke-static {v1}, Lcom/samsung/library/music/hardware/BatteryState;->setTemperatureCheck(Z)V

    .line 2020
    :cond_45
    return-void

    .line 2014
    :cond_46
    iput-boolean v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    goto :goto_3e
.end method

.method public play(Z)V
    .registers 10
    .param p1, "byUser"    # Z

    .prologue
    const/4 v4, 0x0

    const/4 v2, 0x1

    .line 1921
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->isEnableToPlaying()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1995
    :cond_8
    :goto_8
    return-void

    .line 1927
    :cond_9
    iput-boolean v4, p0, Lcom/samsung/musicplus/service/PlayerService;->mPausedByTransientLossOfFocus:Z

    .line 1928
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioFocusListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v3, v2}, Lcom/samsung/library/music/audio/SecAudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v6

    .line 1930
    .local v6, "result":I
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "request audio focus result : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1932
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    sget-object v1, Lcom/samsung/musicplus/service/PlayerService;->COMPONENT_NAME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->registerMediaButtonEventReceiver(Landroid/content/ComponentName;)V

    .line 1933
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->cancelServiceTimeOut()V

    .line 1935
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 1936
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v7

    .line 1937
    .local v7, "wasPlaying":Z
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->start()V

    .line 1938
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPreparing()Z

    move-result v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v3

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getPlaySpeed()F

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/PlayerService;->setPlaybackState(ZZJF)V

    .line 1942
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1943
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayerHandler:Landroid/os/Handler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1944
    if-nez v7, :cond_71

    .line 1945
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyPlayStatusChanged()V

    .line 1946
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->updateNotificationPlayStatus()V

    .line 1948
    :cond_71
    sget-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_SET_BATTERY_ADC:Z

    if-eqz v0, :cond_78

    .line 1949
    invoke-static {v2}, Lcom/samsung/library/music/hardware/BatteryState;->setTemperatureCheck(Z)V

    .line 1951
    :cond_78
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->isGateEnable()Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 1952
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->position()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-nez v0, :cond_bb

    .line 1953
    const-string v0, "GATE"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<GATE-M> MUSIC_PLAYING: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getCurrentPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "</GATE-M>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1975
    .end local v7    # "wasPlaying":Z
    :cond_ac
    :goto_ac
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getCurrentPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 1983
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    if-nez v0, :cond_db

    .line 1984
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->updateNotificationAllInfo()V

    goto/16 :goto_8

    .line 1955
    .restart local v7    # "wasPlaying":Z
    :cond_bb
    const-string v0, "GATE"

    const-string v1, "<GATE-M> RESUME_MUSIC </GATE-M>"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ac

    .line 1959
    .end local v7    # "wasPlaying":Z
    :cond_c3
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->resetListPreset()V

    .line 1962
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->reloadQueue()V

    .line 1963
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/PlayerListManager;->reloadAllTrackIfNoListExist()V

    .line 1964
    invoke-direct {p0, v4}, Lcom/samsung/musicplus/service/PlayerService;->saveQueue(Z)V

    .line 1967
    if-eqz p1, :cond_d7

    .line 1968
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/service/PlayerService;->open(Z)V

    goto :goto_ac

    .line 1970
    :cond_d7
    invoke-direct {p0, v2}, Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V

    goto :goto_ac

    .line 1986
    :cond_db
    const-string v0, "MusicService"

    const-string v1, "play startForeground start "

    invoke-static {v2, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    .line 1987
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 1988
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    const v1, 0x7f0200b3

    iput v1, v0, Landroid/app/Notification;->icon:I

    .line 1992
    :goto_ef
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->startForeground()V

    .line 1993
    const-string v0, "MusicService"

    const-string v1, "play startForeground end "

    invoke-static {v2, v0, v1}, Lcom/samsung/library/music/iLog;->d(ZLjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_8

    .line 1990
    :cond_fb
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotification:Landroid/app/Notification;

    const v1, 0x7f0200b2

    iput v1, v0, Landroid/app/Notification;->icon:I

    goto :goto_ef
.end method

.method public position()J
    .registers 3

    .prologue
    .line 2145
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->position()J

    move-result-wide v0

    return-wide v0
.end method

.method public prev(Z)V
    .registers 8
    .param p1, "force"    # Z

    .prologue
    const-wide/16 v4, 0x0

    .line 2125
    if-eqz p1, :cond_8

    .line 2126
    invoke-direct {p0, v4, v5}, Lcom/samsung/musicplus/service/PlayerService;->prev(J)V

    .line 2134
    :goto_7
    return-void

    .line 2128
    :cond_8
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-lez v0, :cond_16

    .line 2129
    invoke-virtual {p0, v4, v5}, Lcom/samsung/musicplus/service/PlayerService;->seek(J)J

    goto :goto_7

    .line 2131
    :cond_16
    invoke-direct {p0, v4, v5}, Lcom/samsung/musicplus/service/PlayerService;->prev(J)V

    goto :goto_7
.end method

.method public removeTrack(J)I
    .registers 8
    .param p1, "id"    # J

    .prologue
    .line 1680
    monitor-enter p0

    .line 1681
    const/4 v0, 0x0

    .line 1683
    .local v0, "gotonext":Z
    :try_start_2
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v3

    cmp-long v3, p1, v3

    if-nez v3, :cond_b

    .line 1684
    const/4 v0, 0x1

    .line 1686
    :cond_b
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v3, p1, p2}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTrack(J)I

    move-result v1

    .line 1687
    .local v1, "numremoved":I
    if-eqz v0, :cond_23

    .line 1688
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v3}, Lcom/samsung/musicplus/service/PlayerListManager;->getListItemCount()I

    move-result v2

    .line 1689
    .local v2, "playListLength":I
    if-nez v2, :cond_2e

    .line 1690
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->stop()V

    .line 1694
    :goto_1e
    const-string v3, "com.android.music.metachanged"

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1696
    .end local v2    # "playListLength":I
    :cond_23
    if-lez v1, :cond_2c

    .line 1697
    iget-object v3, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    const/16 v4, 0x64

    invoke-virtual {v3, v4}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyQueueChange(I)V

    .line 1699
    :cond_2c
    monitor-exit p0

    return v1

    .line 1692
    .restart local v2    # "playListLength":I
    :cond_2e
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V

    goto :goto_1e

    .line 1700
    .end local v1    # "numremoved":I
    .end local v2    # "playListLength":I
    :catchall_36
    move-exception v3

    monitor-exit p0
    :try_end_38
    .catchall {:try_start_2 .. :try_end_38} :catchall_36

    throw v3
.end method

.method public removeTracks(II)I
    .registers 8
    .param p1, "first"    # I
    .param p2, "last"    # I

    .prologue
    .line 1614
    monitor-enter p0

    .line 1615
    :try_start_1
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->getListPosition()I

    move-result v3

    .line 1616
    .local v3, "position":I
    const/4 v0, 0x0

    .line 1617
    .local v0, "gotonext":Z
    if-gt p1, v3, :cond_d

    if-gt v3, p2, :cond_d

    .line 1618
    const/4 v0, 0x1

    .line 1620
    :cond_d
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v4, p1, p2}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTracksInternal(II)I

    move-result v1

    .line 1621
    .local v1, "numremoved":I
    if-eqz v0, :cond_25

    .line 1622
    iget-object v4, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v4}, Lcom/samsung/musicplus/service/PlayerListManager;->getListItemCount()I

    move-result v2

    .line 1623
    .local v2, "playListLength":I
    if-nez v2, :cond_2e

    .line 1624
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->stop()V

    .line 1625
    const-string v4, "com.android.music.metachanged"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1630
    .end local v2    # "playListLength":I
    :cond_25
    :goto_25
    if-lez v1, :cond_2c

    .line 1631
    const-string v4, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1633
    :cond_2c
    monitor-exit p0

    return v1

    .line 1627
    .restart local v2    # "playListLength":I
    :cond_2e
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v4

    invoke-direct {p0, v4}, Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V

    goto :goto_25

    .line 1634
    .end local v0    # "gotonext":Z
    .end local v1    # "numremoved":I
    .end local v2    # "playListLength":I
    .end local v3    # "position":I
    :catchall_36
    move-exception v4

    monitor-exit p0
    :try_end_38
    .catchall {:try_start_1 .. :try_end_38} :catchall_36

    throw v4
.end method

.method public removeTracks([I)I
    .registers 9
    .param p1, "positions"    # [I

    .prologue
    .line 1647
    monitor-enter p0

    .line 1648
    :try_start_1
    iget-object v6, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v6}, Lcom/samsung/musicplus/service/PlayerListManager;->getListPosition()I

    move-result v5

    .line 1649
    .local v5, "position":I
    const/4 v0, 0x0

    .line 1650
    .local v0, "gotonext":Z
    array-length v2, p1

    .line 1651
    .local v2, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    if-ge v1, v2, :cond_14

    .line 1652
    aget v6, p1, v1

    if-ne v6, v5, :cond_11

    .line 1653
    const/4 v0, 0x1

    .line 1651
    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 1656
    :cond_14
    iget-object v6, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v6, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTracksInternal([I)I

    move-result v3

    .line 1657
    .local v3, "numremoved":I
    if-eqz v0, :cond_2c

    .line 1658
    iget-object v6, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v6}, Lcom/samsung/musicplus/service/PlayerListManager;->getListItemCount()I

    move-result v4

    .line 1659
    .local v4, "playListLength":I
    if-nez v4, :cond_35

    .line 1660
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->stop()V

    .line 1661
    const-string v6, "com.android.music.metachanged"

    invoke-direct {p0, v6}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1666
    .end local v4    # "playListLength":I
    :cond_2c
    :goto_2c
    if-lez v3, :cond_33

    .line 1667
    const-string v6, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-direct {p0, v6}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1669
    :cond_33
    monitor-exit p0

    return v3

    .line 1663
    .restart local v4    # "playListLength":I
    :cond_35
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v6

    invoke-direct {p0, v6}, Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V

    goto :goto_2c

    .line 1670
    .end local v0    # "gotonext":Z
    .end local v1    # "i":I
    .end local v2    # "length":I
    .end local v3    # "numremoved":I
    .end local v4    # "playListLength":I
    .end local v5    # "position":I
    :catchall_3d
    move-exception v6

    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_3d

    throw v6
.end method

.method public removeTracks([J)I
    .registers 12
    .param p1, "ids"    # [J

    .prologue
    .line 1710
    monitor-enter p0

    .line 1711
    const/4 v0, 0x0

    .line 1713
    .local v0, "gotonext":Z
    :try_start_2
    array-length v2, p1

    .line 1714
    .local v2, "length":I
    const/4 v5, 0x0

    .line 1715
    .local v5, "numremoved":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getAudioId()J

    move-result-wide v3

    .line 1717
    .local v3, "nowPlayingId":J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    if-ge v1, v2, :cond_1d

    .line 1718
    aget-wide v7, p1, v1

    cmp-long v7, v7, v3

    if-nez v7, :cond_12

    .line 1719
    const/4 v0, 0x1

    .line 1721
    :cond_12
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    aget-wide v8, p1, v1

    invoke-virtual {v7, v8, v9}, Lcom/samsung/musicplus/service/PlayerListManager;->removeTrack(J)I

    move-result v5

    .line 1717
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1724
    :cond_1d
    if-eqz v0, :cond_2f

    .line 1725
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v7}, Lcom/samsung/musicplus/service/PlayerListManager;->getListItemCount()I

    move-result v6

    .line 1726
    .local v6, "playListLength":I
    if-nez v6, :cond_3a

    .line 1727
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->stop()V

    .line 1731
    :goto_2a
    const-string v7, "com.android.music.metachanged"

    invoke-direct {p0, v7}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1733
    .end local v6    # "playListLength":I
    :cond_2f
    if-lez v5, :cond_38

    .line 1734
    iget-object v7, p0, Lcom/samsung/musicplus/service/PlayerService;->mNotifyHandler:Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;

    const/16 v8, 0x64

    invoke-virtual {v7, v8}, Lcom/samsung/musicplus/service/PlayerService$NotifyHandler;->notifyQueueChange(I)V

    .line 1736
    :cond_38
    monitor-exit p0

    return v5

    .line 1729
    .restart local v6    # "playListLength":I
    :cond_3a
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v7

    invoke-direct {p0, v7}, Lcom/samsung/musicplus/service/PlayerService;->openInternal(Z)V

    goto :goto_2a

    .line 1737
    .end local v1    # "i":I
    .end local v2    # "length":I
    .end local v3    # "nowPlayingId":J
    .end local v5    # "numremoved":I
    .end local v6    # "playListLength":I
    :catchall_42
    move-exception v7

    monitor-exit p0
    :try_end_44
    .catchall {:try_start_2 .. :try_end_44} :catchall_42

    throw v7
.end method

.method public reorderQueue(ILjava/lang/String;[JI)V
    .registers 6
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I

    .prologue
    .line 1580
    monitor-enter p0

    .line 1581
    :try_start_1
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/samsung/musicplus/service/PlayerListManager;->setList(ILjava/lang/String;[JI)V

    .line 1582
    const-string v0, "com.samsung.musicplus.action.QUEUE_CHANGED"

    invoke-direct {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->notifyChange(Ljava/lang/String;)V

    .line 1583
    monitor-exit p0

    .line 1584
    return-void

    .line 1583
    :catchall_d
    move-exception v0

    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_d

    throw v0
.end method

.method public seek(J)J
    .registers 9
    .param p1, "pos"    # J

    .prologue
    .line 2164
    iget-boolean v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mIsSeekReady:Z

    if-nez v0, :cond_7

    .line 2166
    const-wide/16 v0, 0x0

    .line 2169
    :goto_6
    return-wide v0

    .line 2168
    :cond_7
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPreparing()Z

    move-result v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getPlaySpeed()F

    move-result v5

    move-object v0, p0

    move-wide v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/PlayerService;->setPlaybackState(ZZJF)V

    .line 2169
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/musicplus/service/MultiPlayer;->seek(J)J

    move-result-wide v0

    goto :goto_6
.end method

.method public setPlaySpeed(F)V
    .registers 8
    .param p1, "speed"    # F

    .prologue
    .line 1874
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPlaySpeed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1875
    const/high16 p1, 0x3f800000    # 1.0f

    .line 1876
    const-string v0, "MusicService"

    const-string v1, " current item did not support play speed so set as 1.0"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1877
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPlayer:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/service/MultiPlayer;->setPlaySpeed(F)V

    .line 1878
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPreparing()Z

    move-result v1

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->isPlaying()Z

    move-result v2

    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->position()J

    move-result-wide v3

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/samsung/musicplus/service/PlayerService;->setPlaybackState(ZZJF)V

    .line 1879
    return-void
.end method

.method public setQueuePosition(IZ)V
    .registers 6
    .param p1, "position"    # I
    .param p2, "play"    # Z

    .prologue
    .line 1543
    const-string v0, "MusicService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " setQueuePosition position : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " play : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1544
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->resetListPreset()V

    .line 1545
    monitor-enter p0

    .line 1546
    :try_start_30
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->movePosition(I)V

    .line 1547
    invoke-direct {p0, p2}, Lcom/samsung/musicplus/service/PlayerService;->open(Z)V

    .line 1548
    monitor-exit p0

    .line 1549
    return-void

    .line 1548
    :catchall_3a
    move-exception v0

    monitor-exit p0
    :try_end_3c
    .catchall {:try_start_30 .. :try_end_3c} :catchall_3a

    throw v0
.end method

.method public setRepeat(I)V
    .registers 3
    .param p1, "repeat"    # I

    .prologue
    .line 2271
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->setRepeatMode(I)V

    .line 2272
    const-string v0, "repeat"

    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/service/PlayerService;->savePreferences(Ljava/lang/String;I)V

    .line 2273
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->notifySettingChange()V

    .line 2274
    return-void
.end method

.method public setShuffle(I)V
    .registers 3
    .param p1, "shuffle"    # I

    .prologue
    .line 2265
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mListManager:Lcom/samsung/musicplus/service/PlayerListManager;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/service/PlayerListManager;->setShuffle(I)V

    .line 2266
    const-string v0, "shuffle"

    invoke-direct {p0, v0, p1}, Lcom/samsung/musicplus/service/PlayerService;->savePreferences(Ljava/lang/String;I)V

    .line 2267
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->notifySettingChange()V

    .line 2268
    return-void
.end method

.method public stopMusicPackage()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 2379
    const-string v0, "MusicService"

    const-string v1, "stopMusicPackage start "

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2380
    invoke-direct {p0, v3}, Lcom/samsung/musicplus/service/PlayerService;->saveQueue(Z)V

    .line 2381
    invoke-direct {p0}, Lcom/samsung/musicplus/service/PlayerService;->stop()V

    .line 2382
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    if-eqz v0, :cond_19

    .line 2383
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mAudioManager:Lcom/samsung/library/music/audio/SecAudioManager;

    iget-object v1, p0, Lcom/samsung/musicplus/service/PlayerService;->mControlClient:Landroid/media/RemoteControlClient;

    invoke-virtual {v0, v1}, Lcom/samsung/library/music/audio/SecAudioManager;->unregisterRemoteControlClient(Landroid/media/RemoteControlClient;)V

    .line 2385
    :cond_19
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->stopSelf()V

    .line 2386
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService;->mPackageStopHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2387
    return-void
.end method

.method public toggleRepeat()V
    .registers 3

    .prologue
    .line 1395
    const/4 v0, 0x0

    .line 1396
    .local v0, "change":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getRepeat()I

    move-result v1

    packed-switch v1, :pswitch_data_12

    .line 1409
    :goto_8
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->setRepeat(I)V

    .line 1410
    return-void

    .line 1398
    :pswitch_c
    const/4 v0, 0x2

    .line 1399
    goto :goto_8

    .line 1401
    :pswitch_e
    const/4 v0, 0x1

    .line 1402
    goto :goto_8

    .line 1404
    :pswitch_10
    const/4 v0, 0x0

    .line 1405
    goto :goto_8

    .line 1396
    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_c
        :pswitch_10
        :pswitch_e
    .end packed-switch
.end method

.method public toggleShuffle()V
    .registers 3

    .prologue
    .line 1380
    const/4 v0, 0x0

    .line 1381
    .local v0, "change":I
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/PlayerService;->getShuffle()I

    move-result v1

    packed-switch v1, :pswitch_data_10

    .line 1391
    :goto_8
    invoke-virtual {p0, v0}, Lcom/samsung/musicplus/service/PlayerService;->setShuffle(I)V

    .line 1392
    return-void

    .line 1383
    :pswitch_c
    const/4 v0, 0x1

    .line 1384
    goto :goto_8

    .line 1386
    :pswitch_e
    const/4 v0, 0x0

    .line 1387
    goto :goto_8

    .line 1381
    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_c
        :pswitch_e
    .end packed-switch
.end method
