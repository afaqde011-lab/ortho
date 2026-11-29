.class public Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SaintsSelectionAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/saints/SaintsCurrentSelections;",
            ">;"
        }
    .end annotation
.end field

.field private final scrollManager:Lcom/app/orsozoxi/saints/ScrollSyncManager;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/app/orsozoxi/saints/ScrollSyncManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/saints/SaintsCurrentSelections;",
            ">;",
            "Lcom/app/orsozoxi/saints/ScrollSyncManager;",
            ")V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;->items:Ljava/util/List;

    .line 28
    iput-object p2, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;->scrollManager:Lcom/app/orsozoxi/saints/ScrollSyncManager;

    return-void
.end method

.method static synthetic lambda$onBindViewHolder$0(Lcom/app/orsozoxi/saints/SaintsCurrentSelections;Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;Landroid/view/View;)V
    .locals 0

    .line 99
    iget-object p1, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setZoxologyAdded(Z)V

    return-void
.end method

.method static synthetic lambda$onBindViewHolder$1(Lcom/app/orsozoxi/saints/SaintsCurrentSelections;Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;Landroid/view/View;)V
    .locals 0

    .line 100
    iget-object p1, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->setArbaNaqosAdded(Z)V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 21
    check-cast p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;->onBindViewHolder(Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;I)V
    .locals 5

    .line 57
    iget-object v0, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;

    .line 60
    rem-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    .line 61
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowCell:Landroid/widget/LinearLayout;

    const-string v1, "#ffffff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    goto :goto_0

    .line 63
    :cond_0
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowCell:Landroid/widget/LinearLayout;

    const-string v1, "#c5c4c4"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 67
    :goto_0
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->getSaintName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAdded()Z

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 71
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAdded()Z

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 73
    invoke-virtual {v0}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isDefaultZoxology()Z

    move-result p2

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_1

    .line 75
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    invoke-virtual {p2, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 76
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 77
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_2

    .line 81
    :cond_1
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    invoke-virtual {p2, v2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 82
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAvailable()Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v1

    :goto_1
    invoke-virtual {p2, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 85
    :goto_2
    invoke-virtual {v0}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isDefaultArbaNaqos()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 87
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 88
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    invoke-virtual {p2, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 89
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    invoke-virtual {p2, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_3

    .line 93
    :cond_3
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    invoke-virtual {p2, v2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 94
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAvailable()Z

    move-result v2

    if-eqz v2, :cond_4

    move v1, v3

    :cond_4
    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 99
    :goto_3
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    new-instance v1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/saints/SaintsCurrentSelections;Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    new-instance v1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p1}, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/app/orsozoxi/saints/SaintsCurrentSelections;Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object p2, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p2}, Landroid/widget/HorizontalScrollView;->isInEditMode()Z

    move-result p2

    if-nez p2, :cond_5

    .line 105
    iget-object p2, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;->scrollManager:Lcom/app/orsozoxi/saints/ScrollSyncManager;

    iget-object p1, p1, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/saints/ScrollSyncManager;->registerScrollView(Landroid/widget/HorizontalScrollView;)V

    :cond_5
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 21
    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;
    .locals 2

    .line 50
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0166

    const/4 v1, 0x0

    .line 51
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 52
    new-instance p2, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;

    invoke-direct {p2, p1}, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
