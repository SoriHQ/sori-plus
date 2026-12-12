.class Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager$1;
.super Landroid/os/Handler;
.source "ServiceAppWidgetManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;)V
    .registers 2

    .prologue
    .line 33
    iput-object p1, p0, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager$1;->this$0:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 36
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    .line 37
    .local v0, "b":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_10

    .line 38
    iget-object v1, p0, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager$1;->this$0:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;->access$000(Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;)Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->setAlbumArt(Landroid/graphics/Bitmap;)V

    .line 46
    :goto_f
    return-void

    .line 44
    :cond_10
    iget-object v1, p0, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager$1;->this$0:Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;

    invoke-static {v1}, Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;->access$000(Lcom/samsung/musicplus/widget/appwidget/ServiceAppWidgetManager;)Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/android/app/music/appwidget/MusicAppWidgetProvider;->setAlbumArt(Landroid/graphics/Bitmap;)V

    goto :goto_f
.end method
