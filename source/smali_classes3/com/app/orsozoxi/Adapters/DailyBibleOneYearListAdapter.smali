.class public Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;
.super Landroid/widget/ArrayAdapter;
.source "DailyBibleOneYearListAdapter.java"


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

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 36
    iput p2, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->resource:I

    .line 37
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 38
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->context:Landroid/content/Context;

    .line 39
    iput-object p4, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->book:[Ljava/lang/String;

    .line 40
    iput-object p5, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->current:Ljava/util/ArrayList;

    .line 41
    iput p6, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->currentAyah:I

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "arial.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->arialFontTypeface:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10

    .line 48
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->inflater:Landroid/view/LayoutInflater;

    iget p3, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->resource:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    const p3, 0x7f0903b1

    .line 50
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/RelativeLayout;

    .line 51
    iget v0, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->currentAyah:I

    const-string/jumbo v1, "tag"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_1

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->current:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "current"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v3

    move v5, v0

    .line 55
    :goto_0
    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v0, v6, :cond_2

    .line 58
    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->current:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne p1, v6, :cond_0

    .line 60
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "pos="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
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

    .line 69
    const-string v0, "not found"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    invoke-virtual {p3, v3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 73
    :cond_3
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Beans/Bible;

    const v0, 0x7f0901c2

    .line 76
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 77
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->context:Landroid/content/Context;

    const v5, 0x1030046

    invoke-virtual {v0, v1, v5}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 78
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->arialFontTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 79
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    new-instance v1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 83
    new-instance v5, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v6, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->context:Landroid/content/Context;

    const-class v7, Lcom/app/orsozoxi/Beans/highlightAyat;

    invoke-direct {v5, v6, v7}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 84
    invoke-virtual {v5}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/Beans/highlightAyat;

    if-eqz v5, :cond_5

    .line 87
    invoke-virtual {v5}, Lcom/app/orsozoxi/Beans/highlightAyat;->getAyat()Ljava/util/ArrayList;

    move-result-object v5

    move v6, v3

    move v7, v6

    .line 88
    :goto_1
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v6, v8, :cond_6

    .line 90
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v9}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/high16 v7, -0x10000

    .line 93
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    move v7, v2

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_5
    move v7, v3

    .line 117
    :cond_6
    :try_start_0
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-nez v7, :cond_9

    .line 125
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->context:Landroid/content/Context;

    const-class v5, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, v2, v5}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 126
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    if-eqz p1, :cond_8

    .line 129
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_7

    .line 130
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    :cond_7
    const/high16 p1, -0x1000000

    .line 132
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 135
    :cond_8
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 138
    :cond_9
    :goto_2
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->book:[Ljava/lang/String;

    array-length p1, p1

    const-string v2, "#FF002A"

    if-ge v3, p1, :cond_b

    .line 140
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->book:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 142
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41f00000    # 30.0f

    .line 143
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 166
    :cond_b
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0645\u0632\u0645\u0648\u0631 \u0639\u0634\u064a\u0629"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0625\u0646\u062c\u064a\u0644 \u0639\u0634\u064a\u0629"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0645\u0632\u0645\u0648\u0631 \u0628\u0627\u0643\u0631"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0625\u0646\u062c\u064a\u0644 \u0628\u0627\u0643\u0631"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0627\u0644\u0628\u0648\u0644\u0633"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    .line 167
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0627\u0644\u0643\u0627\u062b\u0648\u0644\u064a\u0643\u0648\u0646"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0627\u0644\u0625\u0628\u0631\u0643\u0633\u064a\u0633"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0623\u0646\u062c\u064a\u0644"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0627\u0644\u0625\u0646\u062c\u064a\u0644"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    .line 168
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0627\u0644\u0646\u0628\u0624\u0627\u062a"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    .line 169
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0635\u0628\u0627\u062d\u064a\u0629"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0645\u0633\u0627\u0626\u064a\u0629"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    .line 170
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0639\u0634\u064a\u0629"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v3, "\u0628\u0627\u0643\u0631"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_c

    .line 172
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo p3, "\u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 174
    :cond_c
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/DailyBibleOneYearListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v1, p1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 p3, 0x41200000    # 10.0f

    add-float/2addr p1, p3

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_d
    return-object p2
.end method
