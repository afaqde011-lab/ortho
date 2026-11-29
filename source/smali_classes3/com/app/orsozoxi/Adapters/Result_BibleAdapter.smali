.class public Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;
.super Landroid/widget/ArrayAdapter;
.source "Result_BibleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private inflater:Landroid/view/LayoutInflater;

.field private resource:I

.field private searchResultBeans:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;",
            ">;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 30
    iput p2, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->resource:I

    .line 31
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->context:Landroid/content/Context;

    .line 33
    iput-object p3, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->searchResultBeans:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 38
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->inflater:Landroid/view/LayoutInflater;

    iget p3, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->resource:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    .line 39
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;

    const p3, 0x7f090494

    .line 40
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 43
    invoke-virtual {p1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getAyahIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 45
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getBookName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getChapterName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0622\u064a\u0629 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 46
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09011c

    .line 47
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 48
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->context:Landroid/content/Context;

    const v2, 0x1030046

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 49
    invoke-virtual {p1}, Lcom/app/orsozoxi/BibleDataBase/BibleDataBase;->getAyah()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 54
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->context:Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 55
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->context:Landroid/content/Context;

    invoke-virtual {p1, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, -0x10000

    .line 59
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/Result_BibleAdapter;->context:Landroid/content/Context;

    const-class v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p3, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 61
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const/4 p3, -0x1

    if-eqz p1, :cond_1

    .line 64
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_0

    .line 65
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2

    :cond_0
    const/high16 p1, -0x1000000

    .line 67
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2

    .line 70
    :cond_1
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2
.end method
