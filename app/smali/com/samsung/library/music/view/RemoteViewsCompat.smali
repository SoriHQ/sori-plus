.class public Lcom/samsung/library/music/view/RemoteViewsCompat;
.super Ljava/lang/Object;
.source "RemoteViewsCompat.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setLaunchPendingIntent(Landroid/widget/RemoteViews;ILandroid/app/PendingIntent;)V
    .registers 3
    .param p0, "views"    # Landroid/widget/RemoteViews;
    .param p1, "viewId"    # I
    .param p2, "i"    # Landroid/app/PendingIntent;

    .prologue
    .line 55
    invoke-static {p0, p1, p2}, Lcom/sori/shim/S;->RemoteViews_setLaunchPendingIntent(Landroid/widget/RemoteViews;ILandroid/app/PendingIntent;)V

    .line 56
    return-void
.end method

.method public static setOnLongClickPendingIntent(Landroid/widget/RemoteViews;Landroid/os/IBinder;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 5
    .param p0, "views"    # Landroid/widget/RemoteViews;
    .param p1, "binder"    # Landroid/os/IBinder;
    .param p2, "viewId"    # I
    .param p3, "down"    # Landroid/app/PendingIntent;
    .param p4, "up"    # Landroid/app/PendingIntent;

    .prologue
    .line 40
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sori/shim/S;->RemoteViews_setOnLongClickPendingIntent(Landroid/widget/RemoteViews;Landroid/os/IBinder;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    .line 41
    return-void
.end method
