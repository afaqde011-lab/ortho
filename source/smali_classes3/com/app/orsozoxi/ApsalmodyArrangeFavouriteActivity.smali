.class public Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "ApsalmodyArrangeFavouriteActivity.java"


# instance fields
.field dragDrop:Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;

.field favourite:Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

.field intent:Landroid/content/Intent;

.field items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private list:Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .line 32
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003b

    .line 33
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->setContentView(I)V

    .line 34
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 35
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v0, 0x7f09047d

    .line 36
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 37
    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 39
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v0, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 41
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->favourite:Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    if-eqz p1, :cond_1

    .line 43
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    .line 44
    invoke-static {p0}, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->readsheetAll(Landroid/content/Context;)V

    .line 45
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->items:Ljava/util/ArrayList;

    const/4 p1, 0x0

    move v0, p1

    .line 46
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->favourite:Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    const-string v3, "id"

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v1, v1

    const-string v2, "name"

    if-ge v0, v1, :cond_0

    .line 47
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 49
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->favourite:Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-virtual {v4}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v4

    iget-object v5, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    invoke-virtual {v5, v3, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v0

    .line 51
    sget-object v5, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNames:[Ljava/lang/String;

    add-int/lit8 v4, v4, -0x1

    aget-object v4, v5, v4

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->favourite:Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v2

    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->intent:Landroid/content/Intent;

    .line 54
    invoke-virtual {v4, v3, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 53
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aget v2, v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "_id"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const p1, 0x7f09024c

    .line 59
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->list:Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;

    .line 60
    new-instance v3, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;

    iget-object v5, p0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->items:Ljava/util/ArrayList;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v7

    const p1, 0x7f09046e

    filled-new-array {p1}, [I

    move-result-object v8

    const v9, 0x7f0901d0

    const v6, 0x7f0c0062

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[II)V

    iput-object v3, v4, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->dragDrop:Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;

    .line 63
    iget-object p1, v4, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->list:Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;

    invoke-virtual {p1, v3}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->setDragNDropAdapter(Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;)V

    goto :goto_1

    :cond_1
    move-object v4, p0

    :goto_1
    const p1, 0x7f0900ae

    .line 66
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity$1;-><init>(Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
