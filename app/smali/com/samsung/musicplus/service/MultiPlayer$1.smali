.class Lcom/samsung/musicplus/service/MultiPlayer$1;
.super Landroid/os/Handler;
.source "MultiPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/MultiPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/service/MultiPlayer;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/service/MultiPlayer;)V
    .registers 2

    .prologue
    .line 200
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer$1;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 10
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 203
    const-string v0, "MusicPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mPrepareHandler handleMessage : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_46

    .line 220
    :goto_1f
    return-void

    .line 208
    :pswitch_20
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$1;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/service/MultiPlayer;->access$000(Lcom/samsung/musicplus/service/MultiPlayer;Z)V

    .line 209
    iget-object v6, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;

    .line 210
    .local v6, "info":Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$1;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    iget-object v1, v6, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;->uri:Landroid/net/Uri;

    iget-object v2, v6, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;->path:Ljava/lang/String;

    iget-object v3, p0, Lcom/samsung/musicplus/service/MultiPlayer$1;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v3}, Lcom/samsung/musicplus/service/MultiPlayer;->access$100(Lcom/samsung/musicplus/service/MultiPlayer;)Z

    move-result v3

    iget-wide v4, v6, Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;->seekPosition:J

    invoke-static/range {v0 .. v5}, Lcom/samsung/musicplus/service/MultiPlayer;->access$200(Lcom/samsung/musicplus/service/MultiPlayer;Landroid/net/Uri;Ljava/lang/String;ZJ)Z

    goto :goto_1f

    .line 213
    .end local v6    # "info":Lcom/samsung/musicplus/service/MultiPlayer$DataInfo;
    :pswitch_3c
    iget-object v7, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Landroid/net/Uri;

    .line 214
    .local v7, "uri":Landroid/net/Uri;
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$1;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v0, v7}, Lcom/samsung/musicplus/service/MultiPlayer;->access$300(Lcom/samsung/musicplus/service/MultiPlayer;Landroid/net/Uri;)V

    goto :goto_1f

    .line 204
    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_20
        :pswitch_3c
    .end packed-switch
.end method
