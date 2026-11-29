.class Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "CircleLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Views/CircleLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Views/CircleLayout;


# direct methods
.method private constructor <init>(Lcom/app/orsozoxi/Views/CircleLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 449
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleLayout$1;)V
    .locals 0

    .line 449
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;-><init>(Lcom/app/orsozoxi/Views/CircleLayout;)V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 6

    .line 453
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$100(Lcom/app/orsozoxi/Views/CircleLayout;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 457
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$200(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v1

    const/4 v2, 0x2

    div-int/2addr v1, v2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    float-to-double v0, v0

    iget-object v3, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v3}, Lcom/app/orsozoxi/Views/CircleLayout;->access$300(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v3

    int-to-float v3, v3

    .line 458
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr v3, p1

    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {p1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$300(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result p1

    div-int/2addr p1, v2

    int-to-float p1, p1

    sub-float/2addr v3, p1

    float-to-double v3, v3

    .line 457
    invoke-static {v0, v1, v3, v4}, Lcom/app/orsozoxi/Views/CircleLayout;->access$400(DD)I

    move-result p1

    .line 459
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$200(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v1

    div-int/2addr v1, v2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    float-to-double v0, v0

    iget-object v3, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v3}, Lcom/app/orsozoxi/Views/CircleLayout;->access$300(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v3

    int-to-float v3, v3

    .line 460
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr v3, p2

    iget-object p2, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {p2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$300(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result p2

    div-int/2addr p2, v2

    int-to-float p2, p2

    sub-float/2addr v3, p2

    float-to-double v3, v3

    .line 459
    invoke-static {v0, v1, v3, v4}, Lcom/app/orsozoxi/Views/CircleLayout;->access$400(DD)I

    move-result p2

    const/4 v0, 0x1

    if-ne p1, v2, :cond_1

    if-ne p2, v2, :cond_1

    .line 463
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 464
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v1, v1, v3

    if-ltz v1, :cond_a

    :cond_1
    const/4 v1, 0x3

    if-ne p1, v1, :cond_2

    if-eq p2, v1, :cond_a

    :cond_2
    if-ne p1, v0, :cond_3

    if-eq p2, v1, :cond_a

    :cond_3
    const/4 v3, 0x4

    if-ne p1, v3, :cond_4

    if-ne p2, v3, :cond_4

    .line 467
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 468
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_a

    :cond_4
    if-ne p1, v2, :cond_5

    if-eq p2, v1, :cond_a

    :cond_5
    if-ne p1, v1, :cond_6

    if-eq p2, v2, :cond_a

    :cond_6
    if-ne p1, v1, :cond_7

    if-eq p2, v3, :cond_a

    :cond_7
    if-ne p1, v3, :cond_8

    if-eq p2, v1, :cond_a

    :cond_8
    if-ne p1, v2, :cond_9

    if-ne p2, v3, :cond_9

    iget-object v4, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    .line 471
    invoke-static {v4}, Lcom/app/orsozoxi/Views/CircleLayout;->access$500(Lcom/app/orsozoxi/Views/CircleLayout;)[Z

    move-result-object v4

    aget-boolean v4, v4, v1

    if-nez v4, :cond_a

    :cond_9
    if-ne p1, v3, :cond_b

    if-ne p2, v2, :cond_b

    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    .line 472
    invoke-static {p1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$500(Lcom/app/orsozoxi/Views/CircleLayout;)[Z

    move-result-object p1

    aget-boolean p1, p1, v1

    if-eqz p1, :cond_b

    .line 474
    :cond_a
    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    new-instance p2, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    const/high16 v2, -0x40800000    # -1.0f

    add-float/2addr p3, p4

    mul-float/2addr p3, v2

    invoke-direct {p2, v1, p3}, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;-><init>(Lcom/app/orsozoxi/Views/CircleLayout;F)V

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Views/CircleLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 478
    :cond_b
    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    new-instance p2, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    add-float/2addr p3, p4

    invoke-direct {p2, v1, p3}, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;-><init>(Lcom/app/orsozoxi/Views/CircleLayout;F)V

    .line 479
    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Views/CircleLayout;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 488
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$700(Lcom/app/orsozoxi/Views/CircleLayout;FF)I

    move-result v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$602(Lcom/app/orsozoxi/Views/CircleLayout;I)I

    .line 489
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$600(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_0

    .line 490
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$600(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$802(Lcom/app/orsozoxi/Views/CircleLayout;Landroid/view/View;)Landroid/view/View;

    .line 491
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$800(Lcom/app/orsozoxi/Views/CircleLayout;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    goto :goto_0

    .line 493
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$200(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    .line 494
    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$300(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    .line 496
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v4}, Lcom/app/orsozoxi/Views/CircleLayout;->access$900(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    add-float/2addr v4, v0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    .line 497
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v4}, Lcom/app/orsozoxi/Views/CircleLayout;->access$900(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float/2addr v0, v4

    cmpl-float v0, v3, v0

    if-lez v0, :cond_1

    .line 498
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v3, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v3}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1000(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v3, v2

    cmpg-float v0, v0, v3

    if-gez v0, :cond_1

    .line 499
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v3, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v3}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1000(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    sub-float/2addr v2, v3

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 500
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1100(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 501
    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {p1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1100(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;->onCenterClick()V

    return v1

    .line 507
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$800(Lcom/app/orsozoxi/Views/CircleLayout;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 508
    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {p1}, Lcom/app/orsozoxi/Views/CircleLayout;->access$800(Lcom/app/orsozoxi/Views/CircleLayout;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Views/CircleImageView;

    .line 509
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1200(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v0

    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$600(Lcom/app/orsozoxi/Views/CircleLayout;)I

    move-result v2

    const v3, 0x7f080090

    const v4, 0x7f09000d

    const/4 v5, 0x0

    if-eq v0, v2, :cond_3

    .line 510
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0, p1, v5}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1300(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleImageView;Z)V

    .line 511
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1400(Lcom/app/orsozoxi/Views/CircleLayout;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 512
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1500(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 513
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1500(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;

    move-result-object v0

    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$800(Lcom/app/orsozoxi/Views/CircleLayout;)Landroid/view/View;

    move-result-object v2

    .line 514
    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/CircleImageView;->getName()Ljava/lang/String;

    move-result-object v5

    .line 513
    invoke-interface {v0, v2, v5}, Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;->onItemSelected(Landroid/view/View;Ljava/lang/String;)V

    .line 517
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1600(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 518
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1600(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

    move-result-object v0

    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$800(Lcom/app/orsozoxi/Views/CircleLayout;)Landroid/view/View;

    move-result-object v2

    .line 519
    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/CircleImageView;->getName()Ljava/lang/String;

    move-result-object p1

    .line 518
    invoke-interface {v0, v2, p1}, Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;->onItemClick(Landroid/view/View;Ljava/lang/String;)V

    .line 520
    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/CircleLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_1

    .line 524
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0, p1, v5}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1300(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleImageView;Z)V

    .line 526
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1600(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 527
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/CircleLayout;->access$1600(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

    move-result-object v0

    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-static {v2}, Lcom/app/orsozoxi/Views/CircleLayout;->access$800(Lcom/app/orsozoxi/Views/CircleLayout;)Landroid/view/View;

    move-result-object v2

    .line 528
    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/CircleImageView;->getName()Ljava/lang/String;

    move-result-object p1

    .line 527
    invoke-interface {v0, v2, p1}, Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;->onItemClick(Landroid/view/View;Ljava/lang/String;)V

    .line 529
    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;->this$0:Lcom/app/orsozoxi/Views/CircleLayout;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/CircleLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_4
    :goto_1
    return v1

    .line 534
    :cond_5
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapUp(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
