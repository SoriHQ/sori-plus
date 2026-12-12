.class Lcom/samsung/musicplus/dialog/DrmPopupFragment$3;
.super Ljava/lang/Object;
.source "DrmPopupFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/dialog/DrmPopupFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/dialog/DrmPopupFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/dialog/DrmPopupFragment;)V
    .registers 2

    .prologue
    .line 248
    iput-object p1, p0, Lcom/samsung/musicplus/dialog/DrmPopupFragment$3;->this$0:Lcom/samsung/musicplus/dialog/DrmPopupFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 252
    invoke-static {}, Lcom/samsung/musicplus/util/ServiceUtils;->play()V

    .line 253
    return-void
.end method
