.class public Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;
.super Ljava/lang/Object;
.source "ServiceUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/util/ServiceUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ServiceToken"
.end annotation


# instance fields
.field mWrappedContext:Landroid/content/ContextWrapper;


# direct methods
.method constructor <init>(Landroid/content/ContextWrapper;)V
    .registers 2
    .param p1, "context"    # Landroid/content/ContextWrapper;

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/samsung/musicplus/util/ServiceUtils$ServiceToken;->mWrappedContext:Landroid/content/ContextWrapper;

    .line 53
    return-void
.end method
