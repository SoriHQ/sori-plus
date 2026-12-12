.class Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$1;
.super Ljava/lang/Object;
.source "ArtistListFragment.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;->newOtherView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;)V
    .registers 2

    .prologue
    .line 280
    iput-object p1, p0, Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter$1;->this$0:Lcom/samsung/musicplus/contents/normal/ArtistListFragment$ArtistListTrackAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 284
    const/4 v0, 0x1

    return v0
.end method
