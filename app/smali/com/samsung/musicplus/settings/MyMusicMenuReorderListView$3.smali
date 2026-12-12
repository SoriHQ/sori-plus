.class Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$3;
.super Ljava/lang/Object;
.source "MyMusicMenuReorderListView.java"

# interfaces
.implements Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$RemoveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;)V
    .registers 2

    .prologue
    .line 566
    iput-object p1, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$3;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public remove(I)V
    .registers 3
    .param p1, "from"    # I

    .prologue
    .line 569
    iget-object v0, p0, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView$3;->this$0:Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;

    invoke-virtual {v0, p1}, Lcom/samsung/musicplus/settings/MyMusicMenuReorderListView;->removePlaylistItem(I)V

    .line 570
    return-void
.end method
