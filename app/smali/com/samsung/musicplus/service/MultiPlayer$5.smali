.class Lcom/samsung/musicplus/service/MultiPlayer$5;
.super Ljava/lang/Object;
.source "MultiPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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
    .line 271
    iput-object p1, p0, Lcom/samsung/musicplus/service/MultiPlayer$5;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4
    .param p1, "mp"    # Landroid/media/MediaPlayer;

    .prologue
    .line 274
    const-string v0, "MusicPlayer"

    const-string v1, "onCompletion()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    iget-object v0, p0, Lcom/samsung/musicplus/service/MultiPlayer$5;->this$0:Lcom/samsung/musicplus/service/MultiPlayer;

    invoke-static {v0}, Lcom/samsung/musicplus/service/MultiPlayer;->access$1100(Lcom/samsung/musicplus/service/MultiPlayer;)V

    .line 276
    return-void
.end method
