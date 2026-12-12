.class public Lcom/samsung/library/music/audio/RemoteControlClientCompat;
.super Ljava/lang/Object;
.source "RemoteControlClientCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;
    }
.end annotation


# static fields
.field public static final PLAYER_ATTR_EQUALIZER:B = 0x1t

.field public static final PLAYER_ATTR_REPEAT:B = 0x2t

.field public static final PLAYER_ATTR_SCAN:B = 0x4t

.field public static final PLAYER_ATTR_SHUFFLE:B = 0x3t


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    return-void
.end method

.method public static setCommandSetListener(Landroid/media/RemoteControlClient;Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;)V
    .registers 3
    .param p0, "rcc"    # Landroid/media/RemoteControlClient;
    .param p1, "listener"    # Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;

    .prologue
    .line 104
    new-instance v0, Lcom/samsung/library/music/audio/RemoteControlClientCompat$1;

    invoke-direct {v0, p1}, Lcom/samsung/library/music/audio/RemoteControlClientCompat$1;-><init>(Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;)V

    invoke-static {p0, v0}, Lcom/sori/shim/S;->RemoteControlClient_setCommandSetListener(Landroid/media/RemoteControlClient;Lcom/sori/shim/RemoteControlClient_OnCommandSetListener;)V

    .line 110
    return-void
.end method

.method public static setCommandToDisplay(Landroid/media/RemoteControlClient;II)V
    .registers 3
    .param p0, "rcc"    # Landroid/media/RemoteControlClient;
    .param p1, "key"    # I
    .param p2, "value"    # I

    .prologue
    .line 89
    invoke-static {p0, p1, p2}, Lcom/sori/shim/S;->RemoteControlClient_setCommandToDisplay(Landroid/media/RemoteControlClient;II)V

    .line 90
    return-void
.end method
