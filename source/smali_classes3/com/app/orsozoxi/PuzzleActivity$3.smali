.class Lcom/app/orsozoxi/PuzzleActivity$3;
.super Ljava/lang/Object;
.source "PuzzleActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/PuzzleActivity;->toggleShowNumbers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/PuzzleActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/PuzzleActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 521
    iput-object p1, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 525
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/PuzzleActivity;->access$000(Lcom/app/orsozoxi/PuzzleActivity;)Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getShowNumbers()Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object v0

    .line 526
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/PuzzleActivity;->intToShowNumbers(I)Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object p2

    if-eq p2, v0, :cond_1

    .line 530
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/PuzzleActivity;->access$000(Lcom/app/orsozoxi/PuzzleActivity;)Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->setShowNumbers(Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;)V

    .line 531
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-virtual {v1}, Lcom/app/orsozoxi/PuzzleActivity;->updateMenuShowNumbers()V

    .line 532
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/PuzzleActivity;->access$000(Lcom/app/orsozoxi/PuzzleActivity;)Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->invalidate()V

    .line 534
    sget-object v1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->NONE:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/PuzzleActivity;->access$100(Lcom/app/orsozoxi/PuzzleActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 536
    iget-object p2, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    const v0, 0x7f1204aa

    invoke-static {p2, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 537
    iget-object p2, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/app/orsozoxi/PuzzleActivity;->access$102(Lcom/app/orsozoxi/PuzzleActivity;Z)Z

    goto :goto_0

    .line 539
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->NONE:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    if-ne p2, v0, :cond_1

    .line 541
    iget-object p2, p0, Lcom/app/orsozoxi/PuzzleActivity$3;->this$0:Lcom/app/orsozoxi/PuzzleActivity;

    const v0, 0x7f1204ab

    invoke-static {p2, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 545
    :cond_1
    :goto_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
