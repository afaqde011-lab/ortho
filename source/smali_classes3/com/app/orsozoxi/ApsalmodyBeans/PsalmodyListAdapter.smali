.class public Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;
.super Landroid/widget/BaseAdapter;
.source "PsalmodyListAdapter.java"


# instance fields
.field private activity:Landroid/content/Context;

.field private daysList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private favouriteList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "[I>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    iput-object p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->daysList:Ljava/util/ArrayList;

    .line 32
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->activity:Landroid/content/Context;

    .line 33
    iput-object p3, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->favouriteList:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->activity:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->daysList:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->daysList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->daysList:Ljava/util/ArrayList;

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
    .locals 3

    .line 57
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c015c

    const/4 v1, 0x0

    .line 58
    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    const p3, 0x7f0904ca

    .line 59
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 60
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->daysList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    new-instance v0, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v0}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 63
    iget-object v2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->activity:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p3, 0x7

    if-le p1, p3, :cond_0

    const p3, 0x7f0900b9

    .line 65
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    const v0, 0x7f0900d0

    .line 66
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v2, 0x7f0900b8

    .line 67
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 68
    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 69
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 70
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 71
    new-instance v1, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;

    invoke-direct {v1, p0, p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;-><init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;I)V

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    new-instance p3, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;

    invoke-direct {p3, p0, p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$2;-><init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;I)V

    invoke-virtual {v2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    new-instance p3, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;

    invoke-direct {p3, p0, p1}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$3;-><init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;I)V

    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object p2
.end method
