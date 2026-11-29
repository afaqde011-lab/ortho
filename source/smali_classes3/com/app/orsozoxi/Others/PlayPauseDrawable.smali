.class public Lcom/app/orsozoxi/Others/PlayPauseDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PlayPauseDrawable.java"


# static fields
.field private static final PROGRESS:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/app/orsozoxi/Others/PlayPauseDrawable;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mBounds:Landroid/graphics/RectF;

.field private mHeight:F

.field private mIsPlay:Z

.field private final mLeftPauseBar:Landroid/graphics/Path;

.field private final mPaint:Landroid/graphics/Paint;

.field private mPauseBarDistance:F

.field private mPauseBarHeight:F

.field private mPauseBarWidth:F

.field private mProgress:F

.field private final mRightPauseBar:Landroid/graphics/Path;

.field private mWidth:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 20
    new-instance v0, Lcom/app/orsozoxi/Others/PlayPauseDrawable$1;

    const-class v1, Ljava/lang/Float;

    const-string v2, "progress"

    invoke-direct {v0, v1, v2}, Lcom/app/orsozoxi/Others/PlayPauseDrawable$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->PROGRESS:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 32
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    .line 33
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPaint:Landroid/graphics/Paint;

    .line 35
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mBounds:Landroid/graphics/RectF;

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    const/4 p1, 0x1

    .line 52
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 53
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, -0x1

    .line 54
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)F
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->getProgress()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Others/PlayPauseDrawable;F)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->setProgress(F)V

    return-void
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mIsPlay:Z

    return p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Others/PlayPauseDrawable;Z)Z
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mIsPlay:Z

    return p1
.end method

.method private getProgress()F
    .locals 1

    .line 147
    iget v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    return v0
.end method

.method private static lerp(FFF)F
    .locals 0

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private setProgress(F)V
    .locals 0

    .line 142
    iput p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    .line 143
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->invalidateSelf()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 72
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 73
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 76
    iget v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarDistance:F

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->lerp(FFF)F

    move-result v0

    .line 78
    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarWidth:F

    iget v3, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget v5, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    invoke-static {v1, v3, v5}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->lerp(FFF)F

    move-result v1

    .line 80
    iget v3, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    invoke-static {v2, v1, v3}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->lerp(FFF)F

    move-result v3

    mul-float v5, v1, v4

    add-float/2addr v5, v0

    add-float/2addr v0, v1

    .line 82
    iget v6, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    invoke-static {v5, v0, v6}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->lerp(FFF)F

    move-result v6

    .line 87
    iget-object v7, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    invoke-virtual {v7, v2, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 88
    iget-object v7, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    iget v8, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    neg-float v8, v8

    invoke-virtual {v7, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 89
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    iget v7, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    neg-float v7, v7

    invoke-virtual {v3, v1, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 90
    iget-object v3, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 91
    iget-object v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 97
    iget-object v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 98
    iget-object v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    iget v3, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    neg-float v3, v3

    invoke-virtual {v1, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 99
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    neg-float v1, v1

    invoke-virtual {v0, v6, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 100
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    invoke-virtual {v0, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 101
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 103
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 107
    iget v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    const/high16 v1, 0x41000000    # 8.0f

    div-float/2addr v0, v1

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    invoke-static {v2, v0, v1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->lerp(FFF)F

    move-result v0

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 111
    iget-boolean v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mIsPlay:Z

    if-eqz v0, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    iget v3, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    sub-float/2addr v1, v3

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mProgress:F

    :goto_0
    const/high16 v3, 0x42b40000    # 90.0f

    if-eqz v0, :cond_1

    move v2, v3

    :cond_1
    add-float/2addr v3, v2

    .line 113
    invoke-static {v2, v3, v1}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->lerp(FFF)F

    move-result v0

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mWidth:F

    div-float/2addr v1, v4

    iget v2, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mHeight:F

    div-float/2addr v2, v4

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 117
    iget v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mWidth:F

    div-float/2addr v0, v4

    div-float/2addr v5, v4

    sub-float/2addr v0, v5

    iget v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mHeight:F

    div-float/2addr v1, v4

    iget v2, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    div-float/2addr v2, v4

    add-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 120
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mLeftPauseBar:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 121
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mRightPauseBar:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public getPausePlayAnimator()Landroid/animation/Animator;
    .locals 5

    .line 127
    sget-object v0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->PROGRESS:Landroid/util/Property;

    iget-boolean v1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mIsPlay:Z

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-eqz v1, :cond_1

    move v2, v3

    :cond_1
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v3, 0x0

    aput v4, v1, v3

    const/4 v3, 0x1

    aput v2, v1, v3

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 128
    new-instance v1, Lcom/app/orsozoxi/Others/PlayPauseDrawable$2;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/Others/PlayPauseDrawable$2;-><init>(Lcom/app/orsozoxi/Others/PlayPauseDrawable;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v0
.end method

.method public isPlay()Z
    .locals 1

    .line 138
    iget-boolean v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mIsPlay:Z

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 2

    .line 59
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 60
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 61
    iget-object p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mWidth:F

    .line 62
    iget-object p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mHeight:F

    .line 64
    iget v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mWidth:F

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarWidth:F

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr p1, v1

    .line 65
    iput p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarHeight:F

    .line 66
    iput v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPauseBarDistance:F

    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 153
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 159
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->invalidateSelf()V

    return-void
.end method

.method public setmIsPlay(Z)V
    .locals 0

    .line 47
    iput-boolean p1, p0, Lcom/app/orsozoxi/Others/PlayPauseDrawable;->mIsPlay:Z

    return-void
.end method
