.class Lcom/samsung/musicplus/player/SetAsActivity$1;
.super Ljava/lang/Object;
.source "SetAsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/player/SetAsActivity;->setCustomCancelDone()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/player/SetAsActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/player/SetAsActivity;)V
    .registers 2

    .prologue
    .line 232
    iput-object p1, p0, Lcom/samsung/musicplus/player/SetAsActivity$1;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 236
    iget-object v0, p0, Lcom/samsung/musicplus/player/SetAsActivity$1;->this$0:Lcom/samsung/musicplus/player/SetAsActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/player/SetAsActivity;->access$000(Lcom/samsung/musicplus/player/SetAsActivity;)V

    .line 237
    return-void
.end method
