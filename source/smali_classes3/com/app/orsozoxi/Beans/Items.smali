.class public Lcom/app/orsozoxi/Beans/Items;
.super Ljava/lang/Object;
.source "Items.java"


# instance fields
.field private content:Ljava/lang/String;

.field private item_details:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/item_details;",
            ">;"
        }
    .end annotation
.end field

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Items;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getItem_details()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/item_details;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Items;->item_details:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Items;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Items;->content:Ljava/lang/String;

    return-void
.end method

.method public setItem_details(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/item_details;",
            ">;)V"
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Items;->item_details:Ljava/util/ArrayList;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 11
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Items;->title:Ljava/lang/String;

    return-void
.end method
