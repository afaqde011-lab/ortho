.class public Lcom/app/orsozoxi/KholgayBeans/CopticDate;
.super Ljava/lang/Object;
.source "CopticDate.java"


# instance fields
.field private day:I

.field private month:I

.field private year:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDay()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->day:I

    return v0
.end method

.method public getMonth()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->month:I

    return v0
.end method

.method public getYear()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->year:I

    return v0
.end method

.method public setDay(I)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->day:I

    return-void
.end method

.method public setMonth(I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->month:I

    return-void
.end method

.method public setYear(I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/app/orsozoxi/KholgayBeans/CopticDate;->year:I

    return-void
.end method
