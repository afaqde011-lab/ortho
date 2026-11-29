.class public Lcom/app/orsozoxi/Adapters/KholagAdapter;
.super Landroid/widget/BaseAdapter;
.source "KholagAdapter.java"


# instance fields
.field private activity:Landroid/content/Context;

.field private faceltr:Landroid/graphics/Typeface;

.field private faceltrAvva:Landroid/graphics/Typeface;

.field private faceltrCSAvva:Landroid/graphics/Typeface;

.field private fontId:Ljava/lang/String;

.field private isArabic:Z

.field private isArabicCoptic:Z

.field private isCoptic:Z

.field private isCustomCoptic:Z

.field private isEnglish:Z

.field private isKatamarasExcelSpecialData:Z

.field private isSanaksar:Z

.field private isSpecialData:Z

.field private psalmodyItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;ZZZZZZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;",
            ">;ZZZZZZZ)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isCustomCoptic:Z

    .line 44
    iput-object p3, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->psalmodyItems:Ljava/util/ArrayList;

    .line 45
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    .line 46
    iput-boolean p6, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabicCoptic:Z

    .line 47
    iput-boolean p5, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isCoptic:Z

    .line 48
    iput-boolean p4, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabic:Z

    .line 49
    iput-boolean p7, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isEnglish:Z

    .line 50
    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    .line 51
    iput-boolean p8, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isSpecialData:Z

    .line 52
    iput-boolean p9, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isSanaksar:Z

    .line 53
    iput-boolean p10, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isKatamarasExcelSpecialData:Z

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string p3, "Avva_Shenouda.ttf"

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltrAvva:Landroid/graphics/Typeface;

    .line 57
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string p3, "cs_avva_shenouda.ttf"

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltrCSAvva:Landroid/graphics/Typeface;

    .line 60
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1a

    const-string p4, "ABRAAM_0.TTF"

    if-lt p2, p3, :cond_0

    const/4 p2, 0x1

    .line 62
    iput-boolean p2, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isCustomCoptic:Z

    .line 63
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p1, p4}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltr:Landroid/graphics/Typeface;

    return-void

    .line 66
    :cond_0
    iput-boolean v0, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isCustomCoptic:Z

    .line 72
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p1, p4}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltr:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->psalmodyItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->psalmodyItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    .line 96
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    .line 103
    new-instance v4, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v4}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 104
    iget-object v5, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->psalmodyItems:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;

    .line 105
    iget-boolean v6, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isSanaksar:Z

    const v7, 0x7f0c00ba

    const v8, 0x7f0904c4

    const/4 v9, 0x0

    if-eqz v6, :cond_0

    .line 107
    invoke-virtual {v3, v7, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 108
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 109
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v3, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    return-object v1

    .line 112
    :cond_0
    iget-boolean v6, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isKatamarasExcelSpecialData:Z

    const/high16 v10, 0x40800000    # 4.0f

    const/16 v11, 0x8

    if-eqz v6, :cond_b

    const v1, 0x7f0c00bb

    .line 113
    invoke-virtual {v3, v1, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x7f0904c0

    .line 114
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0904bf

    .line 115
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v6, 0x7f0904b4

    .line 116
    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, 0x7f0904bb

    .line 117
    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 119
    iget-object v8, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v8}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    add-float/2addr v8, v10

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 120
    iget-object v8, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v8}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    cmpl-float v8, v8, v10

    if-lez v8, :cond_1

    .line 121
    iget-object v8, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v8}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v8, v10

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 122
    iget-object v8, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v8}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v8, v10

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_0

    .line 125
    :cond_1
    iget-object v8, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v8}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 126
    iget-object v8, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v8}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 128
    :goto_0
    iget-object v8, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v8}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 130
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getKatamarasNewItem()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 133
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    .line 134
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isNbwat()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 136
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isFirstNbwah()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 137
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 141
    :cond_2
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 144
    :cond_3
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getMainTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 148
    :cond_4
    :goto_1
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getIntro()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getIntro()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 149
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getIntro()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 153
    :cond_5
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 154
    :goto_2
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_8

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move v3, v9

    .line 156
    :goto_3
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_7

    .line 158
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getContentParts()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v3, v5, :cond_6

    .line 161
    const-string v5, "\n\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 165
    :cond_7
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 166
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 169
    :cond_8
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 171
    :goto_4
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getEnd()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getEnd()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 172
    invoke-virtual {v4}, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->getEnd()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    return-object v1

    .line 176
    :cond_9
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_a
    return-object v1

    .line 179
    :cond_b
    iget-boolean v6, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isSpecialData:Z

    const v12, 0x7f0c00bc

    if-eqz v6, :cond_13

    .line 205
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0645\u0632\u0645\u0648\u0631 \u0639\u0634\u064a\u0629"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0625\u0646\u062c\u064a\u0644 \u0639\u0634\u064a\u0629"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0645\u0632\u0645\u0648\u0631 \u0628\u0627\u0643\u0631"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0625\u0646\u062c\u064a\u0644 \u0628\u0627\u0643\u0631"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0628\u0648\u0644\u0633"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 206
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0643\u0627\u062b\u0648\u0644\u064a\u0643\u0648\u0646"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0625\u0628\u0631\u0643\u0633\u064a\u0633"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0623\u0646\u062c\u064a\u0644"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0625\u0646\u062c\u064a\u0644"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 207
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0646\u0628\u0624\u0627\u062a"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0645\u0632\u0645\u0648\u0631 \u0627\u0644\u0645\u0633\u0627\u0621"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 208
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0635\u0628\u0627\u062d\u064a\u0629"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0641\u062a\u0631\u0629 \u0627\u0644\u0645\u0633\u0627\u0626\u064a\u0629"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 209
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0639\u0634\u064a\u0629"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0628\u0627\u0643\u0631"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 211
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0642\u062f\u0627\u0633"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 212
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0644\u0645\u0632\u0645\u0648\u0631"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 213
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string v6, ":"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v10, "\u0633\u0641\u0631"

    invoke-virtual {v1, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 214
    :cond_c
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v10, "\u0631\u0633\u0627\u0644\u0629"

    invoke-virtual {v1, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 215
    :cond_d
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v10, "\u0645\u0632\u0627\u0645\u064a\u0631"

    invoke-virtual {v1, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 216
    :cond_e
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v10, "\u0625\u0646\u062c\u064a\u0644"

    invoke-virtual {v1, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 217
    :cond_f
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v10, "\u0645\u0632\u0645\u0648\u0631"

    invoke-virtual {v1, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    .line 218
    :cond_10
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v6, "\u0627\u0646\u062c\u064a\u0644"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_5

    .line 229
    :cond_11
    invoke-virtual {v3, v7, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 230
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 231
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    iget-object v3, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    return-object v1

    .line 220
    :cond_12
    :goto_5
    invoke-virtual {v3, v12, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 221
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 222
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    const-string v3, "#FF002A"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    iget-object v3, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    return-object v1

    .line 236
    :cond_13
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isTitleOrComment()Z

    move-result v6

    if-eqz v6, :cond_14

    .line 238
    invoke-virtual {v3, v12, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 239
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 240
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getTitleOrComment()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object v3, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    return-object v1

    :cond_14
    const v6, 0x7f0c015a

    .line 251
    invoke-virtual {v3, v6, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 252
    invoke-virtual {v2, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v6, 0x7f0904cb

    .line 253
    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, 0x7f0904c9

    .line 254
    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Views/CustomCopticTextView;

    const v8, 0x7f0904c8

    .line 255
    invoke-virtual {v2, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const v12, 0x7f0904bd

    .line 256
    invoke-virtual {v2, v12}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    .line 258
    rem-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_15

    .line 259
    const-string v1, "#ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    goto :goto_6

    .line 261
    :cond_15
    const-string v1, "#c5c4c4"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 263
    :goto_6
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabic:Z

    if-eqz v1, :cond_17

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isArabicFound()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getArabicText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_17

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getArabicText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_7

    .line 266
    :cond_16
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 267
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getArabicText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 264
    :cond_17
    :goto_7
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 270
    :goto_8
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabicCoptic:Z

    const v13, 0x7f0904da

    if-eqz v1, :cond_19

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isArabicCopticFound()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getArabicCopticText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getArabicCopticText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_9

    .line 276
    :cond_18
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 277
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getArabicCopticText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 279
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabic:Z

    if-eqz v1, :cond_1a

    .line 280
    invoke-virtual {v2, v13}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_a

    .line 272
    :cond_19
    :goto_9
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 273
    invoke-virtual {v2, v13}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    .line 283
    :cond_1a
    :goto_a
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isEnglish:Z

    const v13, 0x7f0904dc

    if-eqz v1, :cond_1e

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isEnglishFound()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getEnglishText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1e

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getEnglishText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_b

    .line 290
    :cond_1b
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabic:Z

    if-nez v1, :cond_1c

    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabicCoptic:Z

    if-nez v1, :cond_1c

    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isCoptic:Z

    if-eqz v1, :cond_1d

    .line 291
    :cond_1c
    invoke-virtual {v2, v13}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    .line 293
    :cond_1d
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 294
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getEnglishText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c

    .line 285
    :cond_1e
    :goto_b
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 286
    invoke-virtual {v2, v13}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    .line 297
    :goto_c
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isCoptic:Z

    if-eqz v1, :cond_2b

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->isCopticFound()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1f

    move-object/from16 v17, v4

    move v4, v11

    const v1, 0x7f0904db

    goto/16 :goto_10

    .line 303
    :cond_1f
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isCustomCoptic:Z

    const-string v14, "cs"

    const-string v15, "avva"

    const-string v13, ""

    const/4 v10, 0x0

    const-string v11, " "

    if-eqz v1, :cond_26

    .line 305
    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setVisibility(I)V

    .line 306
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    if-eqz v1, :cond_21

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 308
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 309
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltrCSAvva:Landroid/graphics/Typeface;

    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_d

    .line 311
    :cond_20
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltrAvva:Landroid/graphics/Typeface;

    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_d

    .line 314
    :cond_21
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltr:Landroid/graphics/Typeface;

    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 316
    :goto_d
    invoke-virtual {v5}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_25

    .line 317
    invoke-virtual {v3}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    const-string v9, "%"

    const-string v10, ">"

    move-object/from16 v16, v5

    const-string v5, " >"

    move-object/from16 v17, v4

    const/16 v4, 0x8

    if-ne v1, v4, :cond_23

    invoke-virtual {v6}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-ne v1, v4, :cond_23

    .line 318
    invoke-virtual {v12}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-ne v1, v4, :cond_23

    .line 321
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    if-eqz v1, :cond_22

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_22

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 323
    invoke-virtual/range {v16 .. v16}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v5, v10}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 324
    invoke-virtual {v1, v11, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v4, -0x430a3d71    # -0.03f

    .line 325
    invoke-virtual {v7, v4}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLetterSpacing(F)V

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x40800000    # 4.0f

    .line 326
    invoke-virtual {v7, v5, v4}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLineSpacing(FF)V

    .line 327
    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_f

    .line 331
    :cond_22
    invoke-virtual/range {v16 .. v16}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v5, v10}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 332
    invoke-virtual {v1, v11, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v4, -0x430a3d71    # -0.03f

    .line 333
    invoke-virtual {v7, v4}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLetterSpacing(F)V

    .line 334
    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_f

    .line 340
    :cond_23
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    if-eqz v1, :cond_24

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_24

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 342
    invoke-virtual/range {v16 .. v16}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v5, v10}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 343
    invoke-virtual {v1, v11, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v4, 0x3ca3d70a    # 0.02f

    .line 344
    invoke-virtual {v7, v4}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLetterSpacing(F)V

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x40800000    # 4.0f

    .line 345
    invoke-virtual {v7, v5, v4}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLineSpacing(FF)V

    .line 346
    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_f

    .line 350
    :cond_24
    invoke-virtual/range {v16 .. v16}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v5, v10}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 351
    invoke-virtual {v1, v11, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v4, 0x3ca3d70a    # 0.02f

    .line 352
    invoke-virtual {v7, v4}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLetterSpacing(F)V

    .line 353
    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_f

    :cond_25
    move-object/from16 v17, v4

    goto :goto_f

    :cond_26
    move-object/from16 v17, v4

    move-object/from16 v16, v5

    move v1, v9

    .line 361
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 363
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    if-eqz v1, :cond_28

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 364
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->fontId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 365
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltrCSAvva:Landroid/graphics/Typeface;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_e

    .line 367
    :cond_27
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltrAvva:Landroid/graphics/Typeface;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_e

    .line 370
    :cond_28
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->faceltr:Landroid/graphics/Typeface;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 372
    :goto_e
    invoke-virtual/range {v16 .. v16}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 373
    invoke-virtual/range {v16 .. v16}, Lcom/app/orsozoxi/KholgayBeans/khloagyContentItem;->getCopticText()Ljava/lang/String;

    move-result-object v1

    const-string v4, "    "

    invoke-virtual {v1, v4, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    :cond_29
    :goto_f
    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabic:Z

    if-nez v1, :cond_2a

    iget-boolean v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->isArabicCoptic:Z

    if-eqz v1, :cond_2c

    :cond_2a
    const v1, 0x7f0904db

    .line 378
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_11

    :cond_2b
    move-object/from16 v17, v4

    const v1, 0x7f0904db

    move v4, v11

    .line 298
    :goto_10
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 299
    invoke-virtual {v7, v4}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setVisibility(I)V

    .line 300
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 381
    :cond_2c
    :goto_11
    const-string v1, "#000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 382
    const-string v1, "#008080"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 383
    const-string v1, "#000080"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 384
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTextColor(I)V

    .line 385
    const-string v1, "#b23424"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 387
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    move-object/from16 v4, v17

    invoke-virtual {v4, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 388
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 389
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 390
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v7, v1}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTextSize(F)V

    .line 391
    iget-object v1, v0, Lcom/app/orsozoxi/Adapters/KholagAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v4, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setTextSize(F)V

    return-object v2
.end method
