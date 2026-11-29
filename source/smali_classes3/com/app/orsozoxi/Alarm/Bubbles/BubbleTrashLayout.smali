.class public Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;
.super Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;
.source "BubbleTrashLayout.java"


# instance fields
.field private attachedToWindow:Z

.field private magnetismApplied:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->magnetismApplied:Z

    .line 36
    iput-boolean p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->attachedToWindow:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->magnetismApplied:Z

    .line 36
    iput-boolean p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->attachedToWindow:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2, p3}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->magnetismApplied:Z

    .line 36
    iput-boolean p1, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->attachedToWindow:Z

    return-void
.end method

.method private playAnimation(I)V
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 93
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object p1

    check-cast p1, Landroid/animation/AnimatorSet;

    const/4 v0, 0x0

    .line 94
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 95
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    :cond_0
    return-void
.end method


# virtual methods
.method applyMagnetism()V
    .locals 1

    .line 77
    iget-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->magnetismApplied:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->magnetismApplied:Z

    const v0, 0x7f020004

    .line 79
    invoke-direct {p0, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->playAnimation(I)V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 52
    invoke-super {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->attachedToWindow:Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 58
    invoke-super {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->attachedToWindow:Z

    return-void
.end method

.method releaseMagnetism()V
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->magnetismApplied:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->magnetismApplied:Z

    const v0, 0x7f020002

    .line 86
    invoke-direct {p0, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->playAnimation(I)V

    :cond_0
    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 64
    iget-boolean v0, p0, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->attachedToWindow:Z

    if-eqz v0, :cond_1

    .line 65
    invoke-virtual {p0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->getVisibility()I

    move-result v0

    if-eq p1, v0, :cond_1

    if-nez p1, :cond_0

    const v0, 0x7f020003

    .line 67
    invoke-direct {p0, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->playAnimation(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f020001

    .line 69
    invoke-direct {p0, v0}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleTrashLayout;->playAnimation(I)V

    .line 73
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Lcom/app/orsozoxi/Alarm/Bubbles/BubbleBaseLayout;->setVisibility(I)V

    return-void
.end method
