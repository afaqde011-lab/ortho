.class Lcom/app/orsozoxi/MainActivity_sanksar$3$2;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$2;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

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

    .line 195
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$2;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    .line 196
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$2;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->loadData()V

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
