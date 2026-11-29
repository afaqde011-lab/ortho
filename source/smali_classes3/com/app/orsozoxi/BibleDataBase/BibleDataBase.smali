.class public Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;
.super Ljava/lang/Object;
.source "BibleDataBase.java"


# instance fields
.field private ayah:Ljava/lang/String;

.field private ayahIndex:I

.field private ayahNormalized:Ljava/lang/String;

.field private bookIndex:I

.field private bookName:Ljava/lang/String;

.field private chapterIndex:I

.field private chapterName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAyah()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->ayah:Ljava/lang/String;

    return-object v0
.end method

.method public getAyahIndex()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->ayahIndex:I

    return v0
.end method

.method public getAyahNormalized()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->ayahNormalized:Ljava/lang/String;

    return-object v0
.end method

.method public getBookIndex()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->bookIndex:I

    return v0
.end method

.method public getBookName()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->bookName:Ljava/lang/String;

    return-object v0
.end method

.method public getChapterIndex()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->chapterIndex:I

    return v0
.end method

.method public getChapterName()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->chapterName:Ljava/lang/String;

    return-object v0
.end method

.method public setAyah(Ljava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->ayah:Ljava/lang/String;

    return-void
.end method

.method public setAyahIndex(I)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->ayahIndex:I

    return-void
.end method

.method public setAyahNormalized(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->ayahNormalized:Ljava/lang/String;

    return-void
.end method

.method public setBookIndex(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->bookIndex:I

    return-void
.end method

.method public setBookName(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->bookName:Ljava/lang/String;

    return-void
.end method

.method public setChapterIndex(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->chapterIndex:I

    return-void
.end method

.method public setChapterName(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->chapterName:Ljava/lang/String;

    return-void
.end method
