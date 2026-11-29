.class public Lcom/app/orsozoxi/Beans/Item;
.super Ljava/lang/Object;
.source "Item.java"


# instance fields
.field image:Landroid/graphics/Bitmap;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Item;->image:Landroid/graphics/Bitmap;

    .line 18
    iput-object p2, p0, Lcom/app/orsozoxi/Beans/Item;->title:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getImage()Landroid/graphics/Bitmap;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Item;->image:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Item;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setImage(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Item;->image:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Item;->title:Ljava/lang/String;

    return-void
.end method
