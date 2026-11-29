.class public Lcom/app/orsozoxi/Adapters/DallalAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "DallalAdapter.java"


# instance fields
.field private activity:Landroid/app/Activity;

.field private item:Lcom/app/orsozoxi/Beans/Items;

.field private items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Items;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Items;",
            ">;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    .line 36
    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->items:Ljava/util/ArrayList;

    .line 37
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    .line 141
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    const/4 p1, -0x2

    return p1
.end method

.method public getPageWidth(I)F
    .locals 0

    const/high16 p1, 0x3f800000    # 1.0f

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 12

    .line 55
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0125

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->items:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/Items;

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->item:Lcom/app/orsozoxi/Beans/Items;

    .line 60
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string v1, "Avva_Shenouda.ttf"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    const v1, 0x7f0903b0

    .line 61
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 63
    new-instance v3, Lcom/app/orsozoxi/Views/CustomScrollView;

    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    invoke-direct {v3, v4}, Lcom/app/orsozoxi/Views/CustomScrollView;-><init>(Landroid/content/Context;)V

    .line 66
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 67
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x1

    .line 69
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Views/CustomScrollView;->addView(Landroid/view/View;)V

    .line 72
    new-instance v6, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v7, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    const-class v8, Lcom/app/orsozoxi/Beans/AlamSettings;

    invoke-direct {v6, v7, v8}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 74
    invoke-virtual {v6}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/Beans/AlamSettings;

    .line 76
    iget-object v7, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v7

    const v8, 0x7f0c0061

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 77
    iget-object v10, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->item:Lcom/app/orsozoxi/Beans/Items;

    invoke-virtual {v10}, Lcom/app/orsozoxi/Beans/Items;->getTitle()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x0

    if-eqz v6, :cond_0

    .line 80
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getAraSize()F

    move-result v11

    cmpl-float v11, v11, v10

    if-eqz v11, :cond_0

    .line 82
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getAraSize()F

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_0
    const/high16 v11, -0x10000

    .line 85
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 87
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v5, v2

    .line 90
    :goto_0
    iget-object v7, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->item:Lcom/app/orsozoxi/Beans/Items;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/Items;->getItem_details()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_5

    .line 93
    iget-object v7, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->item:Lcom/app/orsozoxi/Beans/Items;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/Items;->getItem_details()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Beans/item_details;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Beans/item_details;->isIsarabic()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 95
    iget-object v7, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v7

    invoke-virtual {v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 96
    iget-object v11, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->item:Lcom/app/orsozoxi/Beans/Items;

    invoke-virtual {v11}, Lcom/app/orsozoxi/Beans/Items;->getItem_details()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/app/orsozoxi/Beans/item_details;

    invoke-virtual {v11}, Lcom/app/orsozoxi/Beans/item_details;->getContent()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v6, :cond_4

    .line 99
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getAraColor()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1

    .line 101
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getAraColor()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    :cond_1
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getAraSize()F

    move-result v11

    cmpl-float v11, v11, v10

    if-eqz v11, :cond_4

    .line 105
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getAraSize()F

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_1

    .line 112
    :cond_2
    iget-object v7, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v7

    const v11, 0x7f0c007b

    invoke-virtual {v7, v11, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 113
    iget-object v11, p0, Lcom/app/orsozoxi/Adapters/DallalAdapter;->item:Lcom/app/orsozoxi/Beans/Items;

    invoke-virtual {v11}, Lcom/app/orsozoxi/Beans/Items;->getItem_details()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/app/orsozoxi/Beans/item_details;

    invoke-virtual {v11}, Lcom/app/orsozoxi/Beans/item_details;->getContent()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v6, :cond_4

    .line 117
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getCopColor()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_3

    .line 119
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getCopColor()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    :cond_3
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getCopSize()F

    move-result v11

    cmpl-float v11, v11, v10

    if-eqz v11, :cond_4

    .line 123
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/AlamSettings;->getCopSize()F

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 128
    :cond_4
    :goto_1
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 130
    :cond_5
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 133
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0, v2}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;I)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 151
    check-cast p2, Landroid/view/View;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public saveState()Landroid/os/Parcelable;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
