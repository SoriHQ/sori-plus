.class public Lcom/samsung/library/music/hardware/BatteryState;
.super Ljava/lang/Object;
.source "BatteryState.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setTemperatureCheck(Z)V
    .registers 2
    .param p0, "isWorking"    # Z

    .prologue
    .line 53
    const-string v0, "music"

    invoke-static {v0, p0}, Lcom/sori/shim/S;->SecHardwareInterface_setBatteryADC(Ljava/lang/String;Z)V

    .line 54
    return-void
.end method
