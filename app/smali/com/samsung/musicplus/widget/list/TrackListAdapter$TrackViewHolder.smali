.class public Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;
.super Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
.source "TrackListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/list/TrackListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "TrackViewHolder"
.end annotation


# instance fields
.field public animation:Landroid/widget/ImageView;

.field public duration:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/samsung/musicplus/widget/list/TrackListAdapter;

.field protected uhqTag:Landroid/widget/ImageView;


# direct methods
.method protected constructor <init>(Lcom/samsung/musicplus/widget/list/TrackListAdapter;)V
    .registers 2

    .prologue
    .line 31
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/TrackListAdapter$TrackViewHolder;->this$0:Lcom/samsung/musicplus/widget/list/TrackListAdapter;

    invoke-direct {p0, p1}, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;-><init>(Lcom/samsung/musicplus/widget/list/CommonListAdapter;)V

    return-void
.end method
