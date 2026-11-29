.class public Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;
.super Ljava/lang/Object;
.source "FavouriteNames.java"


# instance fields
.field private favouriteListsNames:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFavouriteListsNames()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 10
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->favouriteListsNames:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setFavouriteListsNames(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->favouriteListsNames:Ljava/util/ArrayList;

    return-void
.end method
