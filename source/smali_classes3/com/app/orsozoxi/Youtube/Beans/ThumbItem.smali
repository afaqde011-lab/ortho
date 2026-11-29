.class public Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;
.super Ljava/lang/Object;
.source "ThumbItem.java"


# instance fields
.field private height:I

.field private url:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->height:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->url:Ljava/lang/String;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->width:I

    return v0
.end method

.method public setHeight(I)V
    .locals 0

    .line 25
    iput p1, p0, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->height:I

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 13
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->url:Ljava/lang/String;

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 19
    iput p1, p0, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->width:I

    return-void
.end method
