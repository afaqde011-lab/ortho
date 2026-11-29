.class public Lcom/app/orsozoxi/Beans/KolagyItems;
.super Ljava/lang/Object;
.source "KolagyItems.java"


# instance fields
.field private item_details:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/kolagy_item_details;",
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
.method public getItem_details()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/kolagy_item_details;",
            ">;"
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/KolagyItems;->item_details:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/KolagyItems;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setItem_details(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/kolagy_item_details;",
            ">;)V"
        }
    .end annotation

    .line 18
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/KolagyItems;->item_details:Ljava/util/ArrayList;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/KolagyItems;->title:Ljava/lang/String;

    return-void
.end method
