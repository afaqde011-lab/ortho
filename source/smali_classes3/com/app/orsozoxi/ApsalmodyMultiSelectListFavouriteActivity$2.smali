.class Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;
.super Ljava/lang/Object;
.source "ApsalmodyMultiSelectListFavouriteActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

.field final synthetic val$planetList:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 107
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$100(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)Z

    move-result p1

    const-string v0, "id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_5

    move p1, v1

    move v3, p1

    .line 110
    :goto_0
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge p1, v4, :cond_1

    .line 112
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    invoke-virtual {v4}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 118
    :cond_1
    new-array p1, v3, [I

    move v3, v1

    .line 120
    :goto_1
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_3

    .line 122
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    invoke-virtual {v4}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_2

    add-int/lit8 v4, v1, 0x1

    .line 124
    aput v4, p1, v3

    add-int/lit8 v3, v3, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    if-lez v3, :cond_4

    .line 130
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    const-class v4, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v1, v3, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 131
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    if-eqz v1, :cond_4

    .line 134
    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v3

    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-static {v4}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$200(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)I

    move-result v4

    invoke-virtual {v3, v4, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 135
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    const-class v4, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p1, v3, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 136
    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 137
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-static {p1, v1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$302(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;I)I

    .line 141
    :cond_4
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    const-class v2, Lcom/app/orsozoxi/ApsalmodyArrangeFavouriteActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 142
    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$200(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 143
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->startActivity(Landroid/content/Intent;)V

    .line 144
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->finish()V

    return-void

    :cond_5
    move p1, v1

    move v3, p1

    .line 149
    :goto_2
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge p1, v4, :cond_7

    .line 151
    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    invoke-virtual {v4}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_6

    add-int/lit8 v3, v3, 0x1

    :cond_6
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 157
    :cond_7
    new-array p1, v3, [I

    move v3, v1

    move v4, v3

    .line 159
    :goto_3
    iget-object v5, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_9

    .line 161
    iget-object v5, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->val$planetList:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->isChecked()Z

    move-result v5

    if-eqz v5, :cond_8

    add-int/lit8 v5, v3, 0x1

    .line 163
    aput v5, p1, v4

    add-int/lit8 v4, v4, 0x1

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_9
    if-lez v4, :cond_b

    .line 169
    new-instance v3, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v4, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    const-class v5, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v3, v4, v5}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 170
    invoke-virtual {v3}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    if-eqz v3, :cond_a

    .line 173
    invoke-virtual {v3}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 174
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    const-class v4, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p1, v1, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 175
    invoke-virtual {p1, v3}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 176
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-virtual {v3}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-static {p1, v1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$302(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;I)I

    goto :goto_4

    .line 180
    :cond_a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 181
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 182
    new-instance p1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;-><init>()V

    .line 183
    invoke-virtual {p1, v2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->setFavouriteList(Ljava/util/ArrayList;)V

    .line 184
    new-instance v2, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v3, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    const-class v4, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v2, v3, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 185
    invoke-virtual {v2, p1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 186
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-static {p1, v1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$302(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;I)I

    .line 189
    :goto_4
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    const-class v2, Lcom/app/orsozoxi/ApsalmodyRenameFavouriteActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 190
    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$300(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 191
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->startActivity(Landroid/content/Intent;)V

    .line 192
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->finish()V

    return-void

    .line 196
    :cond_b
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f12035d

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
