.class public Lcom/app/orsozoxi/Youtube/Beans/PageInfo;
.super Ljava/lang/Object;
.source "PageInfo.java"


# instance fields
.field private resultsPerPage:I

.field private totalResults:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getResultsPerPage()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->resultsPerPage:I

    return v0
.end method

.method public getTotalResults()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->totalResults:I

    return v0
.end method

.method public setResultsPerPage(I)V
    .locals 0

    .line 17
    iput p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->resultsPerPage:I

    return-void
.end method

.method public setTotalResults(I)V
    .locals 0

    .line 11
    iput p1, p0, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->totalResults:I

    return-void
.end method
