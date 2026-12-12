.class Lcom/samsung/musicplus/service/MultiPlayer$3;
.super Ljava/lang/Object;
.source "MultiPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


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
    .line 231
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer$3;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInfo(Landroid/media/MediaPlayer;II)Z
    .registers 6
    .param p1, "mp"    # Landroid/media/MediaPlayer;
    .param p2, "what"    # I
    .param p3, "extra"    # I

    .prologue
    const/4 v0, 0x1

    .line 235
    packed-switch p2, :pswitch_data_12

    .line 245
    const/4 v0, 0x0

    :goto_5
    return v0

    .line 237
    :pswitch_6
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer$3;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v1}, Lcom/samsung/musicplus/service/MultiPlayer;->access$500(Lcom/samsung/musicplus/service/MultiPlayer;)V

    goto :goto_5

    .line 240
    :pswitch_c
    iget-object v1, p0, Lcom/samsung/musicplus/service/MultiPlayer$3;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v1}, Lcom/samsung/musicplus/service/MultiPlayer;->access$600(Lcom/samsung/musicplus/service/MultiPlayer;)V

    goto :goto_5

    .line 235
    :pswitch_data_12
    .packed-switch 0x2bd
        :pswitch_6
        :pswitch_c
    .end packed-switch
.end method
