.class public Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "ApsalmodyMultiSelectListFavouriteActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;,
        Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;,
        Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;
    }
.end annotation


# instance fields
.field private addedSelectId:I

.field allSelected:Ljava/lang/String;

.field checked:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private id:I

.field private isAdd:Z

.field private itemss:[Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

.field private listAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;",
            ">;"
        }
    .end annotation
.end field

.field private mainListView:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->checked:Ljava/util/ArrayList;

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->allSelected:Ljava/lang/String;

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->addedSelectId:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->listAdapter:Landroid/widget/ArrayAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->isAdd:Z

    return p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->addedSelectId:I

    return p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->id:I

    return p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->id:I

    return p1
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 44
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0039

    .line 45
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->setContentView(I)V

    .line 46
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f09024c

    .line 48
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->mainListView:Landroid/widget/ListView;

    .line 51
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v0, 0x7f09047d

    .line 52
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 53
    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 57
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->mainListView:Landroid/widget/ListView;

    new-instance v0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$1;-><init>(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)V

    .line 58
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 72
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->itemss:[Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    .line 74
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 76
    invoke-static {p0}, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->readsheetAll(Landroid/content/Context;)V

    const/4 v0, 0x0

    move v1, v0

    .line 77
    :goto_0
    sget-object v2, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNames:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 79
    new-instance v2, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    sget-object v3, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNames:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-direct {v2, v3}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 82
    const-string v2, "isAdd"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->isAdd:Z

    .line 83
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 85
    const-string v2, "id"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 86
    iput v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->addedSelectId:I

    .line 87
    new-instance v2, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v4, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v2, p0, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 88
    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    if-eqz v2, :cond_1

    .line 91
    :goto_1
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    array-length v4, v4

    if-ge v0, v4, :cond_1

    .line 93
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v0

    sub-int/2addr v4, v3

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->setChecked(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 100
    :cond_1
    new-instance v0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->listAdapter:Landroid/widget/ArrayAdapter;

    .line 101
    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->mainListView:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v0, 0x7f0900ae

    .line 102
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;-><init>(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    const/4 v0, 0x1

    .line 208
    const-string v1, "Products"

    const/4 v2, 0x0

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 209
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 215
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 218
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->checked:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->checked:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pos : "

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 223
    :cond_1
    :goto_1
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
