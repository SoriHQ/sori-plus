.class public Lcom/samsung/musicplus/util/MusicStaticFeatures;
.super Ljava/lang/Object;
.source "MusicStaticFeatures.java"


# static fields
.field public static final FLAG_CHECK_CALL_VT_SUPPORT:Z

.field public static final FLAG_MUSIC_MID_VOLUME_CONTROL:Z

.field public static final FLAG_QC_LPA_ENABLE:Z

.field public static final FLAG_SUPPORT_NUMERIC_KEYPAD:Z

.field public static final FLAG_SUPPORT_SET_BATTERY_ADC:Z

.field public static final FLAG_SUPPORT_SWEEP_ON_TABS:Z

.field public static final FLAG_SUPPORT_UHQA:Z

.field public static final TAG:Ljava/lang/String; = "MusicFeatures"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 17
    const-string v0, "FLAG_SUPPORT_SET_BATTERY_ADC"

    invoke-static {v0}, Lcom/samsung/musicplus/util/MusicStaticFeatures;->getMusicFeatures(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_SET_BATTERY_ADC:Z

    .line 19
    const-string v0, "FLAG_CHECK_CALL_VT_SUPPORT"

    invoke-static {v0}, Lcom/samsung/musicplus/util/MusicStaticFeatures;->getMusicFeatures(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_CHECK_CALL_VT_SUPPORT:Z

    .line 21
    const-string v0, "FLAG_QC_LPA_ENABLE"

    invoke-static {v0}, Lcom/samsung/musicplus/util/MusicStaticFeatures;->getMusicFeatures(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_QC_LPA_ENABLE:Z

    .line 23
    const-string v0, "FLAG_MUSIC_MID_VOLUME_CONTROL"

    invoke-static {v0}, Lcom/samsung/musicplus/util/MusicStaticFeatures;->getMusicFeatures(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_MUSIC_MID_VOLUME_CONTROL:Z

    .line 25
    const-string v0, "FLAG_SUPPORT_NUMERIC_KEYPAD"

    invoke-static {v0}, Lcom/samsung/musicplus/util/MusicStaticFeatures;->getMusicFeatures(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_NUMERIC_KEYPAD:Z

    .line 27
    const-string v0, "FLAG_SUPPORT_UHQA"

    invoke-static {v0}, Lcom/samsung/musicplus/util/MusicStaticFeatures;->getMusicFeatures(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_UHQA:Z

    .line 29
    const-string v0, "FLAG_SUPPORT_SWEEP_ON_TABS"

    invoke-static {v0}, Lcom/samsung/musicplus/util/MusicStaticFeatures;->getMusicFeatures(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/musicplus/util/MusicStaticFeatures;->FLAG_SUPPORT_SWEEP_ON_TABS:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final getMusicFeatures(Ljava/lang/String;)Z
    .registers 7
    .param p0, "feature"    # Ljava/lang/String;

    .prologue
    .line 32
    const/4 v2, 0x0

    .line 34
    .local v2, "on":Z
    :try_start_1
    const-class v3, Lcom/samsung/library/music/MusicFeatures;

    invoke-virtual {v3, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    :try_end_6
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_6} :catch_27

    move-result-object v1

    .line 36
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x0

    :try_start_8
    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z
    :try_end_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_b} :catch_d
    .catch Ljava/lang/IllegalAccessException; {:try_start_8 .. :try_end_b} :catch_41
    .catch Ljava/lang/NoSuchFieldException; {:try_start_8 .. :try_end_b} :catch_27

    move-result v2

    .line 45
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :goto_c
    return v2

    .line 37
    .restart local v1    # "field":Ljava/lang/reflect/Field;
    :catch_d
    move-exception v0

    .line 38
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    :try_start_e
    const-string v3, "MusicFeatures"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " is not supported, illegal argument"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_26
    .catch Ljava/lang/NoSuchFieldException; {:try_start_e .. :try_end_26} :catch_27

    goto :goto_c

    .line 42
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_27
    move-exception v0

    .line 43
    .local v0, "e":Ljava/lang/NoSuchFieldException;
    const-string v3, "MusicFeatures"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " is not supported, no filed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    .line 39
    .end local v0    # "e":Ljava/lang/NoSuchFieldException;
    .restart local v1    # "field":Ljava/lang/reflect/Field;
    :catch_41
    move-exception v0

    .line 40
    .local v0, "e":Ljava/lang/IllegalAccessException;
    :try_start_42
    const-string v3, "MusicFeatures"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " is not supported, illegal access"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5a
    .catch Ljava/lang/NoSuchFieldException; {:try_start_42 .. :try_end_5a} :catch_27

    goto :goto_c
.end method
