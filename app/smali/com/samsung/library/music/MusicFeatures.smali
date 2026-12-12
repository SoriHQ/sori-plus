.class public Lcom/samsung/library/music/MusicFeatures;
.super Ljava/lang/Object;
.source "MusicFeatures.java"


# static fields
.field public static final FLAG_CHECK_CALL_VT_SUPPORT:Z = false

.field public static final FLAG_ENABLE_SEEK_DELAYED_IN:Z = false

.field public static final FLAG_MUSIC_MID_VOLUME_CONTROL:Z = false

.field public static final FLAG_QC_LPA_ENABLE:Z = false

.field public static final FLAG_SUPPORT_DATA_CHECK_POPUP:Z

.field public static final FLAG_SUPPORT_INDEPENDENT_MIDI_VOLUME:Z = true

.field public static final FLAG_SUPPORT_NUMERIC_KEYPAD:Z = false

.field public static final FLAG_SUPPORT_OPTION_END:Z = false

.field public static final FLAG_SUPPORT_PINYIN:Z

.field public static final FLAG_SUPPORT_PLAYING_MUSIC_DURING_CALL:Z

.field public static final FLAG_SUPPORT_PLAYLIST_REPEAT_US_ATT_FEATURE:Z

.field public static final FLAG_SUPPORT_SET_BATTERY_ADC:Z = true

.field public static final FLAG_SUPPORT_SWEEP_ON_TABS:Z

.field public static final FLAG_SUPPORT_UHQA:Z

.field public static final FLAG_SUPPORT_UNKNOWN_TRANS:Z

.field public static final FLAG_SUPPROT_OMA13_ENCODING:Z

.field public static final MUSIC_RINGTONE_SIZE_LIMIT:I

.field public static final NUMBER_OF_SPEAKER:I

.field public static final PRODUCT_NAME:Ljava/lang/String;

.field public static final SYSTEM_CONTRY_CODE:Ljava/lang/String;

.field public static final SYSTEM_DEVICE_NAME:Ljava/lang/String;

.field public static final SYSTEM_SALES_CODE:Ljava/lang/String;

.field public static final SYSTEM_VERSION_RELEASE:Ljava/lang/String;

.field private static final sCscFeature:Lcom/sori/shim/CscFeature;

.field private static final sFloatingFeature:Lcom/sori/shim/FloatingFeature;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 25
    invoke-static {}, Lcom/sori/shim/FloatingFeature;->getInstance()Lcom/sori/shim/FloatingFeature;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/MusicFeatures;->sFloatingFeature:Lcom/sori/shim/FloatingFeature;

    .line 27
    invoke-static {}, Lcom/sori/shim/CscFeature;->getInstance()Lcom/sori/shim/CscFeature;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/MusicFeatures;->sCscFeature:Lcom/sori/shim/CscFeature;

    .line 74
    const-string v0, "ATT"

    const-string v1, "ro.csc.sales_code"

    invoke-static {v1}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PLAYLIST_REPEAT_US_ATT_FEATURE:Z

    .line 83
    const-string v0, "VZW"

    const-string v1, "ro.csc.sales_code"

    invoke-static {v1}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PLAYING_MUSIC_DURING_CALL:Z

    .line 100
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/MusicFeatures;->SYSTEM_CONTRY_CODE:Ljava/lang/String;

    .line 108
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->getSalesCode()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/MusicFeatures;->SYSTEM_SALES_CODE:Ljava/lang/String;

    .line 134
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->getOSDeviceName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/MusicFeatures;->SYSTEM_DEVICE_NAME:Ljava/lang/String;

    .line 151
    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->getOSver()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/MusicFeatures;->SYSTEM_VERSION_RELEASE:Ljava/lang/String;

    .line 168
    const-string v0, "ro.product.name"

    invoke-static {v0}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/MusicFeatures;->PRODUCT_NAME:Ljava/lang/String;

    .line 197
    sget-object v0, Lcom/samsung/library/music/MusicFeatures;->sCscFeature:Lcom/sori/shim/CscFeature;

    const-string v1, "CscFeature_Music_TranslateUnknownTitle"

    invoke-virtual {v0, v1}, Lcom/sori/shim/CscFeature;->getEnableStatus(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_UNKNOWN_TRANS:Z

    .line 209
    sget-object v0, Lcom/samsung/library/music/MusicFeatures;->sCscFeature:Lcom/sori/shim/CscFeature;

    const-string v1, "CscFeature_Music_SupportPinyinSort"

    invoke-virtual {v0, v1}, Lcom/sori/shim/CscFeature;->getEnableStatus(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_PINYIN:Z

    .line 218
    const-string v0, "China"

    invoke-static {}, Lcom/samsung/library/music/MusicFeatures;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_DATA_CHECK_POPUP:Z

    .line 238
    sget-object v0, Lcom/samsung/library/music/MusicFeatures;->sCscFeature:Lcom/sori/shim/CscFeature;

    const-string v1, "CscFeature_Music_RingtoneSizeLimit"

    invoke-virtual {v0, v1}, Lcom/sori/shim/CscFeature;->getInteger(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/samsung/library/music/MusicFeatures;->MUSIC_RINGTONE_SIZE_LIMIT:I

    .line 300
    const-string v0, "1"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lcom/samsung/library/music/MusicFeatures;->NUMBER_OF_SPEAKER:I

    .line 318
    sget-object v0, Lcom/samsung/library/music/MusicFeatures;->sFloatingFeature:Lcom/sori/shim/FloatingFeature;

    const-string v1, "SEC_FLOATING_FEATURE_MUSICPLAYER_SUPPORT_SWEEP_ON_TABS"

    invoke-virtual {v0, v1}, Lcom/sori/shim/FloatingFeature;->getEnableStatus(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/library/music/MusicFeatures;->FLAG_SUPPORT_SWEEP_ON_TABS:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getCountryCode()Ljava/lang/String;
    .registers 1

    .prologue
    .line 116
    const-string v0, "ro.csc.country_code"

    invoke-static {v0}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static final getOSDeviceName()Ljava/lang/String;
    .registers 1

    .prologue
    .line 142
    const-string v0, "model.device.name"

    invoke-static {v0}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static final getOSver()Ljava/lang/String;
    .registers 1

    .prologue
    .line 159
    const-string v0, "ro.build.version.release"

    invoke-static {v0}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getSalesCode()Ljava/lang/String;
    .registers 1

    .prologue
    .line 125
    const-string v0, "ro.csc.sales_code"

    invoke-static {v0}, Lcom/sori/shim/S;->SystemProperties_get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final isGateEnable()Z
    .registers 1

    .prologue
    .line 64
    invoke-static {}, Lcom/sori/shim/S;->GateConfig_isGateEnabled()Z

    move-result v0

    return v0
.end method
