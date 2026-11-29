.class public Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SaintsSelectionAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/saints/SaintsSelectionAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ViewHolder"
.end annotation


# instance fields
.field checkArbaNaqos:Landroid/widget/CheckBox;

.field checkZoxology:Landroid/widget/CheckBox;

.field rowCell:Landroid/widget/LinearLayout;

.field rowScroll:Landroid/widget/HorizontalScrollView;

.field rowTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 39
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0903c1

    .line 40
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowTextView:Landroid/widget/TextView;

    const v0, 0x7f0900f4

    .line 41
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkZoxology:Landroid/widget/CheckBox;

    const v0, 0x7f0900f2

    .line 42
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->checkArbaNaqos:Landroid/widget/CheckBox;

    const v0, 0x7f0903c0

    .line 43
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowScroll:Landroid/widget/HorizontalScrollView;

    const v0, 0x7f0903bf

    .line 44
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/app/orsozoxi/saints/SaintsSelectionAdapter$ViewHolder;->rowCell:Landroid/widget/LinearLayout;

    return-void
.end method
