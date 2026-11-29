.class public Lcom/app/orsozoxi/Beans/item_details;
.super Ljava/lang/Object;
.source "item_details.java"


# instance fields
.field private content:Ljava/lang/String;

.field private isarabic:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/item_details;->content:Ljava/lang/String;

    return-object v0
.end method

.method public isIsarabic()Z
    .locals 1

    .line 8
    iget-boolean v0, p0, Lcom/app/orsozoxi/Beans/item_details;->isarabic:Z

    return v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/item_details;->content:Ljava/lang/String;

    return-void
.end method

.method public setIsarabic(Z)V
    .locals 0

    .line 11
    iput-boolean p1, p0, Lcom/app/orsozoxi/Beans/item_details;->isarabic:Z

    return-void
.end method
