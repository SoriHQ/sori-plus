.class final Lcom/samsung/library/music/audio/RemoteControlClientCompat$1;
.super Ljava/lang/Object;
.source "RemoteControlClientCompat.java"

# interfaces
.implements Lcom/sori/shim/RemoteControlClient_OnCommandSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/library/music/audio/RemoteControlClientCompat;->setCommandSetListener(Landroid/media/RemoteControlClient;Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$listener:Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;


# direct methods
.method constructor <init>(Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;)V
    .registers 2

    .prologue
    .line 104
    iput-object p1, p0, Lcom/samsung/library/music/audio/RemoteControlClientCompat$1;->val$listener:Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCommandSet(II)V
    .registers 4
    .param p1, "key"    # I
    .param p2, "value"    # I

    .prologue
    .line 107
    iget-object v0, p0, Lcom/samsung/library/music/audio/RemoteControlClientCompat$1;->val$listener:Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;

    invoke-interface {v0, p1, p2}, Lcom/samsung/library/music/audio/RemoteControlClientCompat$OnCompatCommandSetListener;->onCommandSet(II)V

    .line 108
    return-void
.end method
