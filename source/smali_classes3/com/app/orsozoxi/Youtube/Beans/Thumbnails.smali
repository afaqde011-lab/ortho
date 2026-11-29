.class public Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;
.super Ljava/lang/Object;
.source "Thumbnails.java"


# instance fields
.field private defaultItem:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "default"
    .end annotation
.end field

.field private high:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "high"
    .end annotation
.end field

.field private medium:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultItem()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->defaultItem:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    return-object v0
.end method

.method public getHigh()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->high:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    return-object v0
.end method

.method public getMedium()Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->medium:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    return-object v0
.end method

.method public setDefaultItem(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->defaultItem:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    return-void
.end method

.method public setHigh(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->high:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    return-void
.end method

.method public setMedium(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->medium:Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    return-void
.end method
