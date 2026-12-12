.class public Lcom/samsung/library/music/hardware/CallStateChecker;
.super Ljava/lang/Object;
.source "CallStateChecker.java"


# static fields
.field private static final CLASSNAME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 47
    const-class v0, Lcom/samsung/library/music/hardware/CallStateChecker;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/library/music/hardware/CallStateChecker;->CLASSNAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isCallIdle(Landroid/content/Context;)Z
    .registers 7
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 61
    invoke-static {}, Lcom/samsung/library/music/hardware/CallStateChecker;->isVoipIdle()Z

    move-result v2

    .line 62
    .local v2, "isVoipIdle":Z
    invoke-static {p0}, Lcom/samsung/library/music/hardware/CallStateChecker;->isCallIdleInternal(Landroid/content/Context;)Z

    move-result v0

    .line 63
    .local v0, "isCallIdle":Z
    invoke-static {p0}, Lcom/samsung/library/music/hardware/CallStateChecker;->isCommunicationIdle(Landroid/content/Context;)Z

    move-result v1

    .line 64
    .local v1, "isCommIdle":Z
    sget-object v3, Lcom/samsung/library/music/hardware/CallStateChecker;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isCallIdle() isVoipIdle : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " isCallIdle : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " isCommIdle(Such like google talk..) : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    if-eqz v0, :cond_40

    if-eqz v2, :cond_40

    if-eqz v1, :cond_40

    const/4 v3, 0x1

    :goto_3f
    return v3

    :cond_40
    const/4 v3, 0x0

    goto :goto_3f
.end method

.method private static isCallIdleInternal(Landroid/content/Context;)Z
    .registers 7
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 101
    const/4 v0, 0x0

    .line 102
    .local v0, "callState":I
    const-string v3, "phone"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 104
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result v0

    .line 106
    if-nez v0, :cond_1d

    .line 107
    const-string v3, "phone2"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 109
    .local v2, "tm2":Landroid/telephony/TelephonyManager;
    if-eqz v2, :cond_1d

    .line 110
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result v0

    .line 113
    .end local v2    # "tm2":Landroid/telephony/TelephonyManager;
    :cond_1d
    sget-object v3, Lcom/samsung/library/music/hardware/CallStateChecker;->CLASSNAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isCallIdleInternal() callState : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/library/music/iLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    if-nez v0, :cond_39

    const/4 v3, 0x1

    :goto_38
    return v3

    :cond_39
    const/4 v3, 0x0

    goto :goto_38
.end method

.method private static isCommunicationIdle(Landroid/content/Context;)Z
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 92
    const-string v2, "audio"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 93
    .local v0, "am":Landroid/media/AudioManager;
    const/4 v1, 0x0

    .line 94
    .local v1, "mode":I
    if-eqz v0, :cond_f

    .line 95
    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v1

    .line 97
    :cond_f
    const/4 v2, 0x3

    if-eq v1, v2, :cond_14

    const/4 v2, 0x1

    :goto_13
    return v2

    :cond_14
    const/4 v2, 0x0

    goto :goto_13
.end method

.method private static isVoipIdle()Z
    .registers 1

    .prologue
    .line 71
    const/4 v0, 0x1

    return v0
.end method
