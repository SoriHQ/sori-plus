.class public Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo$DummyTabFactory;
.super Ljava/lang/Object;
.source "MusicTabManager.java"

# interfaces
.implements Landroid/widget/TabHost$TabContentFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DummyTabFactory"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo$DummyTabFactory;->mContext:Landroid/content/Context;

    .line 98
    return-void
.end method


# virtual methods
.method public createTabContent(Ljava/lang/String;)Landroid/view/View;
    .registers 5
    .param p1, "tag"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 102
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/samsung/musicplus/widget/tab/MusicTabManager$TabInfo$DummyTabFactory;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 103
    .local v0, "v":Landroid/view/View;
    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumWidth(I)V

    .line 104
    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    .line 105
    return-object v0
.end method
