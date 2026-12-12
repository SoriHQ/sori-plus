.class public Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;
.super Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
.source "TrackListProgressAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/TrackListProgressAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "TrackProgressViewHolder"
.end annotation


# instance fields
.field public progress:Landroid/widget/ProgressBar;

.field final synthetic this$0:Lcom/samsung/musicplus/contents/TrackListProgressAdapter;


# direct methods
.method protected constructor <init>(Lcom/samsung/musicplus/contents/TrackListProgressAdapter;)V
    .registers 2

    .prologue
    .line 15
    iput-object p1, p0, Lcom/samsung/musicplus/contents/TrackListProgressAdapter$TrackProgressViewHolder;->this$0:Lcom/samsung/musicplus/contents/TrackListProgressAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/TrackListAdapter;)V

    return-void
.end method
