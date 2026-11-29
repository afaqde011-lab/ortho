.class public Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;
.super Landroid/widget/ArrayAdapter;
.source "Newbible_BibleListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/app/orsozoxi/Beans/Bible;",
        ">;"
    }
.end annotation


# instance fields
.field private arialFontTypeface:Landroid/graphics/Typeface;

.field book:[Ljava/lang/String;

.field private context:Landroid/app/Activity;

.field private current:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private currentAs7a7:I

.field private currentAyah:I

.field private found:Z

.field private inflater:Landroid/view/LayoutInflater;

.field private isShawahedAvailable:Z

.field private resource:I

.field private safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;


# direct methods
.method public constructor <init>(Landroid/app/Activity;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;ILcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "I",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;[",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;I",
            "Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;",
            "ZI)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 49
    iput p2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->resource:I

    .line 50
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 51
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->context:Landroid/app/Activity;

    .line 52
    iput-object p4, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->book:[Ljava/lang/String;

    .line 53
    iput-object p5, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->current:Ljava/util/ArrayList;

    .line 54
    iput p6, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->currentAyah:I

    .line 55
    iput-object p7, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    .line 56
    iput-boolean p8, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->isShawahedAvailable:Z

    .line 57
    iput p9, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->currentAs7a7:I

    .line 59
    invoke-virtual {p1}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "arial.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->arialFontTypeface:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 67
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0165

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    :cond_0
    const p3, 0x7f0903b1

    .line 72
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/RelativeLayout;

    .line 73
    iget v1, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->currentAyah:I

    const-string/jumbo v2, "tag"

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eq v1, v3, :cond_2

    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->current:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "current"

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v0

    move v5, v1

    .line 77
    :goto_0
    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v1, v6, :cond_3

    .line 80
    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne p1, v6, :cond_1

    .line 82
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "pos="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    const-string v5, "#A0000000"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p3, v5}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    move v5, v4

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    move v5, v0

    :cond_3
    if-nez v5, :cond_4

    .line 91
    const-string v1, "not found"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    invoke-virtual {p3, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 95
    :cond_4
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Beans/Bible;

    const v1, 0x7f0901c2

    .line 98
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 99
    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->context:Landroid/app/Activity;

    const v5, 0x1030046

    invoke-virtual {v1, v2, v5}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 100
    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->arialFontTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 105
    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    if-eqz v2, :cond_b

    iget-boolean v5, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->isShawahedAvailable:Z

    if-eqz v5, :cond_b

    invoke-virtual {v2}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;->getAs7a7at()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_b

    move v2, v0

    .line 108
    :goto_1
    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;->getAs7a7at()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_6

    .line 110
    iget v5, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->currentAs7a7:I

    add-int/2addr v5, v4

    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    invoke-virtual {v6}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;->getAs7a7at()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    invoke-virtual {v6}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->getAs7a7Id()I

    move-result v6

    if-ne v5, v6, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    move v2, v3

    :goto_2
    if-eq v2, v3, :cond_a

    .line 118
    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->safr:Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;

    invoke-virtual {v5}, Lcom/app/orsozoxi/ShawahedBeans/SafrWithShwahed;->getAs7a7at()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;

    .line 119
    invoke-virtual {v2}, Lcom/app/orsozoxi/ShawahedBeans/As7a7WithShwahed;->getAyat()Ljava/util/ArrayList;

    move-result-object v2

    move v5, v0

    .line 121
    :goto_3
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_8

    add-int/lit8 v6, p1, 0x1

    .line 123
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-virtual {v7}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->getAyahId()I

    move-result v7

    if-ne v6, v7, :cond_7

    goto :goto_4

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_8
    move v5, v3

    :goto_4
    if-eq v5, v3, :cond_9

    .line 132
    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->context:Landroid/app/Activity;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;

    invoke-virtual {v2}, Lcom/app/orsozoxi/ShawahedBeans/AyahShwahed;->getShwahed()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    invoke-static {v6, v2, v1, v5, v7}, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions;->setAyahWithShawahedText(Landroid/app/Activity;Ljava/util/ArrayList;Landroid/view/View;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 136
    new-instance v2, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter$1;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter$1;-><init>(Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_5

    .line 175
    :cond_9
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 180
    :cond_a
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 186
    :cond_b
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    :goto_5
    new-instance v2, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v2}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 192
    new-instance v5, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->context:Landroid/app/Activity;

    const-class v7, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v5, v6, v7}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 193
    invoke-virtual {v5}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v5, :cond_d

    .line 196
    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/highlightAyat;->getAyat()Ljava/util/ArrayList;

    move-result-object v5

    move v6, v0

    move v7, v6

    .line 197
    :goto_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v6, v8, :cond_e

    .line 199
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v9}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    const/high16 v7, -0x10000

    .line 202
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    move v7, v4

    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_d
    move v7, v0

    .line 226
    :cond_e
    :try_start_0
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->context:Landroid/app/Activity;

    invoke-virtual {v2, p1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-nez v7, :cond_11

    .line 234
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->context:Landroid/app/Activity;

    const-class v4, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, v2, v4}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 235
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    if-eqz p1, :cond_10

    .line 238
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_f

    .line 239
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    :cond_f
    const/high16 p1, -0x1000000

    .line 241
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    .line 244
    :cond_10
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 247
    :cond_11
    :goto_7
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->book:[Ljava/lang/String;

    array-length p1, p1

    if-ge v0, p1, :cond_13

    .line 249
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/Newbible_BibleListAdapter;->book:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 251
    const-string p1, "#FF002A"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41f00000    # 30.0f

    .line 252
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_13
    return-object p2
.end method
