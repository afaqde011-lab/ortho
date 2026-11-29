.class Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;
.super Ljava/lang/Object;
.source "ApsalmodyArrangeFavouriteActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 72
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->favourite:Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    .line 73
    const-string v1, "id"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 72
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    array-length p1, p1

    new-array v0, p1, [I

    move v3, v2

    .line 75
    :goto_0
    const-string/jumbo v4, "txt"

    if-ge v3, p1, :cond_0

    .line 77
    iget-object v5, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object v5, v5, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->items:Ljava/util/ArrayList;

    iget-object v6, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object v6, v6, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->dragDrop:Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;

    invoke-virtual {v6}, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->getmPosition()[I

    move-result-object v6

    aget v6, v6, v3

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    const-string v6, "_id"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v0, v3

    .line 78
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "id="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v6, v0, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "name="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object v6, v6, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->items:Ljava/util/ArrayList;

    iget-object v7, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object v7, v7, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->dragDrop:Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->getmPosition()[I

    move-result-object v7

    aget v7, v7, v3

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    const-string v7, "name"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 82
    :cond_0
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    const-class v5, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p1, v3, v5}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 84
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    if-eqz p1, :cond_1

    .line 86
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "index="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object v5, v5, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    invoke-virtual {v5, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v3

    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    iget-object v4, v4, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    invoke-virtual {v4, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v1, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 88
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    const-class v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 91
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 93
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->finish()V

    return-void
.end method
