.class public Lcom/samsung/library/music/drm/DrmManager;
.super Ljava/lang/Object;
.source "DrmManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/library/music/drm/DrmManager$OptionInfo;,
        Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;,
        Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;,
        Lcom/samsung/library/music/drm/DrmManager$PopupInfo;,
        Lcom/samsung/library/music/drm/DrmManager$PopupString;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DRM2_COUNT:I = 0x1

.field private static final DRM2_DATETIME:I = 0x2

.field private static final DRM2_INTERVAL:I = 0x4

.field private static final DRM2_TIMED_COUNT:I = 0x8

.field private static final DRM2_UNLIMITED:I = 0x0

.field private static final DRM_LICENSE_STATE_COUNT:I = 0x2

.field private static final DRM_LICENSE_STATE_COUNT_FROM:I = 0x6

.field private static final DRM_LICENSE_STATE_COUNT_FROM_UNTIL:I = 0x8

.field private static final DRM_LICENSE_STATE_COUNT_UNTIL:I = 0x7

.field private static final DRM_LICENSE_STATE_EXPIRATION_AFTER_FIRSTUSE:I = 0x9

.field private static final DRM_LICENSE_STATE_FORCE_SYNC:I = 0xa

.field private static final DRM_LICENSE_STATE_FROM:I = 0x3

.field private static final DRM_LICENSE_STATE_FROM_UNTIL:I = 0x5

.field private static final DRM_LICENSE_STATE_NORIGHT:I = 0x0

.field private static final DRM_LICENSE_STATE_UNLIM:I = 0x1

.field private static final DRM_LICENSE_STATE_UNTIL:I = 0x4

.field private static final DRM_OPTION_RINGTONE:Ljava/lang/String; = "bRingtone"

.field private static final DRM_OPTION_SHARE:Ljava/lang/String; = "bSendAs"

.field private static final DRM_PATH:Ljava/lang/String; = "drm_path"

.field private static final DRM_TYPE_OMA:I = 0x1

.field private static final DRM_TYPE_PLAYREADY:I = 0x2

.field private static final DRM_TYPE_UNKNOWN:I = 0x0

.field private static final FLAG_SUPPORT_OMA_FL_ONLY:Z

.field public static final INFO_COUNT:Ljava/lang/String; = "count"

.field public static final INFO_PATH:Ljava/lang/String; = "path"

.field private static final INFO_STATUS:Ljava/lang/String; = "status"

.field public static final INFO_TEXT1:Ljava/lang/String; = "text1"

.field public static final INFO_TEXT2:Ljava/lang/String; = "text2"

.field public static final INFO_TYPE:Ljava/lang/String; = "type"

.field public static final INFO_URL:Ljava/lang/String; = "url"

.field private static final LICENSE_CATEGORY_COLUMN:Ljava/lang/String; = "license_category"

.field private static final LICENSE_ORIGINAL_INTERVAL:Ljava/lang/String; = "license_original_interval"

.field private static final OMA_PLUGIN_MIME:Ljava/lang/String; = "application/vnd.oma.drm.content"

.field private static final OMA_SD:I = 0x3

.field private static final OMA_SSD:I = 0x2

.field private static final OMA_TYPE:Ljava/lang/String; = "type"

.field private static final PR_PLUGIN_MIME:Ljava/lang/String; = "audio/vnd.ms-playready.media.pya"

.field private static final TAG:Ljava/lang/String; = "MusicDrm"

.field private static final TYPE_GET_DRMFILE_INFO:I = 0xe

.field private static final TYPE_GET_OPTION_MENU:I = 0x10

.field private static final UNDEFINED:I = -0x1

.field static final UNLIMITED:Ljava/lang/String; = "unlimited"

.field private static final WARNING_LEVEL:I = 0x2

.field private static sDrmManager:Lcom/samsung/library/music/drm/DrmManager;


# instance fields
.field private mAcquireTry:I

.field private mClient:Landroid/drm/DrmManagerClient;

.field private final mContext:Landroid/content/Context;

.field private final mDrmErrorListener:Landroid/drm/DrmManagerClient$OnErrorListener;

.field private final mDrmEventListener:Landroid/drm/DrmManagerClient$OnEventListener;

.field private mOnPlayReadyListener:Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

.field private mPath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 1009
    invoke-static {}, Lcom/samsung/library/music/drm/DrmManager;->isForwardLockOnly()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/library/music/drm/DrmManager;->FLAG_SUPPORT_OMA_FL_ONLY:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1314
    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mAcquireTry:I

    .line 2116
    new-instance v0, Lcom/samsung/library/music/drm/DrmManager$2;

    invoke-direct {v0, p0}, Lcom/samsung/library/music/drm/DrmManager$2;-><init>(Lcom/samsung/library/music/drm/DrmManager;)V

    iput-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mDrmEventListener:Landroid/drm/DrmManagerClient$OnEventListener;

    .line 2220
    new-instance v0, Lcom/samsung/library/music/drm/DrmManager$3;

    invoke-direct {v0, p0}, Lcom/samsung/library/music/drm/DrmManager$3;-><init>(Lcom/samsung/library/music/drm/DrmManager;)V

    iput-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mDrmErrorListener:Landroid/drm/DrmManagerClient$OnErrorListener;

    .line 260
    iput-object p1, p0, Lcom/samsung/library/music/drm/DrmManager;->mContext:Landroid/content/Context;

    .line 262
    new-instance v0, Landroid/drm/DrmManagerClient;

    invoke-direct {v0, p1}, Landroid/drm/DrmManagerClient;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    .line 264
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mDrmEventListener:Landroid/drm/DrmManagerClient$OnEventListener;

    invoke-virtual {v0, v1}, Landroid/drm/DrmManagerClient;->setOnEventListener(Landroid/drm/DrmManagerClient$OnEventListener;)V

    .line 266
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mDrmErrorListener:Landroid/drm/DrmManagerClient$OnErrorListener;

    invoke-virtual {v0, v1}, Landroid/drm/DrmManagerClient;->setOnErrorListener(Landroid/drm/DrmManagerClient$OnErrorListener;)V

    .line 268
    return-void
.end method

.method static synthetic access$000(Lcom/samsung/library/music/drm/DrmManager;Ljava/lang/String;)I
    .registers 3
    .param p0, "x0"    # Lcom/samsung/library/music/drm/DrmManager;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 103
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->acquireRights(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/samsung/library/music/drm/DrmManager;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/library/music/drm/DrmManager;

    .prologue
    .line 103
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/samsung/library/music/drm/DrmManager;)Landroid/drm/DrmManagerClient;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/library/music/drm/DrmManager;

    .prologue
    .line 103
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    return-object v0
.end method

.method static synthetic access$300(Lcom/samsung/library/music/drm/DrmManager;I)Z
    .registers 3
    .param p0, "x0"    # Lcom/samsung/library/music/drm/DrmManager;
    .param p1, "x1"    # I

    .prologue
    .line 103
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->isValidInternal(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/samsung/library/music/drm/DrmManager;)Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;
    .registers 2
    .param p0, "x0"    # Lcom/samsung/library/music/drm/DrmManager;

    .prologue
    .line 103
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mOnPlayReadyListener:Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

    return-object v0
.end method

.method static synthetic access$500(Lcom/samsung/library/music/drm/DrmManager;)I
    .registers 2
    .param p0, "x0"    # Lcom/samsung/library/music/drm/DrmManager;

    .prologue
    .line 103
    iget v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mAcquireTry:I

    return v0
.end method

.method private acquireRights(Ljava/lang/String;)I
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 1327
    new-instance v0, Landroid/drm/DrmInfoRequest;

    const/4 v1, 0x3

    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getDrmMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/drm/DrmInfoRequest;-><init>(ILjava/lang/String;)V

    .line 1331
    .local v0, "request":Landroid/drm/DrmInfoRequest;
    const-string v1, "drm_path"

    invoke-virtual {v0, v1, p1}, Landroid/drm/DrmInfoRequest;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1333
    iget v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mAcquireTry:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mAcquireTry:I

    .line 1335
    iput-object p1, p0, Lcom/samsung/library/music/drm/DrmManager;->mPath:Ljava/lang/String;

    .line 1337
    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v1, v0}, Landroid/drm/DrmManagerClient;->acquireRights(Landroid/drm/DrmInfoRequest;)I

    move-result v1

    return v1
.end method

.method private getCategory(Landroid/content/ContentValues;)I
    .registers 9
    .param p1, "constraint"    # Landroid/content/ContentValues;

    .prologue
    const/4 v3, -0x1

    .line 1965
    if-nez p1, :cond_c

    .line 1967
    const-string v4, "MusicDrm"

    const-string v5, "getCategory constraint is null "

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v3

    .line 1997
    :goto_b
    return v0

    .line 1973
    :cond_c
    const-string v4, "license_category"

    invoke-virtual {p1, v4}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1975
    .local v2, "license":Ljava/lang/Object;
    if-nez v2, :cond_16

    move v0, v3

    .line 1977
    goto :goto_b

    .line 1981
    :cond_16
    const/4 v0, -0x1

    .line 1985
    .local v0, "category":I
    :try_start_17
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1987
    const-string v4, "MusicDrm"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getCategory: categoryType : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_37
    .catch Ljava/lang/NumberFormatException; {:try_start_17 .. :try_end_37} :catch_38

    goto :goto_b

    .line 1989
    :catch_38
    move-exception v1

    .line 1991
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    move v0, v3

    .line 1993
    goto :goto_b
.end method

.method private getDrmMimeType(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "file"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 2290
    if-nez p1, :cond_4

    .line 2332
    :cond_3
    :goto_3
    return-object v0

    .line 2296
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 2298
    const-string v1, ".dcf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 2300
    const-string v0, "application/vnd.oma.drm.content"

    goto :goto_3

    .line 2302
    :cond_13
    const-string v1, ".pya"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 2304
    const-string v0, "audio/vnd.ms-playready.media.pya"

    goto :goto_3

    .line 2306
    :cond_1e
    const-string v1, ".wmv"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 2308
    const-string v0, "video/x-ms-wmv"

    goto :goto_3

    .line 2310
    :cond_29
    const-string v1, ".wma"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 2312
    const-string v0, "audio/x-ms-wma"

    goto :goto_3

    .line 2314
    :cond_34
    const-string v1, ".pyv"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    .line 2316
    const-string v0, "video/vnd.ms-playready.media.pyv"

    goto :goto_3

    .line 2318
    :cond_3f
    const-string v1, ".avi"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 2320
    const-string v0, "video/mux/AVI"

    goto :goto_3

    .line 2322
    :cond_4a
    const-string v1, ".mkv"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_55

    .line 2324
    const-string v0, "video/mux/MKV"

    goto :goto_3

    .line 2326
    :cond_55
    const-string v1, ".divx"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2328
    const-string v0, "video/mux/DivX"

    goto :goto_3
.end method

.method private getDrmType(Ljava/lang/String;)I
    .registers 4
    .param p1, "file"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 2262
    if-nez p1, :cond_4

    .line 2282
    :cond_3
    :goto_3
    return v0

    .line 2268
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 2270
    const-string v1, ".dcf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 2272
    const/4 v0, 0x1

    goto :goto_3

    .line 2274
    :cond_12
    const-string v1, ".pya"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    const-string v1, ".wmv"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    const-string v1, ".wma"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    const-string v1, ".pyv"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2278
    :cond_32
    const/4 v0, 0x2

    goto :goto_3
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/samsung/library/music/drm/DrmManager;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 124
    sget-object v0, Lcom/samsung/library/music/drm/DrmManager;->sDrmManager:Lcom/samsung/library/music/drm/DrmManager;

    if-nez v0, :cond_b

    .line 126
    new-instance v0, Lcom/samsung/library/music/drm/DrmManager;

    invoke-direct {v0, p0}, Lcom/samsung/library/music/drm/DrmManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/samsung/library/music/drm/DrmManager;->sDrmManager:Lcom/samsung/library/music/drm/DrmManager;

    .line 130
    :cond_b
    sget-object v0, Lcom/samsung/library/music/drm/DrmManager;->sDrmManager:Lcom/samsung/library/music/drm/DrmManager;

    return-object v0
.end method

.method private getInvalidOmaDrmPopup(ILjava/lang/String;Z)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .registers 14
    .param p1, "status"    # I
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "fromList"    # Z

    .prologue
    const/16 v9, 0xe

    const/4 v8, 0x3

    const/4 v7, 0x2

    .line 1037
    new-instance v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    invoke-direct {v3}, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;-><init>()V

    .line 1039
    .local v3, "popup":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    new-instance v4, Landroid/drm/DrmInfoRequest;

    const-string v6, "application/vnd.oma.drm.content"

    invoke-direct {v4, v9, v6}, Landroid/drm/DrmInfoRequest;-><init>(ILjava/lang/String;)V

    .line 1041
    .local v4, "request":Landroid/drm/DrmInfoRequest;
    const-string v6, "drm_path"

    invoke-virtual {v4, v6, p2}, Landroid/drm/DrmInfoRequest;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1043
    iget-object v6, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v6, v4}, Landroid/drm/DrmManagerClient;->acquireDrmInfo(Landroid/drm/DrmInfoRequest;)Landroid/drm/DrmInfo;

    move-result-object v2

    .line 1045
    .local v2, "info":Landroid/drm/DrmInfo;
    const/4 v0, 0x0

    .line 1049
    .local v0, "cdtype":I
    :try_start_1c
    const-string v6, "type"

    invoke-virtual {v2, v6}, Landroid/drm/DrmInfo;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1051
    .local v5, "tempInfo":Ljava/lang/Object;
    if-eqz v5, :cond_2c

    .line 1053
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_2b
    .catch Ljava/lang/NullPointerException; {:try_start_1c .. :try_end_2b} :catch_3b

    move-result v0

    .line 1067
    :cond_2c
    sget-boolean v6, Lcom/samsung/library/music/drm/DrmManager;->FLAG_SUPPORT_OMA_FL_ONLY:Z

    if-eqz v6, :cond_43

    .line 1081
    if-eq v0, v8, :cond_34

    if-ne v0, v7, :cond_43

    .line 1083
    :cond_34
    iput v7, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1085
    const/16 v6, 0xb

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    .line 1123
    .end local v5    # "tempInfo":Ljava/lang/Object;
    :goto_3a
    return-object v3

    .line 1057
    :catch_3b
    move-exception v1

    .line 1059
    .local v1, "e":Ljava/lang/NullPointerException;
    const/16 v6, 0x17

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1061
    iput v7, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    goto :goto_3a

    .line 1093
    .end local v1    # "e":Ljava/lang/NullPointerException;
    .restart local v5    # "tempInfo":Ljava/lang/Object;
    :cond_43
    if-eq v0, v8, :cond_47

    if-ne v0, v7, :cond_57

    :cond_47
    if-eq p1, v7, :cond_4b

    if-ne p1, v8, :cond_57

    .line 1097
    :cond_4b
    invoke-virtual {p0, p2}, Lcom/samsung/library/music/drm/DrmManager;->getUrlInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->url:Ljava/lang/String;

    .line 1099
    iput v9, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1101
    const/4 v6, 0x1

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    goto :goto_3a

    .line 1105
    :cond_57
    if-eqz p3, :cond_62

    .line 1107
    const/16 v6, 0xc

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1109
    iput v7, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    .line 1111
    iput v8, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text2:I

    goto :goto_3a

    .line 1115
    :cond_62
    const/16 v6, 0xd

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1117
    iput v7, v3, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    goto :goto_3a
.end method

.method private getInvalidPlayReadyDrmPopup(ILjava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .registers 10
    .param p1, "status"    # I
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    const/16 v6, 0x16

    const/4 v5, 0x0

    const/4 v4, 0x2

    .line 1129
    const-string v1, "MusicDrm"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getInvalidPlayReadyDrmPopup path : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " status : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1131
    new-instance v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    invoke-direct {v0}, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;-><init>()V

    .line 1133
    .local v0, "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    packed-switch p1, :pswitch_data_6a

    .line 1196
    iput v5, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1202
    :goto_30
    return-object v0

    .line 1137
    :pswitch_31
    iput v4, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1139
    iput v4, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    goto :goto_30

    .line 1147
    :pswitch_36
    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/samsung/library/music/drm/DrmManager;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 1149
    const/16 v1, 0x18

    iput v1, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1151
    const/4 v1, 0x5

    iput v1, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    .line 1153
    iput v5, p0, Lcom/samsung/library/music/drm/DrmManager;->mAcquireTry:I

    .line 1155
    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mOnPlayReadyListener:Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

    if-eqz v1, :cond_51

    .line 1157
    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mOnPlayReadyListener:Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

    const/4 v2, 0x1

    invoke-interface {v1, p2, v2}, Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;->onAcquireStatus(Ljava/lang/String;I)V

    .line 1163
    :cond_51
    new-instance v1, Lcom/samsung/library/music/drm/DrmManager$1;

    invoke-direct {v1, p0, p2}, Lcom/samsung/library/music/drm/DrmManager$1;-><init>(Lcom/samsung/library/music/drm/DrmManager;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_30

    .line 1176
    :cond_5a
    if-ne p1, v4, :cond_63

    .line 1178
    iput v6, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1180
    const/16 v1, 0xa

    iput v1, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    goto :goto_30

    .line 1184
    :cond_63
    iput v6, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 1186
    const/16 v1, 0x9

    iput v1, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    goto :goto_30

    .line 1133
    :pswitch_data_6a
    .packed-switch 0x1
        :pswitch_31
        :pswitch_36
        :pswitch_36
    .end packed-switch
.end method

.method private getOmaDetailInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    .registers 10
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x1

    .line 1669
    const/4 v3, 0x0

    .line 1671
    .local v3, "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    iget-object v6, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v6, p1, v7}, Landroid/drm/DrmManagerClient;->getConstraints(Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v0

    .line 1673
    .local v0, "constraint":Landroid/content/ContentValues;
    invoke-direct {p0, v0}, Lcom/samsung/library/music/drm/DrmManager;->getCategory(Landroid/content/ContentValues;)I

    move-result v6

    packed-switch v6, :pswitch_data_ba

    .line 1765
    :pswitch_f
    const/4 v3, 0x0

    .line 1771
    :goto_10
    return-object v3

    .line 1677
    :pswitch_11
    new-instance v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;

    .end local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    invoke-direct {v3}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;-><init>()V

    .line 1679
    .restart local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    const/4 v6, 0x0

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    goto :goto_10

    .line 1685
    :pswitch_1a
    new-instance v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;

    invoke-direct {v1}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;-><init>()V

    .line 1687
    .local v1, "count":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;
    iput v7, v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1689
    const-string v6, "remaining_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;->remain:Ljava/lang/String;

    .line 1693
    const-string v6, "max_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;->max:Ljava/lang/String;

    .line 1695
    move-object v3, v1

    .line 1697
    goto :goto_10

    .line 1701
    .end local v1    # "count":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;
    :pswitch_3b
    new-instance v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;

    invoke-direct {v2}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;-><init>()V

    .line 1703
    .local v2, "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    const/4 v6, 0x2

    iput v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1707
    const-string v6, "license_start_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;->start:Ljava/lang/String;

    .line 1711
    const-string v6, "license_expiry_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;->expiry:Ljava/lang/String;

    .line 1715
    move-object v3, v2

    .line 1717
    goto :goto_10

    .line 1721
    .end local v2    # "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    :pswitch_5d
    new-instance v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;

    invoke-direct {v4}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;-><init>()V

    .line 1723
    .local v4, "interval":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;
    const/4 v6, 0x3

    iput v6, v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1727
    const-string v6, "license_original_interval"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;->original:Ljava/lang/String;

    .line 1729
    const-string v6, "license_available_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;->available:Ljava/lang/String;

    .line 1733
    move-object v3, v4

    .line 1735
    goto :goto_10

    .line 1739
    .end local v4    # "interval":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;
    :pswitch_7f
    new-instance v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;

    invoke-direct {v5}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;-><init>()V

    .line 1741
    .local v5, "timedCount":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
    const/4 v6, 0x4

    iput v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1745
    const-string v6, "license_start_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->start:Ljava/lang/String;

    .line 1749
    const-string v6, "license_available_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->available:Ljava/lang/String;

    .line 1753
    const-string v6, "remaining_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->remain:Ljava/lang/String;

    .line 1757
    const-string v6, "max_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->max:Ljava/lang/String;

    goto/16 :goto_10

    .line 1673
    nop

    :pswitch_data_ba
    .packed-switch 0x0
        :pswitch_11
        :pswitch_1a
        :pswitch_3b
        :pswitch_f
        :pswitch_5d
        :pswitch_f
        :pswitch_f
        :pswitch_f
        :pswitch_7f
    .end packed-switch
.end method

.method private getOmaDrmPopup(ILjava/lang/String;Z)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .registers 7
    .param p1, "status"    # I
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "fromList"    # Z

    .prologue
    .line 578
    new-instance v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    invoke-direct {v1}, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;-><init>()V

    .line 580
    .local v1, "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    const/4 v2, 0x0

    iput v2, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 582
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->isValidInternal(I)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 586
    invoke-direct {p0, p2}, Lcom/samsung/library/music/drm/DrmManager;->getRemainCounts(Ljava/lang/String;)I

    move-result v0

    .line 588
    .local v0, "count":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_23

    const/4 v2, 0x2

    if-gt v0, v2, :cond_23

    .line 590
    const/16 v2, 0xb

    iput v2, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 592
    const/4 v2, 0x4

    iput v2, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    .line 594
    iput v0, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->count:I

    .line 596
    iput-object p2, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->path:Ljava/lang/String;

    .line 610
    .end local v0    # "count":I
    :cond_23
    :goto_23
    return-object v1

    .line 604
    :cond_24
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/library/music/drm/DrmManager;->getInvalidOmaDrmPopup(ILjava/lang/String;Z)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    move-result-object v1

    .line 606
    iput-object p2, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->path:Ljava/lang/String;

    goto :goto_23
.end method

.method private getPlayRaedyPopup(Ljava/lang/String;I)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .registers 7
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "status"    # I

    .prologue
    .line 552
    const-string v1, "MusicDrm"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPlayRaedyPopup path : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " status : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    invoke-direct {p0, p2}, Lcom/samsung/library/music/drm/DrmManager;->isValidInternal(I)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 560
    invoke-direct {p0, p2, p1}, Lcom/samsung/library/music/drm/DrmManager;->getInvalidPlayReadyDrmPopup(ILjava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    move-result-object v0

    .line 562
    .local v0, "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    iput-object p1, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->path:Ljava/lang/String;

    .line 572
    :goto_2e
    return-object v0

    .line 566
    .end local v0    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    :cond_2f
    new-instance v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    invoke-direct {v0}, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;-><init>()V

    .line 568
    .restart local v0    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    const/4 v1, 0x0

    iput v1, v0, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    goto :goto_2e
.end method

.method private getPlayReadyDetailInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    .registers 12
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    const/4 v9, 0x5

    const/4 v8, 0x1

    const/4 v7, 0x7

    .line 1777
    const/4 v3, 0x0

    .line 1779
    .local v3, "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    iget-object v6, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v6, p1, v8}, Landroid/drm/DrmManagerClient;->getConstraints(Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v0

    .line 1781
    .local v0, "constraint":Landroid/content/ContentValues;
    invoke-direct {p0, v0}, Lcom/samsung/library/music/drm/DrmManager;->getCategory(Landroid/content/ContentValues;)I

    move-result v6

    packed-switch v6, :pswitch_data_156

    .line 1955
    const/4 v3, 0x0

    .line 1959
    :goto_12
    return-object v3

    .line 1785
    :pswitch_13
    new-instance v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;

    .end local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    invoke-direct {v3}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;-><init>()V

    .line 1787
    .restart local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    const/16 v6, 0x9

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    goto :goto_12

    .line 1793
    :pswitch_1d
    new-instance v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;

    .end local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    invoke-direct {v3}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;-><init>()V

    .line 1795
    .restart local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    const/4 v6, 0x0

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    goto :goto_12

    .line 1801
    :pswitch_26
    new-instance v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;

    invoke-direct {v1}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;-><init>()V

    .line 1803
    .local v1, "count":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;
    iput v8, v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1805
    const-string v6, "remaining_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;->remain:Ljava/lang/String;

    .line 1809
    const-string v6, "max_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;->max:Ljava/lang/String;

    goto :goto_12

    .line 1815
    .end local v1    # "count":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Count;
    :pswitch_46
    new-instance v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;

    invoke-direct {v2}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;-><init>()V

    .line 1817
    .local v2, "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    iput v9, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1819
    const-string v6, "license_start_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;->start:Ljava/lang/String;

    .line 1823
    move-object v3, v2

    .line 1825
    goto :goto_12

    .line 1829
    .end local v2    # "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    :pswitch_5b
    new-instance v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;

    invoke-direct {v2}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;-><init>()V

    .line 1831
    .restart local v2    # "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    iput v9, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1833
    const-string v6, "license_expiry_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;->expiry:Ljava/lang/String;

    .line 1837
    move-object v3, v2

    .line 1839
    goto :goto_12

    .line 1843
    .end local v2    # "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    :pswitch_70
    new-instance v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;

    invoke-direct {v2}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;-><init>()V

    .line 1845
    .restart local v2    # "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    const/4 v6, 0x2

    iput v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1847
    const-string v6, "license_start_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;->start:Ljava/lang/String;

    .line 1851
    const-string v6, "license_expiry_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;->expiry:Ljava/lang/String;

    .line 1855
    move-object v3, v2

    .line 1857
    goto :goto_12

    .line 1861
    .end local v2    # "date":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$DateTime;
    :pswitch_92
    new-instance v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;

    invoke-direct {v5}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;-><init>()V

    .line 1863
    .local v5, "timedCount":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
    iput v7, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1865
    const-string v6, "license_start_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->start:Ljava/lang/String;

    .line 1869
    const-string v6, "remaining_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->remain:Ljava/lang/String;

    .line 1873
    const-string v6, "max_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->max:Ljava/lang/String;

    .line 1877
    move-object v3, v5

    .line 1879
    goto/16 :goto_12

    .line 1883
    .end local v5    # "timedCount":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
    :pswitch_c0
    new-instance v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;

    invoke-direct {v5}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;-><init>()V

    .line 1885
    .restart local v5    # "timedCount":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
    iput v7, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1887
    const-string v6, "license_expiry_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->expiry:Ljava/lang/String;

    .line 1891
    const-string v6, "remaining_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->remain:Ljava/lang/String;

    .line 1895
    const-string v6, "max_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->max:Ljava/lang/String;

    .line 1899
    move-object v3, v5

    .line 1901
    goto/16 :goto_12

    .line 1905
    .end local v5    # "timedCount":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
    :pswitch_ee
    new-instance v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;

    invoke-direct {v5}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;-><init>()V

    .line 1907
    .restart local v5    # "timedCount":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
    iput v7, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1909
    const-string v6, "license_start_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->start:Ljava/lang/String;

    .line 1913
    const-string v6, "license_expiry_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->expiry:Ljava/lang/String;

    .line 1917
    const-string v6, "remaining_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->remain:Ljava/lang/String;

    .line 1921
    const-string v6, "max_repeat_count"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;->max:Ljava/lang/String;

    .line 1925
    move-object v3, v5

    .line 1927
    goto/16 :goto_12

    .line 1931
    .end local v5    # "timedCount":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$TimedCount;
    :pswitch_128
    new-instance v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;

    invoke-direct {v4}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;-><init>()V

    .line 1933
    .local v4, "interval":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;
    const/4 v6, 0x3

    iput v6, v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    .line 1935
    const-string v6, "license_original_interval"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;->original:Ljava/lang/String;

    .line 1937
    const-string v6, "license_available_time"

    invoke-virtual {v0, v6}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;->available:Ljava/lang/String;

    .line 1941
    move-object v3, v4

    .line 1943
    goto/16 :goto_12

    .line 1947
    .end local v4    # "interval":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo$Interval;
    :pswitch_14b
    new-instance v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;

    .end local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    invoke-direct {v3}, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;-><init>()V

    .line 1949
    .restart local v3    # "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    const/16 v6, 0x8

    iput v6, v3, Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;->ui:I

    goto/16 :goto_12

    .line 1781
    :pswitch_data_156
    .packed-switch 0x0
        :pswitch_13
        :pswitch_1d
        :pswitch_26
        :pswitch_46
        :pswitch_5b
        :pswitch_70
        :pswitch_92
        :pswitch_c0
        :pswitch_ee
        :pswitch_128
        :pswitch_14b
    .end packed-switch
.end method

.method private getRemainCounts(Ljava/lang/String;)I
    .registers 7
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x1

    const/4 v2, -0x1

    .line 1351
    iget-object v3, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v3, p1, v4}, Landroid/drm/DrmManagerClient;->getConstraints(Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v0

    .line 1353
    .local v0, "constraint":Landroid/content/ContentValues;
    invoke-direct {p0, v0}, Lcom/samsung/library/music/drm/DrmManager;->getCategory(Landroid/content/ContentValues;)I

    move-result v3

    if-ne v3, v4, :cond_16

    .line 1355
    const-string v3, "remaining_repeat_count"

    invoke-virtual {v0, v3}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1357
    .local v1, "remain":Ljava/lang/Object;
    if-nez v1, :cond_17

    .line 1369
    .end local v1    # "remain":Ljava/lang/Object;
    :cond_16
    :goto_16
    return v2

    .line 1363
    .restart local v1    # "remain":Ljava/lang/Object;
    :cond_17
    const-string v2, "MusicDrm"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRemainedCounts() : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1365
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_16
.end method

.method private static isForwardLockOnly()Z
    .registers 3

    .prologue
    .line 1013
    const/4 v0, 0x1

    .line 1023
    .local v0, "forwardLockOnly":Z
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/lib/libomafldrm.so"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1025
    .local v1, "omaFlDrmPath":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_f

    .line 1027
    const/4 v0, 0x0

    .line 1031
    :cond_f
    return v0
.end method

.method private isNetworkConnected(Landroid/content/Context;)Z
    .registers 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v4, 0x2

    .line 1262
    const/4 v0, 0x1

    .line 1264
    .local v0, "isConnected":Z
    const-string v3, "phone"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 1267
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    const-string v3, "phone2"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 1270
    .local v2, "tm2":Landroid/telephony/TelephonyManager;
    if-eqz v1, :cond_29

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getDataState()I

    move-result v3

    if-eq v3, v4, :cond_29

    if-eqz v2, :cond_29

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getDataState()I

    move-result v3

    if-eq v3, v4, :cond_29

    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->isWifiEnabled(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_29

    .line 1274
    const/4 v0, 0x0

    .line 1278
    :cond_29
    const-string v3, "MusicDrm"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isNetworkConnected "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1280
    return v0
.end method

.method private isValidInternal(I)Z
    .registers 3
    .param p1, "status"    # I

    .prologue
    .line 341
    const/4 v0, 0x1

    .line 343
    .local v0, "isValid":Z
    packed-switch p1, :pswitch_data_8

    .line 361
    :goto_4
    return v0

    .line 351
    :pswitch_5
    const/4 v0, 0x0

    .line 353
    goto :goto_4

    .line 343
    nop

    :pswitch_data_8
    .packed-switch 0x1
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method private isWifiEnabled(Landroid/content/Context;)Z
    .registers 8
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 1286
    const/4 v1, 0x1

    .line 1288
    .local v1, "isEnable":Z
    const-string v3, "wifi"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    .line 1290
    .local v2, "wm":Landroid/net/wifi/WifiManager;
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v3

    if-nez v3, :cond_29

    .line 1292
    const/4 v1, 0x0

    .line 1308
    :cond_10
    :goto_10
    const-string v3, "MusicDrm"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isWifiEnabled "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1310
    return v1

    .line 1296
    :cond_29
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 1298
    .local v0, "info":Landroid/net/wifi/WifiInfo;
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v3

    if-nez v3, :cond_10

    .line 1302
    const/4 v1, 0x0

    goto :goto_10
.end method


# virtual methods
.method public getDrmDetailInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 1635
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getDrmType(Ljava/lang/String;)I

    move-result v1

    .line 1637
    .local v1, "type":I
    const/4 v0, 0x0

    .line 1639
    .local v0, "info":Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;
    packed-switch v1, :pswitch_data_14

    .line 1657
    const/4 v0, 0x0

    .line 1663
    :goto_9
    return-object v0

    .line 1643
    :pswitch_a
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getOmaDetailInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;

    move-result-object v0

    .line 1645
    goto :goto_9

    .line 1649
    :pswitch_f
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getPlayReadyDetailInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$DrmDetailInfo;

    move-result-object v0

    .line 1651
    goto :goto_9

    .line 1639
    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_a
        :pswitch_f
    .end packed-switch
.end method

.method public getDrmInfo(Ljava/lang/String;Z)Landroid/os/Bundle;
    .registers 7
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "fromList"    # Z

    .prologue
    .line 519
    invoke-virtual {p0, p1, p2}, Lcom/samsung/library/music/drm/DrmManager;->getDrmPopupInfo(Ljava/lang/String;Z)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    move-result-object v1

    .line 521
    .local v1, "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 523
    .local v0, "data":Landroid/os/Bundle;
    const-string v2, "type"

    iget v3, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 525
    const-string v2, "text1"

    iget v3, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text1:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 527
    const-string v2, "text2"

    iget v3, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->text2:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 529
    const-string v2, "count"

    iget v3, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->count:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 531
    const-string v2, "url"

    iget-object v3, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->url:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    const-string v2, "path"

    iget-object v3, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->path:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    return-object v0
.end method

.method public getDrmPopupInfo(Ljava/lang/String;Z)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .registers 11
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "fromList"    # Z

    .prologue
    const/4 v7, 0x0

    .line 396
    const-string v4, "MusicDrm"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getDrmPopupInfo path : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " fromList : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    invoke-virtual {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->isDrm(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_32

    .line 400
    new-instance v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    invoke-direct {v1}, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;-><init>()V

    .line 402
    .local v1, "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    iput v7, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    move-object v2, v1

    .line 444
    .end local v1    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .local v2, "info":Ljava/lang/Object;
    :goto_31
    return-object v2

    .line 410
    .end local v2    # "info":Ljava/lang/Object;
    :cond_32
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getDrmType(Ljava/lang/String;)I

    move-result v0

    .line 412
    .local v0, "drmType":I
    packed-switch v0, :pswitch_data_5a

    .line 434
    new-instance v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    invoke-direct {v1}, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;-><init>()V

    .line 436
    .restart local v1    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    iput v7, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->type:I

    .line 438
    iput-object p1, v1, Lcom/samsung/library/music/drm/DrmManager$PopupInfo;->path:Ljava/lang/String;

    :goto_42
    move-object v2, v1

    .line 444
    .restart local v2    # "info":Ljava/lang/Object;
    goto :goto_31

    .line 416
    .end local v1    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .end local v2    # "info":Ljava/lang/Object;
    :pswitch_44
    iget-object v4, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v4, p1}, Landroid/drm/DrmManagerClient;->checkRightsStatus(Ljava/lang/String;)I

    move-result v3

    .line 418
    .local v3, "status":I
    invoke-direct {p0, p1, v3}, Lcom/samsung/library/music/drm/DrmManager;->getPlayRaedyPopup(Ljava/lang/String;I)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    move-result-object v1

    .line 420
    .restart local v1    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    goto :goto_42

    .line 424
    .end local v1    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    .end local v3    # "status":I
    :pswitch_4f
    iget-object v4, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v4, p1}, Landroid/drm/DrmManagerClient;->checkRightsStatus(Ljava/lang/String;)I

    move-result v3

    .line 426
    .restart local v3    # "status":I
    invoke-direct {p0, v3, p1, p2}, Lcom/samsung/library/music/drm/DrmManager;->getOmaDrmPopup(ILjava/lang/String;Z)Lcom/samsung/library/music/drm/DrmManager$PopupInfo;

    move-result-object v1

    .line 428
    .restart local v1    # "info":Lcom/samsung/library/music/drm/DrmManager$PopupInfo;
    goto :goto_42

    .line 412
    :pswitch_data_5a
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_44
    .end packed-switch
.end method

.method public getOptionInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$OptionInfo;
    .registers 9
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 2043
    new-instance v2, Landroid/drm/DrmInfoRequest;

    const/16 v4, 0x10

    const-string v5, "application/vnd.oma.drm.content"

    invoke-direct {v2, v4, v5}, Landroid/drm/DrmInfoRequest;-><init>(ILjava/lang/String;)V

    .line 2045
    .local v2, "request":Landroid/drm/DrmInfoRequest;
    const-string v4, "drm_path"

    invoke-virtual {v2, v4, p1}, Landroid/drm/DrmInfoRequest;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 2047
    iget-object v4, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v4, v2}, Landroid/drm/DrmManagerClient;->acquireDrmInfo(Landroid/drm/DrmInfoRequest;)Landroid/drm/DrmInfo;

    move-result-object v0

    .line 2049
    .local v0, "info":Landroid/drm/DrmInfo;
    new-instance v1, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;

    invoke-direct {v1}, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;-><init>()V

    .line 2051
    .local v1, "option":Lcom/samsung/library/music/drm/DrmManager$OptionInfo;
    if-eqz v0, :cond_69

    .line 2053
    const-string v4, "status"

    invoke-virtual {v0, v4}, Landroid/drm/DrmInfo;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2055
    .local v3, "status":Ljava/lang/String;
    const-string v4, "MusicDrm"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "status req1: TYPE_GET_OPTION_MENU"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/samsung/library/music/iLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2057
    const-string v4, "fail"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_69

    .line 2059
    const-string v4, "bRingtone"

    invoke-virtual {v0, v4}, Landroid/drm/DrmInfo;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, v1, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;->ringtone:Z

    .line 2061
    const-string v4, "bSendAs"

    invoke-virtual {v0, v4}, Landroid/drm/DrmInfo;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, v1, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;->share:Z

    .line 2067
    .end local v3    # "status":Ljava/lang/String;
    :cond_69
    return-object v1
.end method

.method public getUrlInfo(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 1385
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getDrmMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1387
    .local v1, "mime":Ljava/lang/String;
    new-instance v2, Landroid/drm/DrmInfoRequest;

    const/4 v3, 0x3

    invoke-direct {v2, v3, v1}, Landroid/drm/DrmInfoRequest;-><init>(ILjava/lang/String;)V

    .line 1391
    .local v2, "request":Landroid/drm/DrmInfoRequest;
    const-string v3, "drm_path"

    invoke-virtual {v2, v3, p1}, Landroid/drm/DrmInfoRequest;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1393
    iget-object v3, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v3, v2}, Landroid/drm/DrmManagerClient;->acquireDrmInfo(Landroid/drm/DrmInfoRequest;)Landroid/drm/DrmInfo;

    move-result-object v0

    .line 1395
    .local v0, "drmInfo":Landroid/drm/DrmInfo;
    const-string v3, "URL"

    invoke-virtual {v0, v3}, Landroid/drm/DrmInfo;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    return-object v3
.end method

.method public isDrm(Ljava/lang/String;)Z
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 301
    if-eqz p1, :cond_b

    const-string v2, ""

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 317
    :cond_b
    :goto_b
    return v1

    .line 307
    :cond_c
    invoke-direct {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getDrmMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 309
    .local v0, "mime":Ljava/lang/String;
    if-eqz v0, :cond_b

    .line 317
    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v1, p1, v0}, Landroid/drm/DrmManagerClient;->canHandle(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    goto :goto_b
.end method

.method public isValid(Ljava/lang/String;)Z
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 333
    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v1, p1}, Landroid/drm/DrmManagerClient;->checkRightsStatus(Ljava/lang/String;)I

    move-result v0

    .line 335
    .local v0, "status":I
    invoke-direct {p0, v0}, Lcom/samsung/library/music/drm/DrmManager;->isValidInternal(I)Z

    move-result v1

    return v1
.end method

.method public isValidRingTone(Ljava/lang/String;)Z
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 2110
    iget-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    const/4 v2, 0x2

    invoke-virtual {v1, p1, v2}, Landroid/drm/DrmManagerClient;->checkRightsStatus(Ljava/lang/String;I)I

    move-result v0

    .line 2112
    .local v0, "rightsStatus":I
    if-nez v0, :cond_b

    const/4 v1, 0x1

    :goto_a
    return v1

    :cond_b
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public release()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 280
    iget-object v0, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    invoke-virtual {v0}, Landroid/drm/DrmManagerClient;->release()V

    .line 282
    iput-object v1, p0, Lcom/samsung/library/music/drm/DrmManager;->mClient:Landroid/drm/DrmManagerClient;

    .line 284
    sput-object v1, Lcom/samsung/library/music/drm/DrmManager;->sDrmManager:Lcom/samsung/library/music/drm/DrmManager;

    .line 286
    return-void
.end method

.method public setPlayReadyListener(Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;)V
    .registers 2
    .param p1, "listener"    # Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

    .prologue
    .line 376
    iput-object p1, p0, Lcom/samsung/library/music/drm/DrmManager;->mOnPlayReadyListener:Lcom/samsung/library/music/drm/DrmManager$OnPlayReadyListener;

    .line 378
    return-void
.end method

.method public supportRingtone(Ljava/lang/String;)Z
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 2083
    invoke-virtual {p0, p1}, Lcom/samsung/library/music/drm/DrmManager;->getOptionInfo(Ljava/lang/String;)Lcom/samsung/library/music/drm/DrmManager$OptionInfo;

    move-result-object v1

    .line 2085
    .local v1, "option":Lcom/samsung/library/music/drm/DrmManager$OptionInfo;
    const/4 v0, 0x0

    .line 2087
    .local v0, "isSupport":Z
    iget-boolean v2, v1, Lcom/samsung/library/music/drm/DrmManager$OptionInfo;->ringtone:Z

    if-eqz v2, :cond_a

    .line 2089
    const/4 v0, 0x1

    .line 2093
    :cond_a
    return v0
.end method
