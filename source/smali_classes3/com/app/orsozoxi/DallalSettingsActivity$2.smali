.class Lcom/app/orsozoxi/DallalSettingsActivity$2;
.super Ljava/lang/Object;
.source "DallalSettingsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/DallalSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/DallalSettingsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/DallalSettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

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

    if-nez p3, :cond_0

    .line 118
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 119
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    return-void

    :cond_0
    const/4 p1, 0x1

    if-ne p3, p1, :cond_1

    .line 123
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 124
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    return-void

    :cond_1
    const/4 p1, 0x2

    if-ne p3, p1, :cond_2

    .line 128
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x41c80000    # 25.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 129
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    return-void

    :cond_2
    const/4 p1, 0x3

    if-ne p3, p1, :cond_3

    .line 133
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x41f00000    # 30.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 134
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    return-void

    :cond_3
    const/4 p1, 0x4

    if-ne p3, p1, :cond_4

    .line 138
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x420c0000    # 35.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 139
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    return-void

    :cond_4
    const/4 p1, 0x5

    if-ne p3, p1, :cond_5

    .line 143
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x42200000    # 40.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 144
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    return-void

    :cond_5
    const/4 p1, 0x6

    if-ne p3, p1, :cond_6

    .line 148
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x42340000    # 45.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 149
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    return-void

    :cond_6
    const/4 p1, 0x7

    if-ne p3, p1, :cond_7

    .line 153
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const/high16 p2, 0x42480000    # 50.0f

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopSize(F)V

    .line 154
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$2;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopfon(I)V

    :cond_7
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
