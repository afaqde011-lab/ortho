.class public Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;
.super Landroid/widget/ArrayAdapter;
.source "ShowHighLightsAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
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
            "Ljava/lang/String;",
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
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 29
    iput p2, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->resource:I

    .line 30
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iput-object p2, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 31
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->context:Landroid/content/Context;

    .line 32
    iput-object p3, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->searchResultBeans:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 37
    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->inflater:Landroid/view/LayoutInflater;

    iget p3, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->resource:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    .line 38
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 39
    new-instance p3, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p3}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    const v0, 0x7f090494

    .line 40
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 41
    iget-object v1, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->context:Landroid/content/Context;

    invoke-virtual {p3, v1}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 42
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    new-instance p1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object p3, p0, Lcom/app/orsozoxi/Adapters/ShowHighLightsAdapter;->context:Landroid/content/Context;

    const-class v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {p1, p3, v1}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 45
    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const/4 p3, -0x1

    if-eqz p1, :cond_1

    .line 48
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result p1

    if-nez p1, :cond_0

    .line 49
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2

    :cond_0
    const/high16 p1, -0x1000000

    .line 51
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2

    .line 54
    :cond_1
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p2
.end method
