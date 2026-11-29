.class public Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;
.super Landroid/widget/ArrayAdapter;
.source "bible_BibleListAdapter.java"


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

.field private context:Landroid/content/Context;

.field private current:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private currentAyah:I

.field private found:Z

.field private inflater:Landroid/view/LayoutInflater;

.field private resource:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;[Ljava/lang/String;Ljava/util/ArrayList;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;[",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 37
    iput p2, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->resource:I

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 39
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    .line 40
    iput-object p4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->book:[Ljava/lang/String;

    .line 41
    iput-object p5, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->current:Ljava/util/ArrayList;

    .line 42
    iput p6, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->currentAyah:I

    .line 44
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "arial.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->arialFontTypeface:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11

    .line 49
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->inflater:Landroid/view/LayoutInflater;

    iget p3, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->resource:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    const p3, 0x7f0903b1

    .line 51
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/RelativeLayout;

    .line 52
    iget v0, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->currentAyah:I

    const-string/jumbo v1, "tag"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_1

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->current:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "current"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v3

    move v5, v0

    .line 56
    :goto_0
    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v0, v6, :cond_2

    .line 59
    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne p1, v6, :cond_0

    .line 61
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "pos="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    const-string v5, "#A0000000"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p3, v5}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    move v5, v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v5, v3

    :cond_2
    if-nez v5, :cond_3

    .line 70
    const-string v0, "not found"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-virtual {p3, v3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 74
    :cond_3
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Beans/Bible;

    .line 78
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getKatamarasNewItem()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v0

    const/high16 v1, -0x1000000

    const v5, 0x7f0901c2

    const v6, 0x7f090247

    const/16 v7, 0x8

    if-eqz v0, :cond_f

    .line 80
    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 81
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 83
    invoke-virtual {p2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 84
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const p1, 0x7f0904c0

    .line 85
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f0904bf

    .line 86
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v5, 0x7f0904b4

    .line 87
    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f0904bb

    .line 88
    invoke-virtual {p2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 90
    new-instance v8, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v9, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    const-class v10, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v8, v9, v10}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 91
    invoke-virtual {v8}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    if-eqz v8, :cond_5

    .line 94
    invoke-virtual {v8}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v8

    if-nez v8, :cond_4

    .line 95
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 97
    :cond_4
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 100
    :cond_5
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    :goto_1
    new-instance v1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 103
    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    const/high16 v8, 0x40800000    # 4.0f

    add-float/2addr v4, v8

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    cmpl-float v4, v4, v8

    if-lez v4, :cond_6

    .line 105
    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    sub-float/2addr v4, v8

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 106
    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    sub-float/2addr v4, v8

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    .line 109
    :cond_6
    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 110
    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 112
    :goto_2
    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 115
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getKatamarasNewItem()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v1

    if-eqz v1, :cond_19

    .line 118
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_9

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    .line 119
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->isNbwat()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 121
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->isFirstNbwah()Z

    move-result p3

    if-eqz p3, :cond_7

    .line 122
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 126
    :cond_7
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 129
    :cond_8
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 133
    :cond_9
    :goto_3
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getIntro()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getIntro()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a

    .line 134
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getIntro()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 138
    :cond_a
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 140
    :goto_4
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_d

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_d

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    move p3, v3

    .line 142
    :goto_5
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p3, v0, :cond_c

    .line 144
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v2

    if-ge p3, v0, :cond_b

    .line 147
    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    .line 151
    :cond_c
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 152
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 155
    :cond_d
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 157
    :goto_6
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getEnd()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_e

    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getEnd()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_e

    .line 158
    invoke-virtual {v1}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getEnd()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    return-object p2

    .line 162
    :cond_e
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    return-object p2

    .line 167
    :cond_f
    invoke-virtual {p2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 168
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 170
    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 171
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 172
    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    const v6, 0x1030046

    invoke-virtual {v0, v5, v6}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 173
    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->arialFontTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 174
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    new-instance v5, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v5}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 178
    new-instance v6, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v7, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    const-class v8, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v6, v7, v8}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 179
    invoke-virtual {v6}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v6, :cond_11

    .line 182
    invoke-virtual {v6}, Lcom/app/orsozoxi/Beans/highlightAyat;->getAyat()Ljava/util/ArrayList;

    move-result-object v6

    move v7, v3

    move v8, v7

    .line 183
    :goto_7
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_12

    .line 185
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v10}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10

    const/high16 v8, -0x10000

    .line 188
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    move v8, v2

    :cond_10
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_11
    move v8, v3

    .line 194
    :cond_12
    :try_start_0
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v5, p1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-nez v8, :cond_15

    .line 202
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    const-class v6, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, v2, v6}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 203
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    if-eqz p1, :cond_14

    .line 206
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_13

    .line 207
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_8

    .line 209
    :cond_13
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_8

    .line 212
    :cond_14
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    :cond_15
    :goto_8
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->book:[Ljava/lang/String;

    array-length p1, p1

    const-string v1, "#FF002A"

    if-ge v3, p1, :cond_17

    .line 217
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->book:[Ljava/lang/String;

    aget-object v2, v2, v3

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 219
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41f00000    # 30.0f

    .line 220
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 241
    :cond_17
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0639\u0634\u064a\u0629"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0625\u0646\u062c\u064a\u0644 \u0639\u0634\u064a\u0629"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0628\u0627\u0643\u0631"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0625\u0646\u062c\u064a\u0644 \u0628\u0627\u0643\u0631"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0627\u0644\u0628\u0648\u0644\u0633"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    .line 242
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0627\u0644\u0643\u0627\u062b\u0648\u0644\u064a\u0643\u0648\u0646"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0627\u0644\u0625\u0628\u0631\u0643\u0633\u064a\u0633"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0625\u0646\u062c\u064a\u0644"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0627\u0644\u0625\u0646\u062c\u064a\u0644"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    .line 243
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0627\u0644\u0646\u0628\u0624\u0627\u062a"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    .line 244
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0639\u0634\u064a\u0629"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0628\u0627\u0643\u0631"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    .line 245
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0645\u0632\u0645\u0648\u0631"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0627\u0644\u0645\u0632\u0645\u0648\u0631"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    .line 246
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "\u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p3, "\u0645\u0632\u0627\u0645\u064a\u0631"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 248
    :cond_18
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 249
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/bible_BibleListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v5, p1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 p3, 0x41200000    # 10.0f

    add-float/2addr p1, p3

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_19
    return-object p2
.end method
