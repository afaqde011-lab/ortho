.class public Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "ApsalmodyRenameFavouriteActivity.java"


# instance fields
.field private id:I

.field saved:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->id:I

    .line 31
    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->saved:Z

    return-void
.end method

.method private save()V
    .locals 3

    .line 82
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 83
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    if-eqz v0, :cond_0

    .line 86
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-virtual {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v1, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 89
    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    goto :goto_0

    .line 94
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 95
    const-string/jumbo v1, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 1"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;-><init>()V

    .line 97
    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->setFavouriteListsNames(Ljava/util/ArrayList;)V

    .line 98
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v0, p0, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 99
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 102
    :goto_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 103
    const-string v1, "id"

    iget v2, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->id:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 104
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->startActivity(Landroid/content/Intent;)V

    .line 105
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->finish()V

    return-void
.end method


# virtual methods
.method public cancelButtonAction(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 75
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->saved:Z

    .line 76
    invoke-direct {p0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->save()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 22
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0163

    .line 23
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->setContentView(I)V

    .line 24
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 25
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "id"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->id:I

    .line 27
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v0, 0x7f09047d

    .line 28
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 29
    invoke-virtual {p1, p0}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 111
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->saved:Z

    if-nez v0, :cond_0

    .line 112
    invoke-direct {p0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->save()V

    .line 113
    :cond_0
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onPause()V

    return-void
.end method

.method public saveButtonAction(Landroid/view/View;)V
    .locals 3

    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->saved:Z

    const p1, 0x7f090187

    .line 35
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 37
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 38
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    .line 39
    const-string v1, ""

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 41
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 43
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 46
    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 47
    :goto_0
    invoke-virtual {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {p1, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 49
    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    goto :goto_2

    .line 53
    :cond_1
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 55
    const-string/jumbo p1, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 1"

    goto :goto_1

    .line 58
    :cond_2
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 59
    :goto_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    new-instance p1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;-><init>()V

    .line 62
    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->setFavouriteListsNames(Ljava/util/ArrayList;)V

    .line 63
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v0, p0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 64
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 67
    :goto_2
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 68
    const-string v0, "id"

    iget v1, p0, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->id:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 69
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->startActivity(Landroid/content/Intent;)V

    .line 70
    invoke-virtual {p0}, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;->finish()V

    return-void
.end method
