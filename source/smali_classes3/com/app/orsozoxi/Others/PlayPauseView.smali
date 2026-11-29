.class public Lcom/app/orsozoxi/Others/PlayPauseView;
.super Landroid/widget/ImageView;
.source "PlayPauseView.java"


# static fields
.field private static final COLOR:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/app/orsozoxi/Others/PlayPauseView;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final PLAY_PAUSE_ANIMATION_DURATION:J = 0xc8L


# instance fields
.field public isDrawCircle:Z

.field private mAnimatorSet:Landroid/animation/AnimatorSet;

.field private mBackgroundColor:I

.field private final mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

.field private mHeight:I

.field private mIsPlay:Z

.field private final mPaint:Landroid/graphics/Paint;

.field private final mPauseBackgroundColor:I

.field private final mPlayBackgroundColor:I

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 29
    new-instance v0, Lcom/app/orsozoxi/Others/PlayPauseView$1;

    const-class v1, Ljava/lang/Integer;

    const-string v2, "color"

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/PlayPauseView$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/app/orsozoxi/Others/PlayPauseView;->COLOR:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    .line 55
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 47
    iput-boolean v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->isDrawCircle:Z

    const/4 v2, 0x0

    .line 56
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Others/PlayPauseView;->setWillNotDraw(Z)V

    .line 58
    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    const v5, 0x7f04010d

    invoke-virtual {v4, v5, v3, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 61
    const-string v3, "#EE7429"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mBackgroundColor:I

    .line 62
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 63
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 64
    new-instance v0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    invoke-direct {v0, p1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    .line 65
    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 67
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mPauseBackgroundColor:I

    .line 68
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mPlayBackgroundColor:I

    .line 70
    sget-object v0, Lcom/app/orsozoxi/R$styleable;->PlayPause:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 71
    iget-boolean p2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->isDrawCircle:Z

    invoke-virtual {p1, v2, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->isDrawCircle:Z

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Others/PlayPauseView;)I
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/app/orsozoxi/Others/PlayPauseView;->getColor()I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Others/PlayPauseView;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->setColor(I)V

    return-void
.end method

.method private getColor()I
    .locals 1

    .line 106
    iget v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mBackgroundColor:I

    return v0
.end method

.method private setColor(I)V
    .locals 0

    .line 101
    iput p1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mBackgroundColor:I

    .line 102
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/PlayPauseView;->invalidate()V

    return-void
.end method


# virtual methods
.method public Pause()V
    .locals 6

    .line 165
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 166
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 169
    :cond_0
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    .line 170
    sget-object v0, Lcom/app/orsozoxi/Others/PlayPauseView;->COLOR:Landroid/util/Property;

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mPauseBackgroundColor:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 171
    iput-boolean v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mIsPlay:Z

    .line 172
    new-instance v2, Landroid/animation/ArgbEvaluator;

    invoke-direct {v2}, Landroid/animation/ArgbEvaluator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    .line 173
    iget-object v2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    iget-boolean v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mIsPlay:Z

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->setmIsPlay(Z)V

    .line 174
    iget-object v2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->getPausePlayAnimator()Landroid/animation/Animator;

    move-result-object v2

    .line 175
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v3, v4}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 176
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    const-wide/16 v4, 0xc8

    invoke-virtual {v3, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 177
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    const/4 v4, 0x2

    new-array v4, v4, [Landroid/animation/Animator;

    aput-object v0, v4, v1

    const/4 v0, 0x1

    aput-object v2, v4, v0

    invoke-virtual {v3, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 178
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public Play()V
    .locals 6

    .line 149
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 152
    :cond_0
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    .line 153
    sget-object v0, Lcom/app/orsozoxi/Others/PlayPauseView;->COLOR:Landroid/util/Property;

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mPlayBackgroundColor:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const/4 v1, 0x1

    .line 154
    iput-boolean v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mIsPlay:Z

    .line 155
    new-instance v2, Landroid/animation/ArgbEvaluator;

    invoke-direct {v2}, Landroid/animation/ArgbEvaluator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    .line 156
    iget-object v2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    iget-boolean v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mIsPlay:Z

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->setmIsPlay(Z)V

    .line 157
    iget-object v2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->getPausePlayAnimator()Landroid/animation/Animator;

    move-result-object v2

    .line 158
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v3, v4}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 159
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    const-wide/16 v4, 0xc8

    invoke-virtual {v3, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 160
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    const/4 v4, 0x2

    new-array v4, v4, [Landroid/animation/Animator;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    aput-object v2, v4, v1

    invoke-virtual {v3, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 161
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public isPlay()Z
    .locals 1

    .line 128
    iget-boolean v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mIsPlay:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 116
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 117
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mBackgroundColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    iget v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mWidth:I

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mHeight:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 119
    iget-boolean v2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->isDrawCircle:Z

    if-eqz v2, :cond_0

    .line 120
    iget v2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mWidth:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mHeight:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 76
    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 83
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;->onSizeChanged(IIII)V

    .line 84
    iget-object p3, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->setBounds(IIII)V

    .line 85
    iput p1, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mWidth:I

    .line 86
    iput p2, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mHeight:I

    .line 89
    new-instance p1, Lcom/app/orsozoxi/Others/PlayPauseView$2;

    invoke-direct {p1, p0}, Lcom/app/orsozoxi/Others/PlayPauseView$2;-><init>(Lcom/app/orsozoxi/Others/PlayPauseView;)V

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 p1, 0x1

    .line 96
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->setClipToOutline(Z)V

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseView;->mDrawable:Lcom/app/orsozoxi/Others/PlayPauseDrawable;

    if-eq p1, v0, :cond_1

    invoke-super {p0, p1}, Landroid/widget/ImageView;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
