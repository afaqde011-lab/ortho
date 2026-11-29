.class Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;
.super Ljava/lang/Object;
.source "MainActivity_kholagy_baker.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_kholagy_baker;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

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

    .line 184
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 185
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$100(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    .line 187
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$200(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Views/NonScrollListView;->setVisibility(I)V

    .line 189
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_baker$3;->this$0:Lcom/app/orsozoxi/MainActivity_kholagy_baker;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_kholagy_baker;->access$300(Lcom/app/orsozoxi/MainActivity_kholagy_baker;)V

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
