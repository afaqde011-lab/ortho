.class public final Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;
.super Ljava/lang/Object;
.source "BubblesLayoutCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator$Builder;
    }
.end annotation


# static fields
.field private static INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;


# instance fields
.field private bubblesService:Landroid/app/Service;

.field private trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;
    .locals 1

    .line 39
    invoke-static {}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->getInstance()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;Landroid/app/Service;)Landroid/app/Service;
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->bubblesService:Landroid/app/Service;

    return-object p1
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;)Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    return-object p1
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;Landroid/view/WindowManager;)Landroid/view/WindowManager;
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->windowManager:Landroid/view/WindowManager;

    return-object p1
.end method

.method private applyTrashMagnetismToBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 3

    .line 67
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->getTrashContent()Landroid/view/View;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    .line 69
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    .line 70
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    .line 71
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getMeasuredHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v0

    .line 72
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 73
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 74
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->windowManager:Landroid/view/WindowManager;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private checkIfBubbleIsOverTrash(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)Z
    .locals 7

    .line 79
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 80
    invoke-direct {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->getTrashContent()Landroid/view/View;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    .line 82
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    .line 83
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v3

    div-int/lit8 v4, v1, 0x2

    sub-int/2addr v3, v4

    .line 84
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v5

    add-int/2addr v5, v1

    add-int/2addr v5, v4

    .line 85
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v1

    div-int/lit8 v4, v2, 0x2

    sub-int/2addr v1, v4

    .line 86
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    add-int/2addr v0, v2

    add-int/2addr v0, v4

    .line 87
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getMeasuredWidth()I

    move-result v2

    .line 88
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getMeasuredHeight()I

    move-result v4

    .line 89
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v6

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr v2, v6

    .line 91
    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->getViewParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr v4, p1

    if-lt v6, v3, :cond_0

    if-gt v2, v5, :cond_0

    if-lt p1, v1, :cond_0

    if-gt v4, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private static getInstance()Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;
    .locals 1

    .line 46
    sget-object v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    if-nez v0, :cond_0

    .line 47
    new-instance v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    invoke-direct {v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    .line 49
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->INSTANCE:Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;

    return-object v0
.end method

.method private getTrashContent()Landroid/view/View;
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public HideScroll(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 1

    const v0, 0x7f0903d3

    .line 116
    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    const/16 v0, 0x8

    .line 117
    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    return-void
.end method

.method public notifyBubblePositionChanged(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;II)V
    .locals 0

    .line 55
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    if-eqz p2, :cond_1

    const/4 p3, 0x0

    .line 56
    invoke-virtual {p2, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setVisibility(I)V

    .line 57
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->checkIfBubbleIsOverTrash(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 58
    iget-object p2, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->applyMagnetism()V

    .line 59
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->applyTrashMagnetismToBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    return-void

    .line 61
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->releaseMagnetism()V

    :cond_1
    return-void
.end method

.method public notifyBubbleRelease(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    if-eqz v0, :cond_2

    .line 104
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->checkIfBubbleIsOverTrash(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 105
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->bubblesService:Landroid/app/Service;

    instance-of v1, v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    if-eqz v1, :cond_0

    .line 106
    check-cast v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitch;->removeBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    goto :goto_0

    .line 108
    :cond_0
    check-cast v0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->removeBubble(Lcom/app/orsozoxi/Alarm/Bubbles/BubbleLayout;)V

    .line 110
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubblesLayoutCoordinator;->trashView:Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->setVisibility(I)V

    :cond_2
    return-void
.end method
