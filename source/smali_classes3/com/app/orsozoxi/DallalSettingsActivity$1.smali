.class Lcom/app/orsozoxi/DallalSettingsActivity$1;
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

    .line 61
    iput-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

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

    .line 69
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const-string p2, "#FF0033"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopColor(Ljava/lang/String;)V

    .line 70
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopcol(I)V

    return-void

    :cond_0
    const/4 p1, 0x1

    if-ne p3, p1, :cond_1

    .line 74
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const-string p2, "#949494"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopColor(Ljava/lang/String;)V

    .line 75
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopcol(I)V

    return-void

    :cond_1
    const/4 p1, 0x2

    if-ne p3, p1, :cond_2

    .line 79
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const-string p2, "#FFFFFF"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopColor(Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopcol(I)V

    return-void

    :cond_2
    const/4 p1, 0x3

    if-ne p3, p1, :cond_3

    .line 84
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const-string p2, "#EEEE00"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopColor(Ljava/lang/String;)V

    .line 85
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopcol(I)V

    return-void

    :cond_3
    const/4 p1, 0x4

    if-ne p3, p1, :cond_4

    .line 89
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const-string p2, "#61B329"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopColor(Ljava/lang/String;)V

    .line 90
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopcol(I)V

    return-void

    :cond_4
    const/4 p1, 0x5

    if-ne p3, p1, :cond_5

    .line 94
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const-string p2, "#6600FF"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopColor(Ljava/lang/String;)V

    .line 95
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopcol(I)V

    return-void

    :cond_5
    const/4 p1, 0x6

    if-ne p3, p1, :cond_6

    .line 99
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    const-string p2, "#FCB514"

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/AlamSettings;->setCopColor(Ljava/lang/String;)V

    .line 100
    iget-object p1, p0, Lcom/app/orsozoxi/DallalSettingsActivity$1;->this$0:Lcom/app/orsozoxi/DallalSettingsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/DallalSettingsActivity;->access$000(Lcom/app/orsozoxi/DallalSettingsActivity;)Lcom/app/orsozoxi/Beans/AlamSettings;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Beans/AlamSettings;->setSpcopcol(I)V

    :cond_6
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
