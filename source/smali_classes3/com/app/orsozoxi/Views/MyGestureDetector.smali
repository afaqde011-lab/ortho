.class public Lcom/app/orsozoxi/Views/MyGestureDetector;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "MyGestureDetector.java"


# instance fields
.field private menuView:Lcom/app/orsozoxi/Views/MenuDateView;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Views/MenuDateView;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 10
    iput-object p1, p0, Lcom/app/orsozoxi/Views/MyGestureDetector;->menuView:Lcom/app/orsozoxi/Views/MenuDateView;

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 15
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 22
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p4

    sub-float/2addr p3, p4

    .line 23
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sub-float/2addr p2, p1

    .line 25
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p1, p1, p3

    const/4 p3, 0x0

    if-lez p1, :cond_1

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-lez p1, :cond_0

    .line 27
    iget-object p1, p0, Lcom/app/orsozoxi/Views/MyGestureDetector;->menuView:Lcom/app/orsozoxi/Views/MenuDateView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/MenuDateView;->getMenuView()Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->isMenuOpen()Z

    move-result p1

    if-nez p1, :cond_1

    .line 28
    iget-object p1, p0, Lcom/app/orsozoxi/Views/MyGestureDetector;->menuView:Lcom/app/orsozoxi/Views/MenuDateView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/MenuDateView;->getMenuView()Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->setMenuOpen(Z)V

    .line 29
    iget-object p1, p0, Lcom/app/orsozoxi/Views/MyGestureDetector;->menuView:Lcom/app/orsozoxi/Views/MenuDateView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/MenuDateView;->getMenuButton()Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    goto :goto_0

    .line 33
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Views/MyGestureDetector;->menuView:Lcom/app/orsozoxi/Views/MenuDateView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/MenuDateView;->getMenuView()Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->isMenuOpen()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 34
    iget-object p1, p0, Lcom/app/orsozoxi/Views/MyGestureDetector;->menuView:Lcom/app/orsozoxi/Views/MenuDateView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/MenuDateView;->getMenuView()Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->setMenuOpen(Z)V

    .line 35
    iget-object p1, p0, Lcom/app/orsozoxi/Views/MyGestureDetector;->menuView:Lcom/app/orsozoxi/Views/MenuDateView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/MenuDateView;->getMenuButton()Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    :cond_1
    :goto_0
    return p3
.end method
