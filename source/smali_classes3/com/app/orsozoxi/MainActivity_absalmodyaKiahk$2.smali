.class Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;
.super Ljava/lang/Object;
.source "MainActivity_absalmodyaKiahk.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 116
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->readsheetAll(Landroid/content/Context;)V

    .line 117
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 118
    const-string v1, "day"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 119
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    const v3, 0x7f090421

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    iput-object v3, v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->spinner:Landroid/widget/Spinner;

    if-nez v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->sunday:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 124
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    goto/16 :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 127
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->monday:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 128
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 131
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->tuesday:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 132
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    goto/16 :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 135
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->wednesday:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 136
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    goto/16 :goto_0

    :cond_3
    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 139
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->thursday:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 140
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x5

    if-ne v0, v1, :cond_5

    .line 143
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->friday:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 144
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    goto :goto_0

    :cond_5
    const/4 v1, 0x6

    if-ne v0, v1, :cond_6

    .line 147
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->saturday:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 148
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    goto :goto_0

    :cond_6
    const/4 v1, 0x7

    if-ne v0, v1, :cond_7

    .line 151
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->readsheetAllForAllpsalmody(Landroid/content/Context;)V

    .line 152
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    sget-object v1, Lcom/app/orsozoxi/ApsalmodyBeans/Apsalmody;->allNumbersAll:[I

    iput-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 153
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinnerAll([I)V

    goto :goto_0

    .line 162
    :cond_7
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    const-class v4, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    invoke-direct {v1, v3, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 163
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;

    if-eqz v1, :cond_8

    .line 164
    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_8

    .line 166
    iget-object v3, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-virtual {v1}, Lcom/app/orsozoxi/ApsalmodyBeans/FavouritListEntity;->getFavouriteList()Ljava/util/ArrayList;

    move-result-object v1

    add-int/lit8 v0, v0, -0x8

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, v3, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    .line 167
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v1, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->itemsNum:[I

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->setSpinner([I)V

    .line 170
    :cond_8
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->performClick()Z

    .line 171
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->spinner:Landroid/widget/Spinner;

    new-instance v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$1;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 188
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    const v1, 0x7f0904df

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    .line 190
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    const v3, 0x7f09023a

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/Views/NonScrollListView;

    invoke-static {v1, v3}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$202(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Lcom/app/orsozoxi/Views/NonScrollListView;)Lcom/app/orsozoxi/Views/NonScrollListView;

    .line 193
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$200(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 194
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$200(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setClickable(Z)V

    .line 195
    invoke-virtual {v0, v2, v2}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->smoothScrollTo(II)V

    .line 197
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    const v1, 0x7f09039b

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-static {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$302(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    .line 198
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    const v1, 0x7f09039d

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-static {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$402(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    .line 199
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    const v1, 0x7f090399

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-static {v0, v1}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$502(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    .line 200
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$300(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Landroid/widget/CheckBox;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$2;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 232
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$400(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Landroid/widget/CheckBox;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$3;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 255
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;->this$0:Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;->access$500(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;)Landroid/widget/CheckBox;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2$4;-><init>(Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk$2;)V

    .line 256
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method
