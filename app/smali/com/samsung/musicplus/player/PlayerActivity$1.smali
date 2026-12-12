.class Lcom/samsung/musicplus/player/PlayerActivity$1;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/PlayerActivity;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/PlayerActivity;)V
    .registers 2

    .prologue
    .line 147
    iput-object p1, p0, Lcom/samsung/musicplus/player/PlayerActivity$1;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 150
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity$1;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/player/PlayerActivity;->access$000(Lcom/samsung/musicplus/player/PlayerActivity;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 151
    iget-object v0, p0, Lcom/samsung/musicplus/player/PlayerActivity$1;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    iget-object v1, p0, Lcom/samsung/musicplus/player/PlayerActivity$1;->this$0:Lcom/samsung/musicplus/player/PlayerActivity;

    invoke-static {v1}, Lcom/samsung/musicplus/player/PlayerActivity;->access$100(Lcom/samsung/musicplus/player/PlayerActivity;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/player/PlayerActivity;->access$200(Lcom/samsung/musicplus/player/PlayerActivity;Landroid/view/View;)V

    .line 153
    :cond_13
    return-void
.end method
