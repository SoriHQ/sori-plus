.class final Lcom/samsung/musicplus/util/logging/FeatureLogger$1;
.super Ljava/lang/Object;
.source "FeatureLogger.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/musicplus/util/logging/FeatureLogger;->insertLog(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$feature:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 43
    iput-object p1, p0, Lcom/samsung/musicplus/util/logging/FeatureLogger$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/musicplus/util/logging/FeatureLogger$1;->val$feature:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 48
    iget-object v0, p0, Lcom/samsung/musicplus/util/logging/FeatureLogger$1;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/musicplus/util/logging/FeatureLogger$1;->val$feature:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/samsung/musicplus/util/logging/FeatureLogger;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 49
    return-void
.end method
