.class public Lcom/app/orsozoxi/Views/SizeCallbackForMenu;
.super Ljava/lang/Object;
.source "SizeCallbackForMenu.java"

# interfaces
.implements Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;


# instance fields
.field private btnSlide:Landroid/view/View;

.field private btnWidth:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SizeCallbackForMenu;->btnSlide:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public getViewSize(III[I)V
    .locals 2

    const/4 v0, 0x0

    .line 23
    aput p2, p4, v0

    const/4 v1, 0x1

    .line 24
    aput p3, p4, v1

    if-nez p1, :cond_0

    .line 27
    iget p1, p0, Lcom/app/orsozoxi/Views/SizeCallbackForMenu;->btnWidth:I

    add-int/lit8 p1, p1, 0x20

    sub-int/2addr p2, p1

    aput p2, p4, v0

    :cond_0
    return-void
.end method

.method public onGlobalLayout()V
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SizeCallbackForMenu;->btnSlide:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/SizeCallbackForMenu;->btnWidth:I

    return-void
.end method
