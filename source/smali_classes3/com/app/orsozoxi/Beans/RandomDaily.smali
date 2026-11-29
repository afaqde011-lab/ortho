.class public Lcom/app/orsozoxi/Beans/RandomDaily;
.super Ljava/lang/Object;
.source "RandomDaily.java"


# instance fields
.field private hours:I

.field private minutes:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getHours()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/app/orsozoxi/Beans/RandomDaily;->hours:I

    return v0
.end method

.method public getMinutes()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/app/orsozoxi/Beans/RandomDaily;->minutes:I

    return v0
.end method

.method public setHours(I)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/app/orsozoxi/Beans/RandomDaily;->hours:I

    return-void
.end method

.method public setMinutes(I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/app/orsozoxi/Beans/RandomDaily;->minutes:I

    return-void
.end method
