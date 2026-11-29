.class Lcom/app/orsozoxi/MainActivity_dallal$2$2;
.super Ljava/lang/Object;
.source "MainActivity_dallal.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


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

    .line 170
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_dallal$2;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_dallal;->access$200(Lcom/app/orsozoxi/MainActivity_dallal;)Landroid/widget/Spinner;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 176
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_dallal$2$2;->this$1:Lcom/app/orsozoxi/MainActivity_dallal$2;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_dallal$2;->this$0:Lcom/app/orsozoxi/MainActivity_dallal;

    const v0, 0x7f0904df

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/MainActivity_dallal;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;

    const/4 v0, 0x0

    .line 177
    invoke-virtual {p1, v0, v0}, Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;->scrollTo(II)V

    return-void
.end method
