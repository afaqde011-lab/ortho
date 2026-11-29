.class Lcom/app/orsozoxi/MainActivity_dallal$2$5;
.super Ljava/lang/Object;
.source "MainActivity_dallal.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_dallal$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_dallal$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 231
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$5;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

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

    .line 237
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$5;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_dallal$2;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_dallal;->access$500(Lcom/app/orsozoxi/MainActivity_dallal;)Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Views/WrapContentHeightViewPager;->setCurrentItem(I)V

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
