.class public Lcom/app/orsozoxi/Beans/SearchResultBeans;
.super Ljava/lang/Object;
.source "SearchResultBeans.java"


# instance fields
.field private ayahNumber:I

.field private bookId:I

.field private bookName:Ljava/lang/String;

.field private chapterId:I

.field private chapterName:Ljava/lang/String;

.field private content:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAyahNumber()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->ayahNumber:I

    return v0
.end method

.method public getBookId()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->bookId:I

    return v0
.end method

.method public getBookName()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->bookName:Ljava/lang/String;

    return-object v0
.end method

.method public getChapterId()I
    .locals 1

    .line 29
    iget v0, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->chapterId:I

    return v0
.end method

.method public getChapterName()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->chapterName:Ljava/lang/String;

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->content:Ljava/lang/String;

    return-object v0
.end method

.method public setAyahNumber(I)V
    .locals 0

    .line 17
    iput p1, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->ayahNumber:I

    return-void
.end method

.method public setBookId(I)V
    .locals 0

    .line 25
    iput p1, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->bookId:I

    return-void
.end method

.method public setBookName(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->bookName:Ljava/lang/String;

    return-void
.end method

.method public setChapterId(I)V
    .locals 0

    .line 33
    iput p1, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->chapterId:I

    return-void
.end method

.method public setChapterName(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->chapterName:Ljava/lang/String;

    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/SearchResultBeans;->content:Ljava/lang/String;

    return-void
.end method
