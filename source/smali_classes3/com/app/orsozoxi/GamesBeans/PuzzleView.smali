.class public Lcom/app/orsozoxi/GamesBeans/PuzzleView;
.super Landroid/view/View;
.source "PuzzleView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;
    }
.end annotation


# static fields
.field private static final COLOR_ACTIVE:I = -0xcfcfd0

.field private static final COLOR_SOLVED:I = -0x1000000

.field private static final FRAME_SHRINK:I = 0x1

.field private static final VIBRATE_DRAG:J = 0x5L

.field private static final VIBRATE_MATCH:J = 0x32L

.field private static final VIBRATE_SOLVED:J = 0xfaL


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private canvasHeight:I

.field private canvasWidth:I

.field private dragDirection:I

.field private dragInTarget:Z

.field private dragOffsetX:I

.field private dragOffsetY:I

.field private dragStartX:I

.field private dragStartY:I

.field private dragging:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private framePaint:Landroid/graphics/Paint;

.field private puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

.field private puzzleHeight:I

.field private puzzleWidth:I

.field private showNumbers:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

.field private sourceColumnWidth:I

.field private sourceHeight:I

.field private sourceRect:Landroid/graphics/Rect;

.field private sourceRowHeight:I

.field private sourceWidth:I

.field private targetColumnWidth:I

.field private targetHeight:I

.field private targetOffsetX:I

.field private targetOffsetY:I

.field private targetRect:Landroid/graphics/RectF;

.field private targetRowHeight:I

.field private targetWidth:I

.field private textPaint:Landroid/graphics/Paint;

.field private tilePaint:Landroid/graphics/Paint;

.field private tiles:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/app/orsozoxi/GamesBeans/Puzzle;)V
    .locals 3

    .line 84
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 67
    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    .line 73
    sget-object p1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->SOME:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->showNumbers:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    const/4 p1, 0x0

    .line 78
    iput-boolean p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    .line 86
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    .line 87
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    .line 89
    iput-object p2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    .line 91
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tilePaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    .line 92
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 93
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tilePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 94
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tilePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 96
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    const/16 v0, 0xff

    .line 97
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 98
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 99
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 100
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 101
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 102
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    const/high16 v1, -0x1000000

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2, p2, p2, v1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 104
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->framePaint:Landroid/graphics/Paint;

    const/16 p2, 0x80

    .line 105
    invoke-virtual {p1, v0, p2, p2, p2}, Landroid/graphics/Paint;->setARGB(IIII)V

    .line 106
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->framePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private doMove(II)V
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v0, p1, p2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->move(II)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 369
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->isSolved()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 p1, 0xfa

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x32

    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->vibrate(J)V

    goto :goto_1

    :cond_1
    const-wide/16 p1, 0x5

    .line 373
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->vibrate(J)V

    .line 376
    :goto_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->invalidate()V

    .line 378
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->isSolved()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 380
    invoke-direct {p0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->onFinish()V

    :cond_2
    return-void
.end method

.method private finishDrag(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 342
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 347
    :cond_0
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->updateDrag(Landroid/view/MotionEvent;)Z

    .line 349
    iget-boolean p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    if-eqz p1, :cond_1

    .line 351
    iget p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->doMove(II)V

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x5

    .line 355
    invoke-direct {p0, v2, v3}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->vibrate(J)V

    .line 358
    :goto_0
    iput-boolean v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    const/4 p1, 0x0

    .line 359
    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    .line 360
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method private onFinish()V
    .locals 1

    .line 396
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/PuzzleActivity;

    .line 397
    invoke-virtual {v0}, Lcom/app/orsozoxi/PuzzleActivity;->onFinish()V

    return-void
.end method

.method private refreshDimensions(Landroid/graphics/Canvas;)V
    .locals 8

    .line 117
    iget p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->canvasWidth:I

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetWidth:I

    .line 118
    iget p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->canvasHeight:I

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetHeight:I

    .line 120
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceWidth:I

    .line 121
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceHeight:I

    .line 123
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetWidth:I

    int-to-double v1, v0

    iget v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetHeight:I

    int-to-double v4, v3

    div-double/2addr v1, v4

    .line 124
    iget v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceWidth:I

    int-to-double v4, v4

    int-to-double v6, p1

    div-double/2addr v4, v6

    const/4 p1, 0x0

    .line 126
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetX:I

    .line 127
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetY:I

    cmpl-double p1, v4, v1

    if-lez p1, :cond_0

    int-to-double v0, v0

    div-double/2addr v0, v4

    double-to-int p1, v0

    sub-int/2addr v3, p1

    .line 133
    div-int/lit8 v3, v3, 0x2

    iput v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetY:I

    .line 134
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetHeight:I

    goto :goto_0

    :cond_0
    cmpg-double p1, v4, v1

    if-gez p1, :cond_1

    int-to-double v1, v3

    mul-double/2addr v1, v4

    double-to-int p1, v1

    sub-int/2addr v0, p1

    .line 140
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetX:I

    .line 141
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetWidth:I

    .line 144
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    .line 145
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    .line 147
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetWidth:I

    iget v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetColumnWidth:I

    .line 148
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetHeight:I

    div-int/2addr v0, p1

    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRowHeight:I

    .line 149
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceWidth:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceColumnWidth:I

    .line 150
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceHeight:I

    div-int/2addr v0, p1

    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRowHeight:I

    return-void
.end method

.method private startDrag(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 402
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 407
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iget v2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetX:I

    sub-int/2addr v0, v2

    iget v2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetColumnWidth:I

    div-int/2addr v0, v2

    .line 408
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    iget v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetY:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRowHeight:I

    div-int/2addr v2, v3

    if-ltz v0, :cond_3

    .line 410
    iget v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    if-ge v0, v3, :cond_3

    if-ltz v2, :cond_3

    iget v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    if-lt v2, v4, :cond_1

    goto :goto_1

    .line 415
    :cond_1
    iget-object v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    mul-int/2addr v3, v2

    add-int/2addr v3, v0

    invoke-virtual {v4, v3}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getDirection(I)I

    move-result v3

    if-ltz v3, :cond_2

    .line 419
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iput-object v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    .line 421
    :goto_0
    iget v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    mul-int/2addr v4, v2

    add-int/2addr v4, v0

    iget-object v5, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v5}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHandleLocation()I

    move-result v5

    if-eq v4, v5, :cond_2

    .line 423
    iget-object v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    iget v5, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    mul-int/2addr v5, v2

    add-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 424
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    iput v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragStartX:I

    .line 425
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    iput v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragStartY:I

    .line 426
    iput v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    .line 427
    iput v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    .line 428
    iput v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    .line 430
    sget-object v4, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_X:[I

    aget v4, v4, v3

    sub-int/2addr v0, v4

    .line 431
    sget-object v4, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_Y:[I

    aget v4, v4, v3

    sub-int/2addr v2, v4

    goto :goto_0

    .line 435
    :cond_2
    iput-boolean v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    const-wide/16 v0, 0x5

    .line 436
    invoke-direct {p0, v0, v1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->vibrate(J)V

    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    return v1
.end method

.method private updateDrag(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 443
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 448
    :cond_0
    sget-object v0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_X:[I

    iget v2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v0, v0, v2

    mul-int/lit8 v0, v0, -0x1

    .line 449
    sget-object v2, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_Y:[I

    iget v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v2, v2, v3

    mul-int/lit8 v2, v2, -0x1

    if-eqz v0, :cond_2

    .line 453
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    iget v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragStartX:I

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    int-to-float v3, v3

    .line 455
    invoke-static {v3}, Ljava/lang/Math;->signum(F)F

    move-result v3

    int-to-float v4, v0

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_1

    .line 457
    iput v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    goto :goto_0

    .line 459
    :cond_1
    iget v3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget v4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetColumnWidth:I

    if-le v3, v4, :cond_2

    mul-int/2addr v0, v4

    .line 461
    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    :cond_2
    :goto_0
    if-eqz v2, :cond_4

    .line 467
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragStartY:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    int-to-float p1, p1

    .line 469
    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    int-to-float v0, v2

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_3

    .line 471
    iput v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    goto :goto_1

    .line 473
    :cond_3
    iget p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRowHeight:I

    if-le p1, v0, :cond_4

    mul-int/2addr v2, v0

    .line 475
    iput v2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    .line 479
    :cond_4
    :goto_1
    iget p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetColumnWidth:I

    div-int/lit8 v0, v0, 0x2

    const/4 v2, 0x1

    if-gt p1, v0, :cond_5

    iget p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    .line 480
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRowHeight:I

    div-int/lit8 v0, v0, 0x2

    if-le p1, v0, :cond_6

    :cond_5
    move v1, v2

    :cond_6
    iput-boolean v1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    .line 482
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->invalidate()V

    return v2
.end method

.method private vibrate(J)V
    .locals 2

    .line 386
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "vibrator"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    if-eqz v0, :cond_0

    .line 390
    invoke-virtual {v0, p1, p2}, Landroid/os/Vibrator;->vibrate(J)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getShowNumbers()Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;
    .locals 1

    .line 497
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->showNumbers:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    return-object v0
.end method

.method public getTargetHeight()I
    .locals 1

    .line 512
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetHeight:I

    return v0
.end method

.method public getTargetWidth()I
    .locals 1

    .line 507
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetWidth:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 156
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    if-eqz v2, :cond_21

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v3, :cond_0

    goto/16 :goto_12

    .line 161
    :cond_0
    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    invoke-virtual {v2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getWidth()I

    move-result v2

    if-ne v3, v2, :cond_1

    iget v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v3}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHeight()I

    move-result v3

    if-eq v2, v3, :cond_2

    .line 163
    :cond_1
    invoke-direct/range {p0 .. p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->refreshDimensions(Landroid/graphics/Canvas;)V

    .line 166
    :cond_2
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->isSolved()Z

    move-result v7

    if-eqz v7, :cond_3

    const/high16 v2, -0x1000000

    goto :goto_0

    :cond_3
    const v2, -0xcfcfd0

    .line 167
    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 169
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getTiles()[I

    move-result-object v8

    .line 171
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    if-eqz v2, :cond_4

    array-length v2, v2

    array-length v3, v8

    if-eq v2, v3, :cond_5

    .line 173
    :cond_4
    array-length v2, v8

    new-array v2, v2, [I

    iput-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    :cond_5
    const/4 v2, 0x0

    .line 176
    :goto_1
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    array-length v3, v3

    const/4 v10, 0x1

    if-ge v2, v3, :cond_8

    .line 178
    aget v3, v8, v2

    array-length v4, v8

    sub-int/2addr v4, v10

    if-ne v3, v4, :cond_6

    goto :goto_2

    .line 183
    :cond_6
    iget-boolean v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    if-eqz v3, :cond_7

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 185
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    sget-object v4, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_X:[I

    iget v5, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v4, v4, v5

    sub-int v4, v2, v4

    iget v5, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    sget-object v6, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_Y:[I

    iget v10, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v6, v6, v10

    mul-int/2addr v5, v6

    sub-int/2addr v4, v5

    aget v5, v8, v2

    aput v5, v3, v4

    goto :goto_2

    .line 189
    :cond_7
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    aget v4, v8, v2

    aput v4, v3, v2

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 193
    :cond_8
    iget-boolean v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    if-nez v2, :cond_9

    const/4 v2, 0x0

    goto :goto_3

    :cond_9
    sget-object v2, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_X:[I

    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v2, v2, v3

    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    sget-object v4, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_Y:[I

    iget v5, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v4, v4, v5

    mul-int/2addr v3, v4

    add-int/2addr v2, v3

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    mul-int/2addr v2, v3

    .line 194
    :goto_3
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v3}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHandleLocation()I

    move-result v3

    add-int/2addr v3, v2

    .line 195
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    array-length v4, v2

    sub-int/2addr v4, v10

    aput v4, v2, v3

    .line 197
    array-length v2, v2

    add-int/lit8 v11, v2, -0x1

    const/4 v12, 0x0

    .line 199
    :goto_4
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    array-length v2, v2

    if-ge v12, v2, :cond_21

    if-nez v7, :cond_a

    .line 201
    aget v2, v8, v12

    if-ne v2, v11, :cond_a

    move/from16 v16, v10

    goto/16 :goto_11

    .line 206
    :cond_a
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v2, v12}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getColumnAt(I)I

    move-result v2

    .line 207
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v3, v12}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getRowAt(I)I

    move-result v3

    .line 209
    iget-object v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    aget v5, v8, v12

    invoke-virtual {v4, v5}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getColumnAt(I)I

    move-result v4

    .line 210
    iget-object v5, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    aget v6, v8, v12

    invoke-virtual {v5, v6}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getRowAt(I)I

    move-result v5

    .line 212
    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v13, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetX:I

    iget v14, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetColumnWidth:I

    mul-int/2addr v14, v2

    add-int/2addr v13, v14

    int-to-float v13, v13

    iput v13, v6, Landroid/graphics/RectF;->left:F

    .line 213
    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v13, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetY:I

    iget v14, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRowHeight:I

    mul-int/2addr v14, v3

    add-int/2addr v13, v14

    int-to-float v13, v13

    iput v13, v6, Landroid/graphics/RectF;->top:F

    .line 214
    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v13, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    sub-int/2addr v13, v10

    if-ge v2, v13, :cond_b

    iget v2, v6, Landroid/graphics/RectF;->left:F

    iget v13, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetColumnWidth:I

    int-to-float v13, v13

    add-float/2addr v2, v13

    goto :goto_5

    :cond_b
    iget v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetX:I

    iget v13, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetWidth:I

    add-int/2addr v2, v13

    int-to-float v2, v2

    :goto_5
    iput v2, v6, Landroid/graphics/RectF;->right:F

    .line 215
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    sub-int/2addr v6, v10

    if-ge v3, v6, :cond_c

    iget v3, v2, Landroid/graphics/RectF;->top:F

    iget v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRowHeight:I

    int-to-float v6, v6

    add-float/2addr v3, v6

    goto :goto_6

    :cond_c
    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetOffsetY:I

    iget v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetHeight:I

    add-int/2addr v3, v6

    int-to-float v3, v3

    :goto_6
    iput v3, v2, Landroid/graphics/RectF;->bottom:F

    .line 217
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceColumnWidth:I

    mul-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 218
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRowHeight:I

    mul-int/2addr v3, v5

    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 219
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    sub-int/2addr v3, v10

    if-ge v4, v3, :cond_d

    iget v3, v2, Landroid/graphics/Rect;->left:I

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceColumnWidth:I

    add-int/2addr v3, v4

    goto :goto_7

    :cond_d
    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceWidth:I

    :goto_7
    iput v3, v2, Landroid/graphics/Rect;->right:I

    .line 220
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    sub-int/2addr v3, v10

    if-ge v5, v3, :cond_e

    iget v3, v2, Landroid/graphics/Rect;->top:I

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRowHeight:I

    add-int/2addr v3, v4

    goto :goto_8

    :cond_e
    iget v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceHeight:I

    :goto_8
    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    .line 222
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    if-eqz v2, :cond_f

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    move v2, v10

    goto :goto_9

    :cond_f
    const/4 v2, 0x0

    .line 231
    :goto_9
    iget-boolean v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragInTarget:Z

    if-eqz v3, :cond_10

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragging:Ljava/util/Set;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 233
    sget-object v3, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_X:[I

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v3, v3, v4

    sub-int v3, v12, v3

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    sget-object v5, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_Y:[I

    iget v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragDirection:I

    aget v5, v5, v6

    mul-int/2addr v4, v5

    sub-int/2addr v3, v4

    move v13, v3

    goto :goto_a

    :cond_10
    move v13, v12

    .line 236
    :goto_a
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    aget v4, v3, v13

    if-ne v13, v4, :cond_11

    move v5, v10

    move v9, v5

    move v14, v9

    move/from16 v16, v14

    goto/16 :goto_f

    :cond_11
    add-int/lit8 v5, v13, -0x1

    if-ltz v5, :cond_12

    .line 242
    iget v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    rem-int v14, v13, v6

    if-lez v14, :cond_12

    rem-int v6, v4, v6

    if-lez v6, :cond_12

    aget v5, v3, v5

    add-int/lit8 v6, v4, -0x1

    if-ne v5, v6, :cond_12

    move v5, v10

    goto :goto_b

    :cond_12
    const/4 v5, 0x0

    :goto_b
    add-int/lit8 v6, v4, 0x1

    .line 243
    array-length v14, v3

    sub-int/2addr v14, v10

    if-ge v6, v14, :cond_13

    add-int/lit8 v6, v13, 0x1

    iget v14, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    rem-int v15, v6, v14

    if-lez v15, :cond_13

    add-int/lit8 v15, v4, 0x1

    rem-int/2addr v15, v14

    if-lez v15, :cond_13

    array-length v15, v3

    if-ge v6, v15, :cond_13

    rem-int v14, v6, v14

    if-lez v14, :cond_13

    aget v6, v3, v6

    add-int/lit8 v14, v4, 0x1

    if-ne v6, v14, :cond_13

    move v6, v10

    goto :goto_c

    :cond_13
    const/4 v6, 0x0

    .line 244
    :goto_c
    iget v14, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    sub-int v15, v13, v14

    if-ltz v15, :cond_14

    sub-int v15, v13, v14

    aget v15, v3, v15

    sub-int v9, v4, v14

    if-ne v15, v9, :cond_14

    move v9, v10

    goto :goto_d

    :cond_14
    const/4 v9, 0x0

    :goto_d
    add-int v15, v4, v14

    move/from16 v16, v10

    .line 245
    array-length v10, v3

    add-int/lit8 v10, v10, -0x1

    if-ge v15, v10, :cond_15

    add-int v10, v13, v14

    array-length v15, v3

    if-ge v10, v15, :cond_15

    add-int v10, v13, v14

    aget v3, v3, v10

    add-int/2addr v4, v14

    if-ne v3, v4, :cond_15

    move/from16 v3, v16

    goto :goto_e

    :cond_15
    const/4 v3, 0x0

    :goto_e
    move v10, v3

    move v14, v9

    move v9, v6

    :goto_f
    const/high16 v15, 0x3f800000    # 1.0f

    if-nez v5, :cond_16

    .line 250
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v3, Landroid/graphics/Rect;->left:I

    .line 251
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v15

    iput v4, v3, Landroid/graphics/RectF;->left:F

    :cond_16
    if-nez v9, :cond_17

    .line 256
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->right:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Landroid/graphics/Rect;->right:I

    .line 257
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v15

    iput v4, v3, Landroid/graphics/RectF;->right:F

    :cond_17
    if-nez v14, :cond_18

    .line 262
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->top:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v3, Landroid/graphics/Rect;->top:I

    .line 263
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v15

    iput v4, v3, Landroid/graphics/RectF;->top:F

    :cond_18
    if-nez v10, :cond_19

    .line 268
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v3, Landroid/graphics/Rect;->bottom:I

    .line 269
    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v15

    iput v4, v3, Landroid/graphics/RectF;->bottom:F

    :cond_19
    if-eqz v2, :cond_1a

    .line 274
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->left:F

    .line 275
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->right:F

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetX:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->right:F

    .line 276
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->top:F

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->top:F

    .line 277
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->bottom:F

    iget v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->dragOffsetY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    iput v3, v2, Landroid/graphics/RectF;->bottom:F

    .line 280
    :cond_1a
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->bitmap:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->sourceRect:Landroid/graphics/Rect;

    iget-object v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tilePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-nez v5, :cond_1b

    .line 284
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->framePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_1b
    if-nez v9, :cond_1c

    .line 289
    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float v2, v1, v15

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float v4, v1, v15

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->framePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_1c
    if-nez v14, :cond_1d

    .line 294
    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->framePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_1d
    if-nez v10, :cond_1e

    .line 299
    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v3, v1, v15

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v5, v1, v15

    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->framePaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_10

    :cond_1e
    move-object/from16 v1, p1

    :goto_10
    if-nez v7, :cond_20

    .line 302
    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->showNumbers:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    sget-object v3, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->ALL:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    if-eq v2, v3, :cond_1f

    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->showNumbers:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    sget-object v3, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->SOME:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    if-ne v2, v3, :cond_20

    iget-object v2, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->tiles:[I

    aget v2, v2, v13

    if-eq v13, v2, :cond_20

    .line 304
    :cond_1f
    aget v2, v8, v12

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    iget-object v5, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->targetRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v5, v6

    div-float/2addr v5, v4

    iget-object v6, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->descent()F

    move-result v6

    iget-object v9, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->ascent()F

    move-result v9

    add-float/2addr v6, v9

    div-float/2addr v6, v4

    sub-float/2addr v5, v6

    iget-object v4, v0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_20
    :goto_11
    add-int/lit8 v12, v12, 0x1

    move/from16 v10, v16

    goto/16 :goto_4

    :cond_21
    :goto_12
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 518
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 520
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 521
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 523
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->canvasWidth:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->canvasHeight:I

    if-eq v0, p2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 525
    :cond_1
    :goto_0
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->canvasWidth:I

    .line 526
    iput p2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->canvasHeight:I

    const/4 p1, 0x0

    .line 527
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    .line 528
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    const/4 p1, 0x0

    .line 112
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 312
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    goto :goto_0

    .line 317
    :cond_0
    invoke-virtual {v0}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->isSolved()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 322
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    .line 324
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->startDrag(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 326
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    .line 328
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->updateDrag(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 330
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_4

    .line 332
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->finishDrag(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_4
    :goto_0
    return v1
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 490
    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->bitmap:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 491
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleWidth:I

    .line 492
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->puzzleHeight:I

    return-void
.end method

.method public setShowNumbers(Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;)V
    .locals 0

    .line 502
    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->showNumbers:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    return-void
.end method
