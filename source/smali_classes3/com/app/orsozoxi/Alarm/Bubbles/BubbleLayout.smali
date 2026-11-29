.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;
.super Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;
.source "BubbleLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;
    }
.end annotation


# instance fields
.field private initialTouchX:F

.field private initialTouchY:F

.field private initialX:I

.field private initialY:I

.field private onBubbleRemoveListener:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initializeView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 54
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initializeView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 59
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initializeView()V

    return-void
.end method

.method private initializeView()V
    .locals 1

    const/4 v0, 0x1

    .line 69
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->setClickable(Z)V

    return-void
.end method

.method private playAnimation()V
    .locals 2

    .line 113
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 115
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x7f020000

    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    check-cast v0, Landroid/animation/AnimatorSet;

    .line 116
    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 117
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    :cond_0
    return-void
.end method


# virtual methods
.method public notifyBubbleRemoved()V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->onBubbleRemoveListener:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;->onBubbleRemoved(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 74
    invoke-super {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->onAttachedToWindow()V

    .line 75
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->playAnimation()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    if-eqz p1, :cond_3

    .line 82
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    iget v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialX:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialTouchX:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    add-int/2addr v0, v1

    .line 93
    iget v1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialY:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v3, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialTouchY:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    add-int/2addr v1, v2

    .line 94
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 95
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 96
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-interface {v2, p0, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getLayoutCoordinator()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 98
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getLayoutCoordinator()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->HideScroll(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    .line 99
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getLayoutCoordinator()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v2

    invoke-virtual {v2, p0, v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->notifyBubblePositionChanged(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;II)V

    goto :goto_0

    .line 103
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getLayoutCoordinator()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 104
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getLayoutCoordinator()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->notifyBubbleRelease(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    goto :goto_0

    .line 84
    :cond_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialX:I

    .line 85
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialY:I

    .line 86
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialTouchX:F

    .line 87
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->initialTouchY:F

    .line 109
    :cond_3
    :goto_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setOnBubbleRemoveListener(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->onBubbleRemoveListener:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout$OnBubbleRemoveListener;

    return-void
.end method
