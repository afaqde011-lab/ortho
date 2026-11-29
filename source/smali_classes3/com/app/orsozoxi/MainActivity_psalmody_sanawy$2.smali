.class Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;
.super Ljava/lang/Object;
.source "MainActivity_psalmody_sanawy.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

.field final synthetic val$goToAgpya:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;Landroid/widget/Button;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 168
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    iput-object p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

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

    .line 174
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->spinner:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 175
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    invoke-static {p2}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->access$100(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Lcom/app/orsozoxi/KholgayBeans/kholagyItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->getKholagyIndexs()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;

    invoke-virtual {p1}, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->getId()Ljava/lang/String;

    move-result-object p1

    .line 176
    const-string p2, "108"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/16 p3, 0x8

    const/4 p4, 0x0

    if-eqz p2, :cond_0

    .line 179
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 180
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->access$200(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setVisibility(I)V

    .line 181
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    const p3, 0x7f12002f

    invoke-virtual {p2, p3}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

    new-instance p2, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$1;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$1;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 192
    :cond_0
    const-string p2, "100"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 195
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

    invoke-virtual {p1, p4}, Landroid/widget/Button;->setVisibility(I)V

    .line 196
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->access$200(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Views/NonScrollListView;->setVisibility(I)V

    .line 197
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    const p3, 0x7f120030

    invoke-virtual {p2, p3}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

    new-instance p2, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$2;

    invoke-direct {p2, p0}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2$2;-><init>(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 211
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->val$goToAgpya:Landroid/widget/Button;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 212
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->access$200(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)Lcom/app/orsozoxi/Views/NonScrollListView;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/app/orsozoxi/Views/NonScrollListView;->setVisibility(I)V

    .line 214
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy$2;->this$0:Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;->access$300(Lcom/app/orsozoxi/MainActivity_psalmody_sanawy;)V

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
