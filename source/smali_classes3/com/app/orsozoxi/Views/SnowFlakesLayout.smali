.class public Lcom/app/orsozoxi/Views/SnowFlakesLayout;
.super Landroid/widget/RelativeLayout;
.source "SnowFlakesLayout.java"


# instance fields
.field animateDuration:I

.field context:Landroid/content/Context;

.field enableAlphaFade:Z

.field enableRandomCurving:Z

.field generateSnowTiming:I

.field generator:Ljava/util/Random;

.field height:F

.field imageResourceID:I

.field mHandler:Landroid/os/Handler;

.field mainCountdownSnowTimer:Landroid/os/CountDownTimer;

.field shouldRandomSnowSize:Z

.field final snowFlakeYInitializePosition:I

.field snowMaxSize:I

.field snowMinSize:I

.field wholeAnimateTiming:I

.field width:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x2710

    .line 32
    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    const v0, 0x493e0

    .line 33
    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->wholeAnimateTiming:I

    const/16 v0, 0x3e8

    .line 34
    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generateSnowTiming:I

    const/16 v0, 0x28

    .line 36
    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMaxSize:I

    const/4 v0, 0x1

    .line 37
    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMinSize:I

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->shouldRandomSnowSize:Z

    .line 39
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableRandomCurving:Z

    .line 40
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableAlphaFade:Z

    const/16 v0, -0x1e

    .line 41
    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowFlakeYInitializePosition:I

    .line 43
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generator:Ljava/util/Random;

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->mHandler:Landroid/os/Handler;

    .line 47
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x2710

    .line 32
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    const p2, 0x493e0

    .line 33
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->wholeAnimateTiming:I

    const/16 p2, 0x3e8

    .line 34
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generateSnowTiming:I

    const/16 p2, 0x28

    .line 36
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMaxSize:I

    const/4 p2, 0x1

    .line 37
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMinSize:I

    const/4 p2, 0x0

    .line 38
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->shouldRandomSnowSize:Z

    .line 39
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableRandomCurving:Z

    .line 40
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableAlphaFade:Z

    const/16 p2, -0x1e

    .line 41
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowFlakeYInitializePosition:I

    .line 43
    new-instance p2, Ljava/util/Random;

    invoke-direct {p2}, Ljava/util/Random;-><init>()V

    iput-object p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generator:Ljava/util/Random;

    .line 44
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->mHandler:Landroid/os/Handler;

    .line 53
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x2710

    .line 32
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    const p2, 0x493e0

    .line 33
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->wholeAnimateTiming:I

    const/16 p2, 0x3e8

    .line 34
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generateSnowTiming:I

    const/16 p2, 0x28

    .line 36
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMaxSize:I

    const/4 p2, 0x1

    .line 37
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMinSize:I

    const/4 p2, 0x0

    .line 38
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->shouldRandomSnowSize:Z

    .line 39
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableRandomCurving:Z

    .line 40
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableAlphaFade:Z

    const/16 p2, -0x1e

    .line 41
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowFlakeYInitializePosition:I

    .line 43
    new-instance p2, Ljava/util/Random;

    invoke-direct {p2}, Ljava/util/Random;-><init>()V

    iput-object p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generator:Ljava/util/Random;

    .line 44
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->mHandler:Landroid/os/Handler;

    .line 58
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/16 p2, 0x2710

    .line 32
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    const p2, 0x493e0

    .line 33
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->wholeAnimateTiming:I

    const/16 p2, 0x3e8

    .line 34
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generateSnowTiming:I

    const/16 p2, 0x28

    .line 36
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMaxSize:I

    const/4 p2, 0x1

    .line 37
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMinSize:I

    const/4 p2, 0x0

    .line 38
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->shouldRandomSnowSize:Z

    .line 39
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableRandomCurving:Z

    .line 40
    iput-boolean p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableAlphaFade:Z

    const/16 p2, -0x1e

    .line 41
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowFlakeYInitializePosition:I

    .line 43
    new-instance p2, Ljava/util/Random;

    invoke-direct {p2}, Ljava/util/Random;-><init>()V

    iput-object p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generator:Ljava/util/Random;

    .line 44
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->mHandler:Landroid/os/Handler;

    .line 64
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Views/SnowFlakesLayout;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->showSnow()V

    return-void
.end method

.method private showSnow()V
    .locals 8

    .line 107
    new-instance v6, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->context:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 108
    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 109
    iget v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->imageResourceID:I

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 110
    iget v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMaxSize:I

    .line 112
    iget-boolean v2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->shouldRandomSnowSize:Z

    if-eqz v2, :cond_0

    .line 113
    iget-object v2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generator:Ljava/util/Random;

    invoke-virtual {v2, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    iget v2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMinSize:I

    add-int/2addr v1, v2

    :cond_0
    move v2, v1

    .line 117
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 118
    iget-object v2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generator:Ljava/util/Random;

    iget v4, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->width:F

    float-to-int v4, v4

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 119
    iget v4, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->width:F

    int-to-float v1, v1

    sub-float/2addr v4, v1

    int-to-float v1, v2

    sub-float/2addr v4, v1

    float-to-int v1, v4

    invoke-virtual {v3, v1, v0, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 120
    invoke-virtual {p0, v6, v3}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v7, Landroid/view/animation/AnimationSet;

    invoke-direct {v7, v0}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 122
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    const/high16 v1, -0x3e100000    # -30.0f

    iget v2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->height:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 123
    iget v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 124
    invoke-virtual {v7, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 126
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableRandomCurving:Z

    if-eqz v0, :cond_1

    .line 127
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generator:Ljava/util/Random;

    const/16 v1, 0xb4

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x5a

    .line 128
    new-instance v1, Landroid/view/animation/RotateAnimation;

    const/4 v2, 0x0

    int-to-float v0, v0

    invoke-direct {v1, v2, v0}, Landroid/view/animation/RotateAnimation;-><init>(FF)V

    .line 129
    iget v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    div-int/lit8 v0, v0, 0xa

    int-to-long v4, v0

    invoke-virtual {v1, v4, v5}, Landroid/view/animation/RotateAnimation;->setStartOffset(J)V

    .line 130
    iget v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    int-to-long v4, v0

    invoke-virtual {v1, v4, v5}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 131
    invoke-virtual {v7, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 135
    :cond_1
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableAlphaFade:Z

    if-eqz v0, :cond_2

    .line 136
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const v1, 0x3e99999a    # 0.3f

    invoke-direct {v0, v3, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 137
    iget v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 138
    invoke-virtual {v7, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 140
    :cond_2
    new-instance v0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;

    iget v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    int-to-long v2, v1

    const-wide/16 v4, 0x3e8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;-><init>(Lcom/app/orsozoxi/Views/SnowFlakesLayout;JJLandroid/widget/ImageView;)V

    .line 149
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;->start()Landroid/os/CountDownTimer;

    move-result-object v0

    const v1, 0x7f090461

    .line 150
    invoke-virtual {v6, v1, v0}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 151
    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 152
    invoke-virtual {v7}, Landroid/view/animation/AnimationSet;->startNow()V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 3

    .line 97
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 98
    iget-object v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->context:Landroid/content/Context;

    const-string/jumbo v2, "window"

    .line 99
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 100
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 101
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    iput v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->height:F

    .line 102
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->width:F

    const v0, 0x7f08032e

    .line 103
    iput v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->imageResourceID:I

    return-void
.end method

.method public setAnimateDuration(I)V
    .locals 0

    .line 80
    iput p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->animateDuration:I

    return-void
.end method

.method public setEnableAlphaFade(Z)V
    .locals 0

    .line 68
    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableAlphaFade:Z

    return-void
.end method

.method public setEnableRandomCurving(Z)V
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->enableRandomCurving:Z

    return-void
.end method

.method public setGenerateSnowTiming(I)V
    .locals 0

    .line 84
    iput p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generateSnowTiming:I

    return-void
.end method

.method public setImageResourceID(I)V
    .locals 0

    .line 72
    iput p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->imageResourceID:I

    return-void
.end method

.method public setRandomSnowSizeRange(II)V
    .locals 1

    const/4 v0, 0x1

    .line 87
    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->shouldRandomSnowSize:Z

    .line 88
    iput p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMaxSize:I

    .line 89
    iput p2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->snowMinSize:I

    return-void
.end method

.method public setWholeAnimateTiming(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->wholeAnimateTiming:I

    return-void
.end method

.method public startSnowing()V
    .locals 6

    .line 156
    new-instance v0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$2;

    iget v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->wholeAnimateTiming:I

    int-to-long v2, v1

    iget v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->generateSnowTiming:I

    int-to-long v4, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/app/orsozoxi/Views/SnowFlakesLayout$2;-><init>(Lcom/app/orsozoxi/Views/SnowFlakesLayout;JJ)V

    .line 168
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout$2;->start()Landroid/os/CountDownTimer;

    move-result-object v0

    iput-object v0, v1, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->mainCountdownSnowTimer:Landroid/os/CountDownTimer;

    return-void
.end method

.method public stopSnowing()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->mainCountdownSnowTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 173
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/app/orsozoxi/Views/SnowFlakesLayout$3;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout$3;-><init>(Lcom/app/orsozoxi/Views/SnowFlakesLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
