.class Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$2;
.super Ljava/lang/Object;
.source "MusicSelectListTabActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->setCurrentTab(I)V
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
    .line 153
    iput-object p1, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$2;->this$0:Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 157
    iget-object v0, p0, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity$2;->this$0:Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;

    invoke-static {v0}, Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;->access$100(Lcom/samsung/musicplus/contents/extra/MusicSelectListTabActivity;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTabView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->sendAccessibilityEvent(I)V

    .line 159
    return-void
.end method
