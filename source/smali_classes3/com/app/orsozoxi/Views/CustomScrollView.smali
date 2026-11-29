.class public Lcom/app/orsozoxi/Views/CustomScrollView;
.super Landroid/widget/ScrollView;
.source "CustomScrollView.java"


# instance fields
.field parentPager:Landroidx/viewpager/widget/ViewPager;

.field touchX:F

.field touchY:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 15
    iput p1, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchX:F

    .line 16
    iput p1, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchY:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 15
    iput p1, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchX:F

    .line 16
    iput p1, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchY:F

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 35
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    goto :goto_0

    .line 41
    :cond_0
    iget v0, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x42200000    # 40.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 42
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 44
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->parentPager:Landroidx/viewpager/widget/ViewPager;

    if-nez v0, :cond_2

    const/4 p1, 0x0

    return p1

    .line 47
    :cond_2
    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_3
    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchX:F

    .line 53
    iput v0, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchY:F

    .line 56
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 37
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchX:F

    .line 38
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->touchY:F

    .line 39
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setParentPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CustomScrollView;->parentPager:Landroidx/viewpager/widget/ViewPager;

    return-void
.end method
