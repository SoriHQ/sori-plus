.class Lcom/samsung/musicplus/widget/database/MusicCursor$1;
.super Landroid/database/DataSetObserver;
.source "MusicCursor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/database/MusicCursor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/widget/database/MusicCursor;)V
    .registers 2

    .prologue
    .line 61
    iput-object p1, p0, Lcom/samsung/musicplus/widget/database/MusicCursor$1;->this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 70
    iget-object v0, p0, Lcom/samsung/musicplus/widget/database/MusicCursor$1;->this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/database/MusicCursor;->access$002(Lcom/samsung/musicplus/widget/database/MusicCursor;I)I

    .line 71
    iget-object v0, p0, Lcom/samsung/musicplus/widget/database/MusicCursor$1;->this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/widget/database/MusicCursor;->access$102(Lcom/samsung/musicplus/widget/database/MusicCursor;Z)Z

    .line 72
    iget-object v0, p0, Lcom/samsung/musicplus/widget/database/MusicCursor$1;->this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/widget/database/MusicCursor;->access$202(Lcom/samsung/musicplus/widget/database/MusicCursor;Z)Z

    .line 73
    return-void
.end method

.method public onInvalidated()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 80
    iget-object v0, p0, Lcom/samsung/musicplus/widget/database/MusicCursor$1;->this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/widget/database/MusicCursor;->access$302(Lcom/samsung/musicplus/widget/database/MusicCursor;I)I

    .line 81
    iget-object v0, p0, Lcom/samsung/musicplus/widget/database/MusicCursor$1;->this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/widget/database/MusicCursor;->access$102(Lcom/samsung/musicplus/widget/database/MusicCursor;Z)Z

    .line 82
    iget-object v0, p0, Lcom/samsung/musicplus/widget/database/MusicCursor$1;->this$0:Lcom/samsung/musicplus/widget/database/MusicCursor;

    invoke-static {v0, v2}, Lcom/samsung/musicplus/widget/database/MusicCursor;->access$202(Lcom/samsung/musicplus/widget/database/MusicCursor;Z)Z

    .line 83
    return-void
.end method
