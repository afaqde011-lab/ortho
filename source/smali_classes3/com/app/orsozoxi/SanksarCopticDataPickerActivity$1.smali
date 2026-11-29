.class Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;
.super Ljava/lang/Object;
.source "SanksarCopticDataPickerActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;

.field final synthetic val$copticDaysAdapter:Landroid/widget/ArrayAdapter;

.field final synthetic val$copticDaysAdapterLastMonth:Landroid/widget/ArrayAdapter;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;Landroid/widget/ArrayAdapter;Landroid/widget/ArrayAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->this$0:Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->val$copticDaysAdapterLastMonth:Landroid/widget/ArrayAdapter;

    iput-object p3, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->val$copticDaysAdapter:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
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

    const/16 p1, 0xc

    if-ne p3, p1, :cond_0

    .line 109
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->this$0:Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticDaysSpinner:Landroid/widget/Spinner;

    iget-object p2, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->val$copticDaysAdapterLastMonth:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 110
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->val$copticDaysAdapterLastMonth:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void

    .line 114
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->this$0:Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity;->copticDaysSpinner:Landroid/widget/Spinner;

    iget-object p2, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->val$copticDaysAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 115
    iget-object p1, p0, Lcom/app/orsozoxi/SanksarCopticDataPickerActivity$1;->val$copticDaysAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
