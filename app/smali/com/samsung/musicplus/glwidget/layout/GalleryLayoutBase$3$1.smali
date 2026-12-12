.class Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3$1;
.super Ljava/lang/Object;
.source "GalleryLayoutBase.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;)V
    .registers 2

    .prologue
    .line 876
    iput-object p1, p0, Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3$1;->this$1:Lcom/samsung/musicplus/glwidget/layout/GalleryLayoutBase$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 879
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 880
    return-void
.end method
