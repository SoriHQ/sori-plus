.class Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;
.super Ljava/lang/Object;
.source "GalleryLayoutBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->doPerformanceTest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

.field final synthetic val$res:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 870
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iput-object p2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;->val$res:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 873
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;->this$0:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;

    iget-object v2, v2, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase;->mParent:Lcom/samsung/musicplus/glwidget/layout/GLHolder;

    invoke-virtual {v2}, Lcom/samsung/musicplus/glwidget/layout/GLHolder;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 874
    .local v0, "ad":Landroid/app/AlertDialog;
    iget-object v1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;->val$res:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 875
    const/4 v1, -0x1

    const-string v2, "OK"

    new-instance v3, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3$1;

    invoke-direct {v3, p0}, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3$1;-><init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 882
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 883
    return-void
.end method
