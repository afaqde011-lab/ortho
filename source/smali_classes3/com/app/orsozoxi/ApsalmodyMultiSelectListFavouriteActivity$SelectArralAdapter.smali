.class Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;
.super Landroid/widget/ArrayAdapter;
.source "ApsalmodyMultiSelectListFavouriteActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SelectArralAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;",
        ">;"
    }
.end annotation


# instance fields
.field private inflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;",
            ">;)V"
        }
    .end annotation

    const v0, 0x7f0c0171

    const v1, 0x7f0903c1

    .line 303
    invoke-direct {p0, p1, v0, v1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    .line 305
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 311
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    if-nez p2, :cond_0

    .line 319
    iget-object p2, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;->inflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c0171

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const p3, 0x7f0903c1

    .line 323
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v0, 0x7f090004

    .line 324
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 328
    new-instance v1, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;

    invoke-direct {v1, p3, v0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;-><init>(Landroid/widget/TextView;Landroid/widget/CheckBox;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 330
    new-instance v1, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter$1;-><init>(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 343
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;

    .line 344
    invoke-virtual {p3}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->getCheckBox()Landroid/widget/CheckBox;

    move-result-object v0

    .line 345
    invoke-virtual {p3}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->getTextView()Landroid/widget/TextView;

    move-result-object p3

    .line 350
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 352
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 353
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
