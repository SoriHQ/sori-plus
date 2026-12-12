.class public Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;
.super Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
.source "TrackListNumberAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/contents/TrackListNumberAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "TrackNumberViewHolder"
.end annotation


# instance fields
.field public number:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/samsung/musicplus/contents/TrackListNumberAdapter;


# direct methods
.method protected constructor <init>(Lcom/samsung/musicplus/contents/TrackListNumberAdapter;)V
    .registers 2

    .prologue
    .line 15
    iput-object p1, p0, Lcom/samsung/musicplus/contents/TrackListNumberAdapter$TrackNumberViewHolder;->this$0:Lcom/samsung/musicplus/contents/TrackListNumberAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/TrackListAdapter;)V

    return-void
.end method
