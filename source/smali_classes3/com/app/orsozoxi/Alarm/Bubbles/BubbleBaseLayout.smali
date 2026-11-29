.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;
.super Landroid/widget/FrameLayout;
.source "BubbleBaseLayout.java"


# instance fields
.field private layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method getLayoutCoordinator()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    return-object v0
.end method

.method public getViewParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->params:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method getWindowManager()Landroid/view/WindowManager;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->windowManager:Landroid/view/WindowManager;

    return-object v0
.end method

.method public setLayoutCoordinator(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->layoutCoordinator:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    return-void
.end method

.method public setViewParams(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->params:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method

.method public setWindowManager(Landroid/view/WindowManager;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->windowManager:Landroid/view/WindowManager;

    return-void
.end method
