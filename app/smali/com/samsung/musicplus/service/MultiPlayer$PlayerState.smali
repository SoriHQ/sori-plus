.class interface abstract Lcom/samsung/musicplus/service/MultiPlayer$PlayerState;
.super Ljava/lang/Object;
.source "MultiPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/MultiPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "PlayerState"
.end annotation


# static fields
.field public static final GOING_TO_IDLE:I = 0x2

.field public static final IDLE:I = 0x1

.field public static final PREPARED:I = 0x5

.field public static final PREPARING:I = 0x4

.field public static final WAIT_DRM_ACTION:I = 0x3
