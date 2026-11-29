.class public Lcom/app/orsozoxi/Views/ClickListenerForScrolling;
.super Ljava/lang/Object;
.source "ClickListenerForScrolling.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private menu:Landroid/view/View;

.field private menuOut:Z

.field private scrollView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView;Landroid/view/View;)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->menuOut:Z

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->scrollView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    .line 15
    iput-object p2, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->menu:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 20
    iget-object p1, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->menu:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    .line 21
    iget-object v0, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->menu:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 24
    iget-object v0, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->scrollView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    iget-boolean v2, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->menuOut:Z

    if-nez v2, :cond_0

    move p1, v1

    :cond_0
    invoke-virtual {v0, p1, v1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->smoothScrollTo(II)V

    .line 25
    iget-boolean p1, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->menuOut:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->menuOut:Z

    .line 26
    iget-object v0, p0, Lcom/app/orsozoxi/Views/ClickListenerForScrolling;->scrollView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView;->setMenuOpen(Z)V

    return-void
.end method
