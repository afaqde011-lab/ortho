.class Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$1;
.super Ljava/lang/Object;
.source "ApsalmodySaintsSelectionActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;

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

    .line 85
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$1;->this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->access$000(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)Landroid/widget/ArrayAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    .line 87
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->isByDefault()Z

    move-result p3

    if-nez p3, :cond_0

    .line 89
    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->toggleChecked()V

    .line 91
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectViewHolder;

    .line 92
    invoke-virtual {p2}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectViewHolder;->getCheckBox()Landroid/widget/CheckBox;

    move-result-object p2

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->isChecked()Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_0
    return-void
.end method
