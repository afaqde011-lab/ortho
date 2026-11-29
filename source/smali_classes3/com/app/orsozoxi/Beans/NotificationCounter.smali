.class public Lcom/app/orsozoxi/Beans/NotificationCounter;
.super Ljava/lang/Object;
.source "NotificationCounter.java"


# instance fields
.field private count:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/app/orsozoxi/Beans/NotificationCounter;->count:I

    return v0
.end method

.method public setCount(I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/app/orsozoxi/Beans/NotificationCounter;->count:I

    return-void
.end method
