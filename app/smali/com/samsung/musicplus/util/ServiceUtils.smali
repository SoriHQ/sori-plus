.class public Lcom/samsung/musicplus/util/ServiceUtils;
.super Ljava/lang/Object;
.source "ServiceUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/util/ServiceUtils$ServiceBinder;,
        Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;
    }
.end annotation


# static fields
.field private static final CLASSNAME:Ljava/lang/String;

.field private static final UNDEFINED:I = -0x1

.field private static sConnectionMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/content/Context;",
            "Lcom/samsung/musicplus/util/ServiceUtils$ServiceBinder;",
            ">;"
        }
    .end annotation
.end field

.field public static sService:Lcom/samsung/musicplus/service/IPlayerService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 37
    const-class v0, Lcom/samsung/musicplus/util/ServiceUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sConnectionMap:Ljava/util/HashMap;

    .line 46
    const/4 v0, 0x0

    sput-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .prologue
    .line 36
    sget-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    return-object v0
.end method

.method public static bindToService(Landroid/content/Context;Landroid/content/ServiceConnection;)Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "callback"    # Landroid/content/ServiceConnection;

    .prologue
    .line 57
    new-instance v0, Landroid/content/ContextWrapper;

    invoke-direct {v0, p0}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 59
    .local v0, "cw":Landroid/content/ContextWrapper;
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/samsung/musicplus/service/PlayerService;

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v2}, Landroid/content/ContextWrapper;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 60
    new-instance v1, Lcom/samsung/musicplus/util/ServiceUtils$ServiceBinder;

    invoke-direct {v1, p1}, Lcom/samsung/musicplus/util/ServiceUtils$ServiceBinder;-><init>(Landroid/content/ServiceConnection;)V

    .line 61
    .local v1, "sb":Lcom/samsung/musicplus/util/ServiceUtils$ServiceBinder;
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-class v3, Lcom/samsung/musicplus/service/PlayerService;

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContextWrapper;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 62
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sConnectionMap:Ljava/util/HashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    new-instance v2, Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;

    invoke-direct {v2, v0}, Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;-><init>(Landroid/content/ContextWrapper;)V

    .line 66
    :goto_30
    return-object v2

    .line 65
    :cond_31
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    const-string v3, "Failed to bind to service"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    const/4 v2, 0x0

    goto :goto_30
.end method

.method public static doShuffle(Landroid/content/Context;ILjava/lang/String;[J)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "list"    # [J

    .prologue
    .line 119
    const/4 v0, -0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/samsung/musicplus/util/ServiceUtils;->openList(Landroid/content/Context;ILjava/lang/String;[JI)Z

    .line 120
    return-void
.end method

.method public static enqueue([JI)V
    .registers 4
    .param p0, "list"    # [J
    .param p1, "action"    # I

    .prologue
    .line 426
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 434
    :goto_4
    return-void

    .line 430
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->enqueue([JI)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 431
    :catch_b
    move-exception v0

    .line 432
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static getAlbum()Ljava/lang/String;
    .registers 3

    .prologue
    .line 662
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 663
    const/4 v1, 0x0

    .line 671
    .local v1, "name":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 665
    .end local v1    # "name":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 667
    .restart local v1    # "name":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getAlbumName()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 668
    :catch_e
    move-exception v0

    .line 669
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getAlbumArt()Ljava/lang/String;
    .registers 3

    .prologue
    .line 714
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 715
    const/4 v1, 0x0

    .line 723
    .local v1, "name":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 717
    .end local v1    # "name":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 719
    .restart local v1    # "name":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getAlbumArt()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 720
    :catch_e
    move-exception v0

    .line 721
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getAlbumId()J
    .registers 4

    .prologue
    .line 675
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v3, :cond_7

    .line 676
    const-wide/16 v1, -0x1

    .line 684
    .local v1, "id":J
    :goto_6
    return-wide v1

    .line 678
    .end local v1    # "id":J
    :cond_7
    const-wide/16 v1, -0x1

    .line 680
    .restart local v1    # "id":J
    :try_start_9
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->getAlbumId()J
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_10

    move-result-wide v1

    goto :goto_6

    .line 681
    :catch_10
    move-exception v0

    .line 682
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_6
.end method

.method public static getArtist()Ljava/lang/String;
    .registers 3

    .prologue
    .line 649
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 650
    const/4 v1, 0x0

    .line 658
    .local v1, "name":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 652
    .end local v1    # "name":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 654
    .restart local v1    # "name":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getArtistName()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 655
    :catch_e
    move-exception v0

    .line 656
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getAudioSessionId()I
    .registers 3

    .prologue
    .line 168
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 169
    const/4 v1, -0x1

    .line 177
    .local v1, "sessionId":I
    :goto_5
    return v1

    .line 171
    .end local v1    # "sessionId":I
    :cond_6
    const/4 v1, -0x1

    .line 173
    .restart local v1    # "sessionId":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getAudioSessionId()I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v1

    goto :goto_5

    .line 174
    :catch_e
    move-exception v0

    .line 175
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getBitDepth()I
    .registers 3

    .prologue
    .line 610
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 611
    const/4 v0, -0x1

    .line 619
    .local v0, "bit":I
    :goto_5
    return v0

    .line 613
    .end local v0    # "bit":I
    :cond_6
    const/4 v0, -0x1

    .line 615
    .restart local v0    # "bit":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getBitDepth()I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v0

    goto :goto_5

    .line 616
    :catch_e
    move-exception v1

    .line 617
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getBuffering()I
    .registers 3

    .prologue
    .line 547
    const/4 v0, -0x1

    .line 549
    .local v0, "buffering":I
    :try_start_1
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v2, :cond_b

    .line 550
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->buffering()I
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_a} :catch_c

    move-result v0

    .line 555
    :cond_b
    :goto_b
    return v0

    .line 552
    :catch_c
    move-exception v1

    .line 553
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_b
.end method

.method public static getCurrentAudioId()J
    .registers 5

    .prologue
    .line 206
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    const-string v4, "before getCurrentAudioId()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    const-wide/16 v1, -0x1

    .line 208
    .local v1, "id":J
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v3, :cond_13

    .line 210
    :try_start_d
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->getAudioId()J
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_12} :catch_1b

    move-result-wide v1

    .line 215
    :cond_13
    :goto_13
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    const-string v4, "after getCurrentAudioId()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    return-wide v1

    .line 211
    :catch_1b
    move-exception v0

    .line 212
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_13
.end method

.method public static getCurrentBaseUri()Landroid/net/Uri;
    .registers 4

    .prologue
    .line 488
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v3, :cond_6

    .line 489
    const/4 v1, 0x0

    .line 500
    .local v1, "uri":Landroid/net/Uri;
    :cond_5
    :goto_5
    return-object v1

    .line 491
    .end local v1    # "uri":Landroid/net/Uri;
    :cond_6
    const/4 v1, 0x0

    .line 493
    .restart local v1    # "uri":Landroid/net/Uri;
    :try_start_7
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->getCurrentBaseUri()Ljava/lang/String;

    move-result-object v2

    .line 494
    .local v2, "uriString":Ljava/lang/String;
    if-eqz v2, :cond_5

    .line 495
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_12} :catch_14

    move-result-object v1

    goto :goto_5

    .line 497
    .end local v2    # "uriString":Ljava/lang/String;
    :catch_14
    move-exception v0

    .line 498
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getCurrentPath()Ljava/lang/String;
    .registers 3

    .prologue
    .line 571
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 572
    const/4 v1, 0x0

    .line 580
    .local v1, "path":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 574
    .end local v1    # "path":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 576
    .restart local v1    # "path":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getCurrentPath()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 577
    :catch_e
    move-exception v0

    .line 578
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getCurrentUri()Ljava/lang/String;
    .registers 3

    .prologue
    .line 475
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 476
    const/4 v1, 0x0

    .line 484
    .local v1, "uri":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 478
    .end local v1    # "uri":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 480
    .restart local v1    # "uri":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getCurrentUri()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 481
    :catch_e
    move-exception v0

    .line 482
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getDeviceId()J
    .registers 4

    .prologue
    .line 701
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v3, :cond_7

    .line 702
    const-wide/16 v0, -0x1

    .line 710
    .local v0, "deviceId":J
    :goto_6
    return-wide v0

    .line 704
    .end local v0    # "deviceId":J
    :cond_7
    const-wide/16 v0, -0x1

    .line 706
    .restart local v0    # "deviceId":J
    :try_start_9
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->getDeviceId()J
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_10

    move-result-wide v0

    goto :goto_6

    .line 707
    :catch_10
    move-exception v2

    .line 708
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_6
.end method

.method public static getDuration()J
    .registers 4

    .prologue
    .line 559
    const-wide/16 v0, -0x1

    .line 561
    .local v0, "duration":J
    :try_start_2
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v3, :cond_c

    .line 562
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->duration()J
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_b} :catch_d

    move-result-wide v0

    .line 567
    :cond_c
    :goto_c
    return-wide v0

    .line 564
    :catch_d
    move-exception v2

    .line 565
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_c
.end method

.method public static getGenre()Ljava/lang/String;
    .registers 3

    .prologue
    .line 688
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 689
    const/4 v1, 0x0

    .line 697
    .local v1, "genre":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 691
    .end local v1    # "genre":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 693
    .restart local v1    # "genre":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getGenre()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 694
    :catch_e
    move-exception v0

    .line 695
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getKey()Ljava/lang/String;
    .registers 2

    .prologue
    .line 255
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 257
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->getKeyWord()Ljava/lang/String;
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result-object v1

    .line 262
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return-object v1

    .line 258
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 259
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 262
    :cond_f
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public static getListItemCount()I
    .registers 3

    .prologue
    .line 220
    const/4 v0, 0x0

    .line 221
    .local v0, "count":I
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v2, :cond_b

    .line 223
    :try_start_5
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getListItemCount()I
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_c

    move-result v0

    .line 228
    :cond_b
    :goto_b
    return v0

    .line 224
    :catch_c
    move-exception v1

    .line 225
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_b
.end method

.method public static getListPosition()I
    .registers 3

    .prologue
    .line 232
    const/4 v1, -0x1

    .line 233
    .local v1, "position":I
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v2, :cond_b

    .line 235
    :try_start_5
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getListPosition()I
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_c

    move-result v1

    .line 240
    :cond_b
    :goto_b
    return v1

    .line 236
    :catch_c
    move-exception v0

    .line 237
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_b
.end method

.method public static getListType()I
    .registers 2

    .prologue
    .line 244
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 246
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->getListType()I
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result v1

    .line 251
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return v1

    .line 247
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 248
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 251
    :cond_f
    const/4 v1, -0x1

    goto :goto_a
.end method

.method public static getMediaType()I
    .registers 3

    .prologue
    .line 584
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 585
    const/4 v1, 0x0

    .line 593
    .local v1, "type":I
    :goto_5
    return v1

    .line 587
    .end local v1    # "type":I
    :cond_6
    const/4 v1, 0x0

    .line 589
    .restart local v1    # "type":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getMediaType()I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v1

    goto :goto_5

    .line 590
    :catch_e
    move-exception v0

    .line 591
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getMimeType()Ljava/lang/String;
    .registers 3

    .prologue
    .line 597
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 598
    const/4 v1, 0x0

    .line 606
    .local v1, "mime":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 600
    .end local v1    # "mime":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 602
    .restart local v1    # "mime":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getMimeType()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 603
    :catch_e
    move-exception v0

    .line 604
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getNextUri()Ljava/lang/String;
    .registers 3

    .prologue
    .line 517
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 518
    const/4 v1, 0x0

    .line 526
    .local v1, "uri":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 520
    .end local v1    # "uri":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 522
    .restart local v1    # "uri":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getNextUri()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 523
    :catch_e
    move-exception v0

    .line 524
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getPlaySpeed()F
    .registers 3

    .prologue
    .line 194
    const/high16 v1, 0x3f800000    # 1.0f

    .line 195
    .local v1, "playSpeed":F
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v2, :cond_c

    .line 197
    :try_start_6
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getPlaySpeed()F
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_d

    move-result v1

    .line 202
    :cond_c
    :goto_c
    return v1

    .line 198
    :catch_d
    move-exception v0

    .line 199
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_c
.end method

.method public static getPosition()J
    .registers 4

    .prologue
    .line 530
    const-wide/16 v1, -0x1

    .line 532
    .local v1, "position":J
    :try_start_2
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v3, :cond_c

    .line 533
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->position()J
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_b} :catch_d

    move-result-wide v1

    .line 538
    :cond_c
    :goto_c
    return-wide v1

    .line 535
    :catch_d
    move-exception v0

    .line 536
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_c
.end method

.method public static getPreferencesFloat(Ljava/lang/String;F)F
    .registers 4
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # F

    .prologue
    .line 835
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 843
    .end local p1    # "value":F
    :goto_4
    return p1

    .line 839
    .restart local p1    # "value":F
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->getPreferencesFloat(Ljava/lang/String;F)F
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_c

    move-result p1

    goto :goto_4

    .line 840
    :catch_c
    move-exception v0

    .line 841
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static getPrevUri()Ljava/lang/String;
    .registers 3

    .prologue
    .line 504
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 505
    const/4 v1, 0x0

    .line 513
    .local v1, "uri":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 507
    .end local v1    # "uri":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 509
    .restart local v1    # "uri":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getPrevUri()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 510
    :catch_e
    move-exception v0

    .line 511
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getRepeat()I
    .registers 3

    .prologue
    .line 727
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 728
    const/4 v1, 0x0

    .line 737
    .local v1, "repeat":I
    :goto_5
    return v1

    .line 731
    .end local v1    # "repeat":I
    :cond_6
    const/4 v1, 0x0

    .line 733
    .restart local v1    # "repeat":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getRepeat()I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v1

    goto :goto_5

    .line 734
    :catch_e
    move-exception v0

    .line 735
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getSamplingRate()I
    .registers 3

    .prologue
    .line 623
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 624
    const/4 v1, -0x1

    .line 632
    .local v1, "sample":I
    :goto_5
    return v1

    .line 626
    .end local v1    # "sample":I
    :cond_6
    const/4 v1, -0x1

    .line 628
    .restart local v1    # "sample":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getSamplingRate()I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v1

    goto :goto_5

    .line 629
    :catch_e
    move-exception v0

    .line 630
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getShuffle()I
    .registers 3

    .prologue
    .line 741
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 742
    const/4 v1, 0x0

    .line 751
    .local v1, "shuffle":I
    :goto_5
    return v1

    .line 745
    .end local v1    # "shuffle":I
    :cond_6
    const/4 v1, 0x0

    .line 747
    .restart local v1    # "shuffle":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getShuffle()I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v1

    goto :goto_5

    .line 748
    :catch_e
    move-exception v0

    .line 749
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static getTitle()Ljava/lang/String;
    .registers 3

    .prologue
    .line 636
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 637
    const/4 v1, 0x0

    .line 645
    .local v1, "name":Ljava/lang/String;
    :goto_5
    return-object v1

    .line 639
    .end local v1    # "name":Ljava/lang/String;
    :cond_6
    const/4 v1, 0x0

    .line 641
    .restart local v1    # "name":Ljava/lang/String;
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2}, Lcom/samsung/musicplus/service/IPlayerService;->getTitleName()Ljava/lang/String;
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-object v1

    goto :goto_5

    .line 642
    :catch_e
    move-exception v0

    .line 643
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static isAudioShockWarningEnabled()Z
    .registers 2

    .prologue
    .line 847
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 849
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isAudioShockWarningEnabled()Z
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result v1

    .line 854
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return v1

    .line 850
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 851
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 854
    :cond_f
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public static isBtConnected()Z
    .registers 2

    .prologue
    .line 311
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 313
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isBtConnected()Z
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result v1

    .line 318
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return v1

    .line 314
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 315
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 318
    :cond_f
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public static isConnectingWfd()Z
    .registers 2

    .prologue
    .line 300
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 302
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isConnectingWfd()Z
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result v1

    .line 307
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return v1

    .line 303
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 304
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 307
    :cond_f
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public static isLocalTrack()Z
    .registers 2

    .prologue
    .line 266
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 268
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isLocalTrack()Z
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result v1

    .line 274
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return v1

    .line 269
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 270
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 274
    :cond_f
    const/4 v1, 0x1

    goto :goto_a
.end method

.method public static isPlaying()Z
    .registers 2

    .prologue
    .line 278
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 280
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isPlaying()Z
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result v1

    .line 285
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return v1

    .line 281
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 282
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 285
    :cond_f
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public static isPlayingAudioId(J)Z
    .registers 7
    .param p0, "id"    # J

    .prologue
    const/4 v2, 0x0

    .line 335
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v3, :cond_6

    .line 344
    :goto_5
    return v2

    .line 338
    :cond_6
    const/4 v1, 0x0

    .line 340
    .local v1, "isSame":Z
    :try_start_7
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->getAudioId()J
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_16

    move-result-wide v3

    cmp-long v3, v3, p0

    if-nez v3, :cond_14

    const/4 v1, 0x1

    :goto_12
    move v2, v1

    .line 344
    goto :goto_5

    :cond_14
    move v1, v2

    .line 340
    goto :goto_12

    .line 341
    :catch_16
    move-exception v0

    .line 342
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_12
.end method

.method public static isPreparing()Z
    .registers 2

    .prologue
    .line 289
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_f

    .line 291
    :try_start_4
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isPreparing()Z
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_b

    move-result v1

    .line 296
    .local v0, "e":Landroid/os/RemoteException;
    :goto_a
    return v1

    .line 292
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_b
    move-exception v0

    .line 293
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 296
    :cond_f
    const/4 v1, 0x0

    goto :goto_a
.end method

.method public static isSameSong(IJ)Z
    .registers 8
    .param p0, "list"    # I
    .param p1, "id"    # J

    .prologue
    const/4 v2, 0x0

    .line 322
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v3, :cond_6

    .line 331
    :goto_5
    return v2

    .line 325
    :cond_6
    const/4 v1, 0x0

    .line 327
    .local v1, "isSame":Z
    :try_start_7
    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->getAudioId()J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-nez v3, :cond_1c

    sget-object v3, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v3}, Lcom/samsung/musicplus/service/IPlayerService;->getListType()I
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_16} :catch_1e

    move-result v3

    if-ne v3, p0, :cond_1c

    const/4 v1, 0x1

    :goto_1a
    move v2, v1

    .line 331
    goto :goto_5

    :cond_1c
    move v1, v2

    .line 327
    goto :goto_1a

    .line 328
    :catch_1e
    move-exception v0

    .line 329
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1a
.end method

.method public static killMusicProcess()V
    .registers 2

    .prologue
    .line 779
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 788
    .local v0, "e":Landroid/os/RemoteException;
    :goto_4
    return-void

    .line 782
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_5
    invoke-static {}, Lcom/samsung/musicplus/util/AlbumArtLoader;->getAlbumArtLoader()Lcom/samsung/musicplus/util/IAlbumArtLoader;

    move-result-object v1

    invoke-interface {v1}, Lcom/samsung/musicplus/util/IAlbumArtLoader;->quit()V

    .line 784
    :try_start_c
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->stopMusicPackage()V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_12

    goto :goto_4

    .line 785
    :catch_12
    move-exception v0

    .line 786
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static openList(Landroid/content/Context;ILjava/lang/String;[JI)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "listType"    # I
    .param p2, "keyWord"    # Ljava/lang/String;
    .param p3, "list"    # [J
    .param p4, "position"    # I

    .prologue
    .line 134
    sget-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v0, :cond_6

    .line 135
    const/4 v0, 0x0

    .line 152
    :goto_5
    return v0

    .line 140
    :cond_6
    new-instance v0, Lcom/samsung/musicplus/util/ServiceUtils$1;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/samsung/musicplus/util/ServiceUtils$1;-><init>(ILjava/lang/String;[JI)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 152
    const/4 v0, 0x1

    goto :goto_5
.end method

.method public static play()V
    .registers 2

    .prologue
    .line 363
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 373
    .local v0, "e":Landroid/os/RemoteException;
    :cond_4
    :goto_4
    return-void

    .line 367
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_4

    .line 368
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->play()V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_4

    .line 370
    :catch_13
    move-exception v0

    .line 371
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static playNext()V
    .registers 1

    .prologue
    .line 376
    sget-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v0, :cond_5

    .line 392
    :goto_4
    return-void

    .line 380
    :cond_5
    new-instance v0, Lcom/samsung/musicplus/util/ServiceUtils$2;

    invoke-direct {v0}, Lcom/samsung/musicplus/util/ServiceUtils$2;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_4
.end method

.method public static playPrev(Z)V
    .registers 2
    .param p0, "force"    # Z

    .prologue
    .line 395
    sget-object v0, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v0, :cond_5

    .line 411
    :goto_4
    return-void

    .line 399
    :cond_5
    new-instance v0, Lcom/samsung/musicplus/util/ServiceUtils$3;

    invoke-direct {v0, p0}, Lcom/samsung/musicplus/util/ServiceUtils$3;-><init>(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_4
.end method

.method public static removeTrack(J)I
    .registers 5
    .param p0, "id"    # J

    .prologue
    .line 449
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 450
    const/4 v1, 0x0

    .line 458
    :goto_5
    return v1

    .line 452
    :cond_6
    const/4 v1, 0x0

    .line 454
    .local v1, "numremoved":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->removeTrack(J)I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v1

    goto :goto_5

    .line 455
    :catch_e
    move-exception v0

    .line 456
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static removeTracks([J)I
    .registers 4
    .param p0, "ids"    # [J

    .prologue
    .line 462
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v2, :cond_6

    .line 463
    const/4 v1, 0x0

    .line 471
    :goto_5
    return v1

    .line 465
    :cond_6
    const/4 v1, 0x0

    .line 467
    .local v1, "numremoved":I
    :try_start_7
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v2, p0}, Lcom/samsung/musicplus/service/IPlayerService;->removeTracksAudioIds([J)I
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result v1

    goto :goto_5

    .line 468
    :catch_e
    move-exception v0

    .line 469
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_5
.end method

.method public static reorderQueue(ILjava/lang/String;[JI)V
    .registers 6
    .param p0, "listType"    # I
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "list"    # [J
    .param p3, "position"    # I

    .prologue
    .line 437
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 445
    :goto_4
    return-void

    .line 441
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1, p2, p3}, Lcom/samsung/musicplus/service/IPlayerService;->reorderQueue(ILjava/lang/String;[JI)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 442
    :catch_b
    move-exception v0

    .line 443
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static savePreferencesBoolean(Ljava/lang/String;Z)V
    .registers 4
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # Z

    .prologue
    .line 813
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 821
    :goto_4
    return-void

    .line 817
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->savePreferencesBoolean(Ljava/lang/String;Z)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 818
    :catch_b
    move-exception v0

    .line 819
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static savePreferencesFloat(Ljava/lang/String;F)V
    .registers 4
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # F

    .prologue
    .line 802
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 810
    :goto_4
    return-void

    .line 806
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->savePreferencesFloat(Ljava/lang/String;F)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 807
    :catch_b
    move-exception v0

    .line 808
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static savePreferencesInt(Ljava/lang/String;I)V
    .registers 4
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # I

    .prologue
    .line 791
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 799
    :goto_4
    return-void

    .line 795
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->savePreferencesInt(Ljava/lang/String;I)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 796
    :catch_b
    move-exception v0

    .line 797
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static savePreferencesString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .prologue
    .line 824
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 832
    :goto_4
    return-void

    .line 828
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->savePreferencesString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 829
    :catch_b
    move-exception v0

    .line 830
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static seek(J)J
    .registers 4
    .param p0, "position"    # J

    .prologue
    .line 414
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_7

    .line 415
    const-wide/16 p0, 0x0

    .line 422
    :goto_6
    return-wide p0

    .line 418
    :cond_7
    :try_start_7
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->seek(J)J
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_e

    move-result-wide p0

    goto :goto_6

    .line 419
    :catch_e
    move-exception v0

    .line 420
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_6
.end method

.method public static setPlaySpeed(F)V
    .registers 3
    .param p0, "playSpeed"    # F

    .prologue
    .line 181
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 191
    :goto_4
    return-void

    .line 185
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0}, Lcom/samsung/musicplus/service/IPlayerService;->setPlaySpeed(F)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_a} :catch_10

    goto :goto_4

    .line 186
    :catch_b
    move-exception v0

    .line 187
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4

    .line 188
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_10
    move-exception v0

    .line 189
    .local v0, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static setQueuePosition(IZ)V
    .registers 4
    .param p0, "index"    # I
    .param p1, "play"    # Z

    .prologue
    .line 156
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 164
    :goto_4
    return-void

    .line 160
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1, p0, p1}, Lcom/samsung/musicplus/service/IPlayerService;->setQueuePosition(IZ)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 161
    :catch_b
    move-exception v0

    .line 162
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static togglePlay()V
    .registers 2

    .prologue
    .line 348
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 360
    .local v0, "e":Landroid/os/RemoteException;
    :goto_4
    return-void

    .line 352
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 353
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->pause()V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_12} :catch_13

    goto :goto_4

    .line 357
    :catch_13
    move-exception v0

    .line 358
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4

    .line 355
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_18
    :try_start_18
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->play()V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1d} :catch_13

    goto :goto_4
.end method

.method public static toggleRepeat()V
    .registers 2

    .prologue
    .line 755
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 764
    .local v0, "e":Landroid/os/RemoteException;
    :goto_4
    return-void

    .line 760
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->toggleRepeat()V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 761
    :catch_b
    move-exception v0

    .line 762
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static toggleShuffle()V
    .registers 2

    .prologue
    .line 767
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    if-nez v1, :cond_5

    .line 776
    .local v0, "e":Landroid/os/RemoteException;
    :goto_4
    return-void

    .line 772
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_5
    :try_start_5
    sget-object v1, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    invoke-interface {v1}, Lcom/samsung/musicplus/service/IPlayerService;->toggleShuffle()V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_4

    .line 773
    :catch_b
    move-exception v0

    .line 774
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4
.end method

.method public static unbindFromService(Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;)V
    .registers 5
    .param p0, "token"    # Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;

    .prologue
    .line 70
    if-nez p0, :cond_a

    .line 71
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    const-string v3, " Trying to unbind with null token"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    :cond_9
    :goto_9
    return-void

    .line 74
    :cond_a
    iget-object v0, p0, Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;->mWrappedContext:Landroid/content/ContextWrapper;

    .line 75
    .local v0, "cw":Landroid/content/ContextWrapper;
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sConnectionMap:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/musicplus/util/ServiceUtils$ServiceBinder;

    .line 76
    .local v1, "sb":Lcom/samsung/musicplus/util/ServiceUtils$ServiceBinder;
    if-nez v1, :cond_1e

    .line 77
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    const-string v3, " Trying to unbind for unknown Context"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 80
    :cond_1e
    invoke-virtual {v0, v1}, Landroid/content/ContextWrapper;->unbindService(Landroid/content/ServiceConnection;)V

    .line 81
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sConnectionMap:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 84
    const/4 v2, 0x0

    sput-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->sService:Lcom/samsung/musicplus/service/IPlayerService;

    .line 85
    sget-object v2, Lcom/samsung/musicplus/util/ServiceUtils;->CLASSNAME:Ljava/lang/String;

    const-string v3, " unbindFromService sService = null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9
.end method
