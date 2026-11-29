.class public Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;
.super Ljava/lang/Object;
.source "SafrSpecial.java"


# instance fields
.field private safrId:I

.field private special:Ljava/lang/String;

.field private special2:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSafrId()I
    .locals 1

    .line 10
    iget v0, p0, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->safrId:I

    return v0
.end method

.method public getSpecial()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->special:Ljava/lang/String;

    return-object v0
.end method

.method public getSpecial2()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->special2:Ljava/lang/String;

    return-object v0
.end method

.method public setSafrId(I)V
    .locals 0

    .line 13
    iput p1, p0, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->safrId:I

    return-void
.end method

.method public setSpecial(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->special:Ljava/lang/String;

    return-void
.end method

.method public setSpecial2(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/SafrSpecial;->special2:Ljava/lang/String;

    return-void
.end method
