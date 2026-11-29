.class public Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;
.super Ljava/lang/Object;
.source "As7a7WithShwahed.java"


# instance fields
.field private as7a7Id:I

.field private ayat:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;",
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

    .line 20
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->as7a7Id:I

    return v0
.end method

.method public getAyat()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;",
            ">;"
        }
    .end annotation

    .line 12
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->ayat:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setAs7a7Id(I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->as7a7Id:I

    return-void
.end method

.method public setAyat(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;",
            ">;)V"
        }
    .end annotation

    .line 16
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->ayat:Ljava/util/ArrayList;

    return-void
.end method
