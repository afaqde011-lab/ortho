.class public Lcom/app/orsozoxi/Views/MyNestedScrollView;
.super Landroidx/core/widget/NestedScrollView;
.source "MyNestedScrollView.java"


# instance fields
.field private lastX:F

.field private lastY:F

.field private mInitialMotionX:F

.field private mInitialMotionY:F

.field private slop:I

.field private xDistance:F

.field private yDistance:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Landroidx/core/widget/NestedScrollView;-><init>(Landroid/content/Context;)V

    .line 23
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Views/MyNestedScrollView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Landroidx/core/widget/NestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 33
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Views/MyNestedScrollView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroidx/core/widget/NestedScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 38
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Views/MyNestedScrollView;->init(Landroid/content/Context;)V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 28
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledEdgeSlop()I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->slop:I

    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 46
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 47
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 48
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz v0, :cond_1

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 56
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    .line 57
    iget v4, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->xDistance:F

    iget v5, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->lastX:F

    sub-float v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v4, v5

    iput v4, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->xDistance:F

    .line 58
    iget v4, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->yDistance:F

    iget v5, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->lastY:F

    sub-float v5, v3, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    add-float/2addr v4, v5

    iput v4, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->yDistance:F

    .line 59
    iput v0, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->lastX:F

    .line 60
    iput v3, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->lastY:F

    .line 61
    iget v0, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->xDistance:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_2

    return v1

    :cond_1
    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->yDistance:F

    iput v0, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->xDistance:F

    .line 51
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->lastX:F

    .line 52
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/MyNestedScrollView;->lastY:F

    .line 65
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroidx/core/widget/NestedScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-ne p1, v2, :cond_3

    goto :goto_1

    :cond_3
    return v1

    :cond_4
    :goto_1
    const/4 p1, 0x1

    return p1
.end method
