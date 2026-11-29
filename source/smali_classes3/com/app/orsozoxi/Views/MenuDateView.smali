.class public Lcom/app/orsozoxi/Views/MenuDateView;
.super Ljava/lang/Object;
.source "MenuDateView.java"


# instance fields
.field private menuButton:Landroid/widget/Button;

.field private menuView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView;Landroid/widget/Button;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p2, p0, Lcom/app/orsozoxi/Views/MenuDateView;->menuButton:Landroid/widget/Button;

    .line 11
    iput-object p1, p0, Lcom/app/orsozoxi/Views/MenuDateView;->menuView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    return-void
.end method


# virtual methods
.method public getMenuButton()Landroid/widget/Button;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/app/orsozoxi/Views/MenuDateView;->menuButton:Landroid/widget/Button;

    return-object v0
.end method

.method public getMenuView()Lcom/app/orsozoxi/Views/UKHorizontalScrollView;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/app/orsozoxi/Views/MenuDateView;->menuView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    return-object v0
.end method

.method public setMenuButton(Landroid/widget/Button;)V
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/app/orsozoxi/Views/MenuDateView;->menuButton:Landroid/widget/Button;

    return-void
.end method

.method public setMenuView(Lcom/app/orsozoxi/Views/UKHorizontalScrollView;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/app/orsozoxi/Views/MenuDateView;->menuView:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    return-void
.end method
