.class public Lcom/app/orsozoxi/Views/UKHorizontalScrollView;
.super Landroid/widget/HorizontalScrollView;
.source "UKHorizontalScrollView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;,
        Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;
    }
.end annotation


# instance fields
.field private menuOpen:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 27
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->init(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method init(Landroid/content/Context;)V
    .locals 0

    const/4 p1, 0x0

    .line 42
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->setHorizontalFadingEdgeEnabled(Z)V

    .line 43
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->setVerticalFadingEdgeEnabled(Z)V

    return-void
.end method

.method public initViews([Landroid/view/View;ILcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;)V
    .locals 8

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/view/ViewGroup;

    .line 61
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 62
    aget-object v1, p1, v0

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 63
    aget-object v1, p1, v0

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 68
    :cond_0
    new-instance v2, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;

    move-object v3, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;-><init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView;Landroid/view/ViewGroup;[Landroid/view/View;ILcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;)V

    .line 70
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public isMenuOpen()Z
    .locals 1

    .line 21
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->menuOpen:Z

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setMenuOpen(Z)V
    .locals 0

    .line 17
    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->menuOpen:Z

    return-void
.end method
