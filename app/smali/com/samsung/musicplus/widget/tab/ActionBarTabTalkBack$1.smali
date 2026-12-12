.class Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack$1;
.super Ljava/lang/Object;
.source "ActionBarTabTalkBack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;-><init>(Landroid/content/Context;Landroid/app/ActionBar;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;)V
    .registers 2

    .prologue
    .line 20
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack$1;->this$0:Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 24
    iget-object v0, p0, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack$1;->this$0:Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;

    invoke-static {v0}, Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;->access$000(Lcom/samsung/musicplus/widget/tab/ActionBarTabTalkBack;)V

    .line 25
    return-void
.end method
