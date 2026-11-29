.class Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;
.super Ljava/lang/Object;
.source "PsalmodyListAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 96
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 99
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object p2, p2, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    .line 100
    invoke-static {p2}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object p2

    const-class v0, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p1, p2, v0}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 101
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    if-eqz p1, :cond_0

    .line 103
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object p2

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget v0, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->val$position:I

    add-int/lit8 v0, v0, -0x8

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 105
    :cond_0
    new-instance p2, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object v0, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {p2, v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 106
    invoke-virtual {p2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    if-eqz p2, :cond_1

    .line 108
    invoke-virtual {p2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget v1, v1, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->val$position:I

    add-int/lit8 v1, v1, -0x8

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 110
    :cond_1
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object v1, v1, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    .line 111
    invoke-static {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 112
    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 113
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object v0, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {p1, v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 114
    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    .line 118
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 119
    const-string/jumbo p2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0623\u062d\u062f"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    const-string/jumbo p2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0623\u062b\u0646\u064a\u0646"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    const-string/jumbo p2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u062b\u0644\u0627\u062b\u0627\u0621"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    const-string/jumbo p2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0623\u0631\u0628\u0639\u0627\u0621"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    const-string/jumbo p2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u062e\u0645\u064a\u0633"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 124
    const-string/jumbo p2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u062c\u0645\u0639\u0629"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    const-string/jumbo p2, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0633\u0628\u062a"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    const-string/jumbo p2, "\u0627\u0644\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 \u0627\u0644\u0643\u064a\u0647\u0643\u064a\u0629"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    new-instance p2, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object v0, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {p2, v0, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 128
    invoke-virtual {p2}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    .line 130
    new-instance v0, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object v1, v1, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 131
    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;

    if-eqz p2, :cond_3

    .line 132
    invoke-virtual {p2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3

    const/4 v1, 0x0

    .line 134
    :goto_0
    invoke-virtual {p2}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    if-eqz v0, :cond_2

    .line 138
    invoke-virtual {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouriteNames;->getFavouriteListsNames()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v1, 0x1

    .line 143
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u0625\u0628\u0635\u0644\u0645\u0648\u062f\u064a\u0629 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 147
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object p1, p1, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$100(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget p2, p2, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->val$position:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 148
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2$1;->this$1:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    iget-object p1, p1, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->notifyDataSetChanged()V

    return-void
.end method
