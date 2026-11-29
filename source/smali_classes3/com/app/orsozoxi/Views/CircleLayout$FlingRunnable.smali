.class Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;
.super Ljava/lang/Object;
.source "CircleLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Views/CircleLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FlingRunnable"
.end annotation


# instance fields
.field private angleDelay:F

.field private isFirstForwarding:Z

.field final synthetic this$0:Lcom/app/orsozoxi/Views/CircleLayout;

.field private velocity:F

.field private wasBigEnough:Z


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Views/CircleLayout;F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    const/4 v0, 0x1

    .line 584
    invoke-direct {p0, p1, p2, v0}, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;-><init>(Lcom/app/orsozoxi/Views/CircleLayout;FZ)V

    return-void
.end method

.method public constructor <init>(Lcom/app/orsozoxi/Views/CircleLayout;FZ)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 587
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 580
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->isFirstForwarding:Z

    const/4 v1, 0x0

    .line 581
    iput-boolean v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->wasBigEnough:Z

    .line 588
    iput p2, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    const/16 v1, 0x168

    .line 589
    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildCount()I

    move-result v2

    div-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->angleDelay:F

    .line 590
    iput-boolean p3, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->isFirstForwarding:Z

    .line 592
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    cmpl-float p2, p2, p3

    if-lez p2, :cond_0

    .line 593
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->wasBigEnough:Z

    .line 594
    invoke-static {p1, p0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1702(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;)Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    :cond_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 599
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1800(Lcom/app/orsozoxi/Views/CircleLayout;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 600
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1400(Lcom/app/orsozoxi/Views/CircleLayout;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 601
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 602
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x43480000    # 200.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1900(Lcom/app/orsozoxi/Views/CircleLayout;)F

    move-result v0

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    .line 603
    invoke-static {v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2000(Lcom/app/orsozoxi/Views/CircleLayout;)F

    move-result v1

    sub-float/2addr v0, v1

    .line 602
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->angleDelay:F

    rem-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_0

    goto :goto_0

    .line 610
    :cond_0
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->wasBigEnough:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    .line 611
    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1700(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    move-result-object v0

    if-ne v0, p0, :cond_4

    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    .line 612
    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1900(Lcom/app/orsozoxi/Views/CircleLayout;)F

    move-result v0

    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2000(Lcom/app/orsozoxi/Views/CircleLayout;)F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v2, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->angleDelay:F

    rem-float/2addr v0, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4

    .line 614
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2400(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 615
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1200(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Views/CircleImageView;

    .line 616
    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2400(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;

    move-result-object v1

    .line 618
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/CircleImageView;->getName()Ljava/lang/String;

    move-result-object v2

    .line 617
    invoke-interface {v1, v0, v2}, Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;->onRotationFinished(Landroid/view/View;Ljava/lang/String;)V

    return-void

    .line 605
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2100(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2200(Lcom/app/orsozoxi/Views/CircleLayout;F)V

    .line 606
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2300(Lcom/app/orsozoxi/Views/CircleLayout;)F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    .line 608
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Views/CircleLayout;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 623
    :cond_2
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->isFirstForwarding:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    .line 624
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->isFirstForwarding:Z

    .line 625
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    .line 626
    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1200(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Views/CircleImageView;

    const/4 v2, 0x1

    .line 625
    invoke-static {v0, v1, v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1300(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleImageView;Z)V

    return-void

    .line 631
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2100(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2200(Lcom/app/orsozoxi/Views/CircleLayout;F)V

    .line 632
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$2300(Lcom/app/orsozoxi/Views/CircleLayout;)F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->velocity:F

    .line 634
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Views/CircleLayout;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method
