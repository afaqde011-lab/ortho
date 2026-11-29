.class public Lcom/app/orsozoxi/ShawahedBeans/Shahed;
.super Ljava/lang/Object;
.source "Shahed.java"


# instance fields
.field private as7a7Id:I

.field private ayat:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private fillShahed:Ljava/lang/String;

.field private safrId:I

.field private status:I

.field private word:Ljava/lang/String;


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

    .line 36
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->as7a7Id:I

    return v0
.end method

.method public getAyat()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->ayat:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getFillShahed()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->fillShahed:Ljava/lang/String;

    return-object v0
.end method

.method public getSafrId()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->safrId:I

    return v0
.end method

.method public getStatus()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->status:I

    return v0
.end method

.method public getWord()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->word:Ljava/lang/String;

    return-object v0
.end method

.method public setAs7a7Id(I)V
    .locals 0

    .line 40
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->as7a7Id:I

    return-void
.end method

.method public setAyat(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->ayat:Ljava/util/ArrayList;

    return-void
.end method

.method public setFillShahed(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->fillShahed:Ljava/lang/String;

    return-void
.end method

.method public setSafrId(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->safrId:I

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 56
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->status:I

    return-void
.end method

.method public setWord(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->word:Ljava/lang/String;

    return-void
.end method
