.class public Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "CommonListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/widget/list/CommonListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field public checkbox:Landroid/widget/CheckBox;

.field public customDivider:Landroid/widget/RelativeLayout;

.field public text1:Landroid/widget/TextView;

.field public text2:Landroid/widget/TextView;

.field public text3:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/samsung/musicplus/widget/list/CommonListAdapter;

.field public thumbnail:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Lcom/samsung/musicplus/widget/list/CommonListAdapter;)V
    .registers 2

    .prologue
    .line 41
    iput-object p1, p0, Lcom/samsung/musicplus/widget/list/CommonListAdapter$ViewHolder;->this$0:Lcom/samsung/musicplus/widget/list/CommonListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
