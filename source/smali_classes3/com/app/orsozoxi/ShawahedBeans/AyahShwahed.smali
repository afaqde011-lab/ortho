.class public Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;
.super Ljava/lang/Object;
.source "AyahShwahed.java"


# instance fields
.field private as7a7Id:I

.field private ayahId:I

.field private safrId:I

.field private shwahed:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/Shahed;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAs7a7Id()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->as7a7Id:I

    return v0
.end method

.method public getAyahId()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->ayahId:I

    return v0
.end method

.method public getSafrId()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->safrId:I

    return v0
.end method

.method public getShwahed()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/Shahed;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->shwahed:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setAs7a7Id(I)V
    .locals 0

    .line 28
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->as7a7Id:I

    return-void
.end method

.method public setAyahId(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->ayahId:I

    return-void
.end method

.method public setSafrId(I)V
    .locals 0

    .line 20
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->safrId:I

    return-void
.end method

.method public setShwahed(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/Shahed;",
            ">;)V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->shwahed:Ljava/util/ArrayList;

    return-void
.end method
