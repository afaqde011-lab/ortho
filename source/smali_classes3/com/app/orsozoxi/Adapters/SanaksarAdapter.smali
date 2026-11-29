.class public Lcom/app/orsozoxi/Adapters/SanaksarAdapter;
.super Landroid/widget/ArrayAdapter;
.source "SanaksarAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/app/orsozoxi/Beans/Bible;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private inflater:Landroid/view/LayoutInflater;

.field private resource:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/Bible;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 28
    iput p2, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->resource:I

    .line 29
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 30
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11

    .line 34
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->inflater:Landroid/view/LayoutInflater;

    iget p3, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->resource:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    .line 35
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/Beans/Bible;

    const v0, 0x7f090080

    .line 36
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 37
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0901c2

    .line 38
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 39
    iget-object v2, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->context:Landroid/content/Context;

    const v3, 0x1030046

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 40
    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    new-instance v2, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v2}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 43
    new-instance v3, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    iget-object v4, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;-><init>(Landroid/content/Context;)V

    .line 44
    invoke-virtual {v3}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->open()Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;

    .line 46
    invoke-virtual {v3}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->fetchAll()Landroid/database/Cursor;

    move-result-object v4

    .line 47
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 49
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    :cond_0
    const/4 v5, 0x1

    .line 51
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 53
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "aya"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "ayahh"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/app/orsozoxi/Beans/Bible;

    invoke-virtual {v8}, Lcom/app/orsozoxi/Beans/Bible;->getNick()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 56
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "equals"

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 58
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string/jumbo v7, "sim"

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/high16 v6, -0x10000

    .line 59
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    move v6, v5

    .line 62
    :cond_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-nez v5, :cond_0

    .line 64
    :cond_2
    invoke-virtual {v3}, Lcom/app/orsozoxi/Adapters/DBAdapter_highlightAgpya;->close()V

    .line 65
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2, p1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 66
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->context:Landroid/content/Context;

    invoke-virtual {v2, p1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-nez v6, :cond_5

    .line 72
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/SanaksarAdapter;->context:Landroid/content/Context;

    const-class v2, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p3, v2}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 73
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const/4 p3, -0x1

    if-eqz p1, :cond_4

    .line 76
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_3

    .line 78
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2

    :cond_3
    const/high16 p1, -0x1000000

    .line 82
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2

    .line 87
    :cond_4
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5
    return-object p2
.end method
