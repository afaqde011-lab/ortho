.class Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$1;
.super Ljava/lang/Object;
.source "ApsalmodyMultiSelectListFavouriteActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 62
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;->access$000(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;)Landroid/widget/ArrayAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    .line 63
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->toggleChecked()V

    .line 65
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;

    .line 66
    invoke-virtual {p2}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectViewHolder;->getCheckBox()Landroid/widget/CheckBox;

    move-result-object p2

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->isChecked()Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
