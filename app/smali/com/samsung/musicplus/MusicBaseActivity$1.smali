.class Lcom/samsung/musicplus/MusicBaseActivity$1;
.super Ljava/lang/Object;
.source "MusicBaseActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/MusicBaseActivity;->makeMiniPlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/MusicBaseActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/MusicBaseActivity;)V
    .registers 2

    .prologue
    .line 282
    iput-object p1, p0, Lcom/samsung/musicplus/MusicBaseActivity$1;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 285
    iget-object v0, p0, Lcom/samsung/musicplus/MusicBaseActivity$1;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/util/UiUtils;->launchPlayerActivity(Landroid/app/Activity;)V

    .line 286
    return-void
.end method
