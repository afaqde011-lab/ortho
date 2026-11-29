.class Lcom/app/orsozoxi/AgpyaActivity$5$3;
.super Ljava/lang/Object;
.source "AgpyaActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AgpyaActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/AgpyaActivity$5;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AgpyaActivity$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 428
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5$3;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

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

    .line 433
    iget-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5$3;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p1, p1, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object p1, p1, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 434
    iget-object p2, p0, Lcom/app/orsozoxi/AgpyaActivity$5$3;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p2, p2, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object p2, p2, Lcom/app/orsozoxi/AgpyaActivity;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    .line 435
    iget-object p3, p0, Lcom/app/orsozoxi/AgpyaActivity$5$3;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object p3, p3, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {p3, p1, p2}, Lcom/app/orsozoxi/AgpyaActivity;->updatelist(II)V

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
