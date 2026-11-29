.class public Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;
.super Landroid/widget/BaseAdapter;
.source "PsalmodyAdapter.java"


# instance fields
.field private activity:Landroid/content/Context;

.field private faceltr:Landroid/graphics/Typeface;

.field private isArabic:Z

.field private isArabicCoptic:Z

.field private isCoptic:Z

.field private isCustomCoptic:Z

.field private psalmodyItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;ZZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;",
            ">;ZZZ)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isCustomCoptic:Z

    .line 31
    iput-object p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->psalmodyItems:Ljava/util/ArrayList;

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->activity:Landroid/content/Context;

    .line 33
    iput-boolean p5, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isArabicCoptic:Z

    .line 34
    iput-boolean p4, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isCoptic:Z

    .line 35
    iput-boolean p3, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isArabic:Z

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string p3, "ABRAAM_0.TTF"

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->faceltr:Landroid/graphics/Typeface;

    .line 39
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x1a

    if-lt p2, p4, :cond_0

    const/4 p2, 0x1

    .line 41
    iput-boolean p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isCustomCoptic:Z

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p1, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->faceltr:Landroid/graphics/Typeface;

    return-void

    .line 45
    :cond_0
    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isCustomCoptic:Z

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p1, p3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->faceltr:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->psalmodyItems:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->psalmodyItems:Ljava/util/ArrayList;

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
    .locals 16

    move-object/from16 v0, p0

    .line 79
    invoke-virtual/range {p3 .. p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 87
    iget-object v2, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->psalmodyItems:Ljava/util/ArrayList;

    move/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;

    .line 88
    new-instance v3, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v3}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v4, 0x7f0c015a

    const/4 v5, 0x0

    move-object/from16 v6, p3

    .line 90
    invoke-virtual {v1, v4, v6, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v4, 0x7f0904c4

    .line 91
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v6, 0x7f0904cb

    .line 92
    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, 0x7f0904c9

    .line 93
    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/app/orsozoxi/Views/CustomCopticTextView;

    const v8, 0x7f0904c8

    .line 94
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const v9, 0x7f0904bd

    .line 95
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    const/16 v10, 0x8

    .line 96
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 98
    iget-boolean v11, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isArabic:Z

    if-eqz v11, :cond_1

    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicText()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicText()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_0

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 102
    iget-object v11, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->faceltr:Landroid/graphics/Typeface;

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 103
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 99
    :cond_1
    :goto_0
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 106
    :goto_1
    iget-boolean v11, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isArabicCoptic:Z

    const v12, 0x7f0904da

    if-eqz v11, :cond_3

    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicCopticText()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_3

    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicCopticText()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_2

    .line 112
    :cond_2
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 113
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getArabicCopticText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    iget-boolean v11, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isArabic:Z

    if-eqz v11, :cond_4

    .line 116
    invoke-virtual {v1, v12}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 108
    :cond_3
    :goto_2
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 109
    invoke-virtual {v1, v12}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/view/View;->setVisibility(I)V

    .line 119
    :cond_4
    :goto_3
    iget-boolean v11, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isCoptic:Z

    if-eqz v11, :cond_a

    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_a

    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_5

    goto/16 :goto_5

    .line 125
    :cond_5
    iget-boolean v11, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isCustomCoptic:Z

    const-string v13, " "

    if-eqz v11, :cond_7

    .line 127
    invoke-virtual {v7, v5}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setVisibility(I)V

    .line 128
    iget-object v11, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->faceltr:Landroid/graphics/Typeface;

    invoke-virtual {v7, v11}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 130
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_8

    .line 131
    invoke-virtual {v4}, Landroid/widget/TextView;->getVisibility()I

    move-result v11

    const-string v14, "%"

    const-string v15, ">"

    const-string v12, " >"

    if-ne v11, v10, :cond_6

    invoke-virtual {v6}, Landroid/widget/TextView;->getVisibility()I

    move-result v11

    if-ne v11, v10, :cond_6

    .line 132
    invoke-virtual {v9}, Landroid/widget/TextView;->getVisibility()I

    move-result v9

    if-ne v9, v10, :cond_6

    .line 134
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v12, v15}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 135
    invoke-virtual {v9, v13, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const v10, -0x430a3d71    # -0.03f

    .line 136
    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLetterSpacing(F)V

    .line 137
    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 141
    :cond_6
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v12, v15}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 142
    invoke-virtual {v9, v13, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const v10, 0x3ca3d70a    # 0.02f

    .line 143
    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setLetterSpacing(F)V

    .line 144
    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 150
    :cond_7
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 151
    iget-object v9, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->faceltr:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 153
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_8

    .line 154
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->getCopticText()Ljava/lang/String;

    move-result-object v9

    const-string v10, "    "

    invoke-virtual {v9, v10, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    :cond_8
    :goto_4
    iget-boolean v9, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isArabic:Z

    if-nez v9, :cond_9

    iget-boolean v9, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->isArabicCoptic:Z

    if-eqz v9, :cond_b

    :cond_9
    const v9, 0x7f0904db

    .line 158
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    :cond_a
    :goto_5
    const v9, 0x7f0904db

    .line 120
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 121
    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setVisibility(I)V

    .line 122
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v10}, Landroid/view/View;->setVisibility(I)V

    .line 162
    :cond_b
    :goto_6
    const-string v5, "#31698a"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 163
    const-string v5, "#008080"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    const-string v5, "#000080"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTextColor(I)V

    .line 165
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    iget-object v5, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 168
    iget-object v4, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 169
    iget-object v4, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 170
    iget-object v4, v0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {v7, v3}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->setTextSize(F)V

    const v3, 0x7f090202

    .line 290
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 291
    invoke-virtual {v2}, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->isColored()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 292
    const-string v2, "#d3d3d3"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :cond_c
    return-object v1
.end method
