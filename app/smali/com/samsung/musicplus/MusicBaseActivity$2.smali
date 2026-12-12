.class Lcom/samsung/musicplus/MusicBaseActivity$2;
.super Ljava/lang/Object;
.source "MusicBaseActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/MusicBaseActivity;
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
    .line 357
    iput-object p1, p0, Lcom/samsung/musicplus/MusicBaseActivity$2;->this$0:Lcom/samsung/musicplus/MusicBaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 363
    const-string v0, "MusicUi"

    const-string v1, "AS: Back key pressed and AVPlayer action will be canceled"

    invoke-static {v0, v1}, Lcom/samsung/library/music/iLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    return-void
.end method
