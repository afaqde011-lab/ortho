.class public Lcom/app/orsozoxi/Beans/Ayat;
.super Ljava/lang/Object;
.source "Ayat.java"


# instance fields
.field private ayah:Ljava/lang/String;

.field private ayahNum:I

.field private bookId:I

.field private bookNum:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAyah()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Ayat;->ayah:Ljava/lang/String;

    return-object v0
.end method

.method public getAyahNum()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/app/orsozoxi/Beans/Ayat;->ayahNum:I

    return v0
.end method

.method public getBookId()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/app/orsozoxi/Beans/Ayat;->bookId:I

    return v0
.end method

.method public getBookNum()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/app/orsozoxi/Beans/Ayat;->bookNum:I

    return v0
.end method

.method public setAyah(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Ayat;->ayah:Ljava/lang/String;

    return-void
.end method

.method public setAyahNum(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/app/orsozoxi/Beans/Ayat;->ayahNum:I

    return-void
.end method

.method public setBookId(I)V
    .locals 0

    .line 14
    iput p1, p0, Lcom/app/orsozoxi/Beans/Ayat;->bookId:I

    return-void
.end method

.method public setBookNum(I)V
    .locals 0

    .line 20
    iput p1, p0, Lcom/app/orsozoxi/Beans/Ayat;->bookNum:I

    return-void
.end method
