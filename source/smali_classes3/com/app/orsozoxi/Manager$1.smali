.class Lcom/app/orsozoxi/Manager$1;
.super Ljava/lang/Object;
.source "Manager.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Manager;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Manager;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Manager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/app/orsozoxi/Manager$1;->this$0:Lcom/app/orsozoxi/Manager;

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

    .line 91
    iget-object p1, p0, Lcom/app/orsozoxi/Manager$1;->this$0:Lcom/app/orsozoxi/Manager;

    const p2, 0x7f090014

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/Spinner;->setSelection(I)V

    const/4 p1, 0x1

    const/4 p2, 0x4

    if-eq p3, p1, :cond_3

    const/4 p1, 0x2

    const/4 p4, 0x5

    if-eq p3, p1, :cond_2

    const/4 p1, 0x3

    const/4 p5, 0x6

    if-eq p3, p1, :cond_4

    if-eq p3, p2, :cond_1

    if-eq p3, p4, :cond_0

    return-void

    :cond_0
    move p2, p5

    goto :goto_0

    :cond_1
    move p2, p4

    goto :goto_0

    :cond_2
    move p5, p4

    goto :goto_0

    :cond_3
    move p5, p2

    .line 114
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/Manager$1;->this$0:Lcom/app/orsozoxi/Manager;

    invoke-static {p1, p2, p5}, Lcom/app/orsozoxi/Manager;->access$000(Lcom/app/orsozoxi/Manager;II)V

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
