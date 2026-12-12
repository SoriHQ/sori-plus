.class Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$4;
.super Ljava/lang/Object;
.source "MusicSelectListTabActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->onTabChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)V
    .registers 2

    .prologue
    .line 289
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$4;->this$0:Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 293
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$4;->this$0:Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->access$100(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabContentView()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/View;->requestFocus(I)Z

    .line 294
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$4;->this$0:Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->access$200(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;Z)V

    .line 295
    return-void
.end method
