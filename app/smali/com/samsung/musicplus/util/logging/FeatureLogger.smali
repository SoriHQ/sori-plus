.class public Lcom/samsung/musicplus/util/logging/FeatureLogger;
.super Ljava/lang/Object;
.source "FeatureLogger.java"


# static fields
.field private static final LOGGER_PACKAGE:Ljava/lang/String; = "com.samsung.android.providers.context"

.field private static final LOGGER_URI:Landroid/net/Uri;

.field private static final TAG:Ljava/lang/String; = "MusicFeatureLog"

.field private static sVersion:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 22
    const-string v0, "content://com.samsung.android.providers.context.log.use_app_feature_survey"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/logging/FeatureLogger;->LOGGER_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Landroid/content/Context;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 18
    invoke-static {p0, p1}, Lcom/samsung/musicplus/util/logging/FeatureLogger;->writeLog(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static getVersionOfContextProviders(Landroid/content/Context;)I
    .registers 6
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 73
    sget-object v2, Lcom/samsung/musicplus/util/logging/FeatureLogger;->sVersion:Ljava/lang/Integer;

    if-eqz v2, :cond_b

    .line 74
    sget-object v2, Lcom/samsung/musicplus/util/logging/FeatureLogger;->sVersion:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 85
    :goto_a
    return v2

    .line 77
    :cond_b
    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sput-object v2, Lcom/samsung/musicplus/util/logging/FeatureLogger;->sVersion:Ljava/lang/Integer;

    .line 79
    :try_start_12
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.samsung.android.providers.context"

    const/16 v4, 0x80

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 81
    .local v1, "info":Landroid/content/pm/PackageInfo;
    iget v2, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sput-object v2, Lcom/samsung/musicplus/util/logging/FeatureLogger;->sVersion:Ljava/lang/Integer;
    :try_end_26
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12 .. :try_end_26} :catch_2d

    .line 85
    .end local v1    # "info":Landroid/content/pm/PackageInfo;
    :goto_26
    sget-object v2, Lcom/samsung/musicplus/util/logging/FeatureLogger;->sVersion:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_a

    .line 82
    :catch_2d
    move-exception v0

    .line 83
    .local v0, "e1":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v2, "MusicFeatureLog"

    const-string v3, "[SW] Could not find ContextProvider"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26
.end method

.method public static insertLog(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "feature"    # Ljava/lang/String;

    .prologue
    .line 39
    invoke-static {p0}, Lcom/samsung/musicplus/util/logging/FeatureLogger;->getVersionOfContextProviders(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_8

    .line 53
    :goto_7
    return-void

    .line 43
    :cond_8
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/musicplus/util/logging/FeatureLogger$1;

    invoke-direct {v1, p0, p1}, Lcom/samsung/musicplus/util/logging/FeatureLogger$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 51
    .local v0, "t":Ljava/lang/Thread;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 52
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_7
.end method

.method private static writeLog(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "feature"    # Ljava/lang/String;

    .prologue
    .line 58
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 59
    .local v0, "cr":Landroid/content/ContentResolver;
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 60
    .local v2, "row":Landroid/content/ContentValues;
    const-string v3, "app_id"

    const-string v4, "com.sec.android.app.music"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v3, "feature"

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    sget-object v3, Lcom/samsung/musicplus/util/logging/FeatureLogger;->LOGGER_URI:Landroid/net/Uri;

    invoke-static {v0, v3, v2}, Lcom/sori/shim/S;->ContentResolver_insert(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 63
    const-string v3, "MusicFeatureLog"

    const-string v4, "ContextProvider insertion operation is performed."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_22

    .line 70
    .end local v0    # "cr":Landroid/content/ContentResolver;
    .end local v2    # "row":Landroid/content/ContentValues;
    :goto_21
    return-void

    .line 64
    :catch_22
    move-exception v1

    .line 67
    .local v1, "ex":Ljava/lang/Exception;
    const-string v3, "MusicFeatureLog"

    const-string v4, "Error while using the ContextProvider"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    const-string v3, "MusicFeatureLog"

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_21
.end method
