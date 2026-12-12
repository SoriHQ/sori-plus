.class public Lcom/samsung/library/music/view/NotificationCompat;
.super Ljava/lang/Object;
.source "NotificationCompat.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setMusicTwNotificationId(Landroid/app/Notification;)V
    .registers 2
    .param p0, "notification"    # Landroid/app/Notification;

    .prologue
    .line 33
    const/4 v0, 0x2

    invoke-static {v0, p0}, Lcom/sori/shim/S;->Notification_put_twQuickPanelEvent(ILandroid/app/Notification;)V

    .line 34
    return-void
.end method
