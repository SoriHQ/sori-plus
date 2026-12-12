.class Lcom/samsung/musicplus/service/PlayerService$17;
.super Ljava/lang/Object;
.source "PlayerService.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/PlayerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/service/PlayerService;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/PlayerService;)V
    .registers 2

    .prologue
    .line 1845
    iput-object p1, p0, Lcom/samsung/musicplus/service/PlayerService$17;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 4
    .param p1, "profile"    # I
    .param p2, "proxy"    # Landroid/bluetooth/BluetoothProfile;

    .prologue
    .line 1849
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$17;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    check-cast p2, Landroid/bluetooth/BluetoothA2dp;

    .end local p2    # "proxy":Landroid/bluetooth/BluetoothProfile;
    invoke-static {v0, p2}, Lcom/samsung/musicplus/service/PlayerService;->access$3502(Lcom/samsung/musicplus/service/PlayerService;Landroid/bluetooth/BluetoothA2dp;)Landroid/bluetooth/BluetoothA2dp;

    .line 1850
    return-void
.end method

.method public onServiceDisconnected(I)V
    .registers 4
    .param p1, "profile"    # I

    .prologue
    .line 1854
    iget-object v0, p0, Lcom/samsung/musicplus/service/PlayerService$17;->this$0:Lcom/samsung/musicplus/service/PlayerService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/PlayerService;->access$3502(Lcom/samsung/musicplus/service/PlayerService;Landroid/bluetooth/BluetoothA2dp;)Landroid/bluetooth/BluetoothA2dp;

    .line 1855
    return-void
.end method
