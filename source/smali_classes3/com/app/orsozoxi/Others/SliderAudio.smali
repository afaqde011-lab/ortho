.class public Lcom/app/orsozoxi/Others/SliderAudio;
.super Lcom/app/orsozoxi/Others/CustomView;
.source "SliderAudio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;,
        Lcom/app/orsozoxi/Others/SliderAudio$Ball;
    }
.end annotation


# instance fields
.field private backgroundColor:I

.field private backgroundColorLine:I

.field private ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

.field private ballColor:I

.field private bitmap:Landroid/graphics/Bitmap;

.field private max:I

.field private min:I

.field private onValueChangedListener:Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;

.field private placedBall:Z

.field private press:Z

.field private value:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Others/CustomView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    const-string p1, "#EE7429"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ballColor:I

    .line 24
    const-string p1, "#000000"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColor:I

    .line 25
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColorLine:I

    const/16 p1, 0x64

    .line 28
    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    const/4 p1, 0x0

    .line 29
    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    .line 31
    iput-boolean p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->placedBall:Z

    .line 32
    iput-boolean p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->press:Z

    .line 33
    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->value:I

    .line 37
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Others/SliderAudio;->setAttributes(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Others/SliderAudio;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ballColor:I

    return p0
.end method

.method public static dpToPx(FLandroid/content/res/Resources;)I
    .locals 1

    const/4 v0, 0x1

    .line 253
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-static {v0, p0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public static getRelativeLeft(Landroid/view/View;)I
    .locals 2

    .line 265
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x1020002

    if-ne v0, v1, :cond_0

    .line 266
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result p0

    return p0

    .line 268
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getRelativeLeft(Landroid/view/View;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public static getRelativeTop(Landroid/view/View;)I
    .locals 2

    .line 258
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x1020002

    if-ne v0, v1, :cond_0

    .line 259
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result p0

    return p0

    .line 261
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getRelativeTop(Landroid/view/View;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private placeBall()V
    .locals 3

    .line 219
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/nineoldandroids/view/ViewHelper;->setX(Landroid/view/View;F)V

    .line 220
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-static {v0}, Lcom/nineoldandroids/view/ViewHelper;->getX(Landroid/view/View;)F

    move-result v1

    iput v1, v0, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    .line 221
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xFin:F

    .line 222
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {v2}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xCen:F

    const/4 v0, 0x1

    .line 223
    iput-boolean v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->placedBall:Z

    return-void
.end method


# virtual methods
.method public getMax()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    return v0
.end method

.method public getMin()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    return v0
.end method

.method public getOnValueChangedListener()Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->onValueChangedListener:Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 68
    iget v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->value:I

    return v0
.end method

.method public invalidate()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->invalidate()V

    .line 92
    invoke-super {p0}, Lcom/app/orsozoxi/Others/CustomView;->invalidate()V

    return-void
.end method

.method protected makeLineDeselectColor()I
    .locals 4

    .line 151
    iget v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColor:I

    shr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, v1, -0x1e

    const/4 v3, 0x0

    if-gez v1, :cond_0

    move v1, v3

    :cond_0
    add-int/lit8 v2, v2, -0x1e

    if-gez v2, :cond_1

    move v2, v3

    :cond_1
    add-int/lit8 v0, v0, -0x1e

    if-gez v0, :cond_2

    goto :goto_0

    :cond_2
    move v3, v0

    :goto_0
    const/16 v0, 0x80

    .line 157
    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 162
    invoke-super {p0, p1}, Lcom/app/orsozoxi/Others/CustomView;->onDraw(Landroid/graphics/Canvas;)V

    .line 164
    iget-boolean v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->placedBall:Z

    if-nez v0, :cond_0

    .line 165
    invoke-direct {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->placeBall()V

    .line 168
    :cond_0
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 169
    iget v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColorLine:I

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 170
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Others/SliderAudio;->dpToPx(FLandroid/content/res/Resources;)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 171
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v2, v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v3, v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v5, v0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 172
    iget p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColor:I

    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 173
    iget-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget p1, p1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xFin:F

    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v0, v0, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    iget v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 174
    iget v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->value:I

    sub-int/2addr v0, v2

    .line 175
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    add-float v4, v0, p1

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float v5, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 177
    iget-boolean p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->press:Z

    if-eqz p1, :cond_1

    .line 178
    iget p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColor:I

    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x1

    .line 179
    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 180
    iget-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-static {p1}, Lcom/nineoldandroids/view/ViewHelper;->getX(Landroid/view/View;)F

    move-result p1

    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    int-to-float v2, v2

    invoke-virtual {v1, p1, v0, v2, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 182
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->invalidate()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->isLastTouch:Z

    .line 98
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 99
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eq v1, v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_9

    .line 131
    :cond_1
    iput-boolean v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->press:Z

    goto/16 :goto_2

    .line 101
    :cond_2
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v1, v1, v3

    if-gtz v1, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-ltz v1, :cond_8

    .line 102
    iput-boolean v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->press:Z

    .line 105
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v1, v1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xFin:F

    iget-object v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v2, v2, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    iget v3, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 106
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v3, v3, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xFin:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3

    .line 107
    iget v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    goto :goto_1

    .line 108
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v3, v3, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4

    .line 109
    iget v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    goto :goto_1

    .line 111
    :cond_4
    iget v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v4, v4, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    sub-float/2addr v3, v4

    div-float/2addr v3, v1

    float-to-int v1, v3

    add-int/2addr v1, v2

    .line 113
    :goto_1
    iget v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->value:I

    if-eq v2, v1, :cond_5

    .line 114
    iput v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->value:I

    .line 115
    iget-object v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->onValueChangedListener:Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;

    if-eqz v2, :cond_5

    .line 116
    invoke-interface {v2, v1}, Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;->onValueChanged(I)V

    .line 119
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 120
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v1, v1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    cmpg-float v1, p1, v1

    if-gez v1, :cond_6

    iget-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget p1, p1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    .line 121
    :cond_6
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v1, v1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xFin:F

    cmpl-float v1, p1, v1

    if-lez v1, :cond_7

    iget-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget p1, p1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xFin:F

    .line 122
    :cond_7
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-static {v1, p1}, Lcom/nineoldandroids/view/ViewHelper;->setX(Landroid/view/View;F)V

    .line 123
    iget-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->changeBackground()V

    goto :goto_2

    .line 126
    :cond_8
    iput-boolean v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->press:Z

    .line 127
    iput-boolean v2, p0, Lcom/app/orsozoxi/Others/SliderAudio;->isLastTouch:Z

    :cond_9
    :goto_2
    return v0
.end method

.method protected setAttributes(Landroid/util/AttributeSet;)V
    .locals 4

    const v0, 0x7f080093

    .line 188
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->setBackgroundResource(I)V

    const/high16 v0, 0x42400000    # 48.0f

    .line 191
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Others/SliderAudio;->dpToPx(FLandroid/content/res/Resources;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->setMinimumHeight(I)V

    const/high16 v0, 0x42a00000    # 80.0f

    .line 192
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/Others/SliderAudio;->dpToPx(FLandroid/content/res/Resources;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->setMinimumWidth(I)V

    .line 196
    const-string v0, "http://schemas.android.com/apk/res/android"

    const-string v1, "background"

    const/4 v2, -0x1

    invoke-interface {p1, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    if-eq v3, v2, :cond_0

    .line 198
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->setBackgroundColor(I)V

    goto :goto_0

    .line 201
    :cond_0
    invoke-interface {p1, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v2, :cond_1

    .line 203
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->setBackgroundColor(I)V

    .line 206
    :cond_1
    :goto_0
    const-string v0, "min"

    const-string v1, "http://schemas.android.com/apk/res-auto"

    const/4 v3, 0x0

    invoke-interface {p1, v1, v0, v3}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    .line 207
    const-string v0, "max"

    invoke-interface {p1, v1, v0, v3}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    .line 208
    const-string/jumbo v0, "value"

    iget v3, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    invoke-interface {p1, v1, v0, v3}, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->value:I

    .line 210
    new-instance p1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;-><init>(Lcom/app/orsozoxi/Others/SliderAudio;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    .line 211
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {v1, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->dpToPx(FLandroid/content/res/Resources;)I

    move-result v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/app/orsozoxi/Others/SliderAudio;->dpToPx(FLandroid/content/res/Resources;)I

    move-result v1

    invoke-direct {p1, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xf

    .line 212
    invoke-virtual {p1, v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 213
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    iget-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Others/SliderAudio;->addView(Landroid/view/View;)V

    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 0

    .line 139
    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColor:I

    .line 140
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->makeLineDeselectColor()I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColorLine:I

    .line 141
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 142
    iget p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->backgroundColor:I

    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->beforeBackground:I

    :cond_0
    return-void
.end method

.method public setMax(I)V
    .locals 0

    .line 45
    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    return-void
.end method

.method public setMin(I)V
    .locals 0

    .line 53
    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->min:I

    return-void
.end method

.method public setOnValueChangedListener(Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->onValueChangedListener:Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;

    return-void
.end method

.method public setValue(I)V
    .locals 2

    .line 72
    iget-boolean v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->placedBall:Z

    if-nez v0, :cond_0

    .line 73
    new-instance v0, Lcom/app/orsozoxi/Others/SliderAudio$1;

    invoke-direct {v0, p0, p1}, Lcom/app/orsozoxi/Others/SliderAudio$1;-><init>(Lcom/app/orsozoxi/Others/SliderAudio;I)V

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 81
    :cond_0
    iput p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->value:I

    .line 82
    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v0, v0, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xFin:F

    iget-object v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    iget v1, v1, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->xIni:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->max:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 83
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    int-to-float p1, p1

    mul-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr p1, v0

    iget-object v0, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    sub-float/2addr p1, v0

    invoke-static {v1, p1}, Lcom/nineoldandroids/view/ViewHelper;->setX(Landroid/view/View;F)V

    .line 84
    iget-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio;->ball:Lcom/app/orsozoxi/Others/SliderAudio$Ball;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->changeBackground()V

    return-void
.end method
