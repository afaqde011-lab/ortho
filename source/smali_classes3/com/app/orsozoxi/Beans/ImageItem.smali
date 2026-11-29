.class public Lcom/app/orsozoxi/Beans/ImageItem;
.super Ljava/lang/Object;
.source "ImageItem.java"


# instance fields
.field private image:Landroid/graphics/Bitmap;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/ImageItem;->image:Landroid/graphics/Bitmap;

    .line 16
    iput-object p2, p0, Lcom/app/orsozoxi/Beans/ImageItem;->title:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getImage()Landroid/graphics/Bitmap;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/ImageItem;->image:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/ImageItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setImage(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/ImageItem;->image:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/ImageItem;->title:Ljava/lang/String;

    return-void
.end method
