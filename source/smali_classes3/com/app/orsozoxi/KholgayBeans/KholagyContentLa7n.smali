.class public Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;
.super Ljava/lang/Object;
.source "KholagyContentLa7n.java"


# instance fields
.field private content:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;",
            ">;"
        }
    .end annotation
.end field

.field private fontID:Ljava/lang/String;

.field private number:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;",
            ">;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->content:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getFontID()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->fontID:Ljava/lang/String;

    return-object v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->number:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setContent(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;",
            ">;)V"
        }
    .end annotation

    .line 16
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->content:Ljava/util/ArrayList;

    return-void
.end method

.method public setFontID(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->fontID:Ljava/lang/String;

    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->number:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KholagyContentLa7n;->title:Ljava/lang/String;

    return-void
.end method
