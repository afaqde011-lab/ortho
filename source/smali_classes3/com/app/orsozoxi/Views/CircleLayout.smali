.class public Lcom/app/orsozoxi/Views/CircleLayout;
.super Landroid/view/ViewGroup;
.source "CircleLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;,
        Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;,
        Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;,
        Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;,
        Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;,
        Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;
    }
.end annotation


# instance fields
.field private actRunnable:Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

.field private allowRotating:Z

.field private angle:F

.field private childHeight:I

.field private childWidth:I

.field private circleHeight:I

.field private circleWidth:I

.field private deceleration:F

.field private firstChildPos:F

.field private imageOriginal:Landroid/graphics/Bitmap;

.field private imageScaled:Landroid/graphics/Bitmap;

.field private isRotating:Z

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mMaxChildHeight:I

.field private mMaxChildWidth:I

.field private mOnCenterClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;

.field private mOnItemClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

.field private mOnItemSelectedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;

.field private mOnRotationFinishedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;

.field private mTappedView:Landroid/view/View;

.field private mTappedViewsPostition:I

.field private matrix:Landroid/graphics/Matrix;

.field private quadrantTouched:[Z

.field private radius:I

.field private rotateToCenter:Z

.field private selected:I

.field private speed:I

.field private startAngle:D


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-direct {p0, p1, v0}, Lcom/app/orsozoxi/Views/CircleLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 98
    invoke-direct {p0, p1, p2, v0}, Lcom/app/orsozoxi/Views/CircleLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 107
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 46
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnItemClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

    .line 47
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnItemSelectedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;

    .line 48
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnCenterClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;

    .line 49
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnRotationFinishedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;

    const/4 p3, -0x1

    .line 55
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mTappedViewsPostition:I

    .line 56
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mTappedView:Landroid/view/View;

    const/4 p3, 0x0

    .line 57
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->selected:I

    .line 60
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildWidth:I

    .line 61
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildHeight:I

    .line 62
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    .line 63
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childHeight:I

    .line 67
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    const/4 p3, 0x1

    .line 75
    iput-boolean p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->allowRotating:Z

    const/high16 v0, 0x42b40000    # 90.0f

    .line 76
    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    const/high16 v0, 0x43870000    # 270.0f

    .line 77
    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->firstChildPos:F

    .line 78
    iput-boolean p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->rotateToCenter:Z

    .line 79
    iput-boolean p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->isRotating:Z

    const/16 p3, 0x4b

    .line 80
    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->speed:I

    const/high16 v0, 0x40a00000    # 5.0f

    int-to-float p3, p3

    div-float/2addr v0, p3

    const/high16 p3, 0x3f800000    # 1.0f

    add-float/2addr v0, p3

    .line 81
    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->deceleration:F

    .line 84
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->actRunnable:Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    .line 108
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Views/CircleLayout;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/Views/CircleLayout;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->isRotating:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/app/orsozoxi/Views/CircleLayout;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childHeight:I

    return p0
.end method

.method static synthetic access$1100(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnCenterClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/app/orsozoxi/Views/CircleLayout;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->selected:I

    return p0
.end method

.method static synthetic access$1300(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleImageView;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Views/CircleLayout;->rotateViewToCenter(Lcom/app/orsozoxi/Views/CircleImageView;Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/app/orsozoxi/Views/CircleLayout;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->rotateToCenter:Z

    return p0
.end method

.method static synthetic access$1500(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnItemSelectedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnItemClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->actRunnable:Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;)Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->actRunnable:Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/app/orsozoxi/Views/CircleLayout;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->allowRotating:Z

    return p0
.end method

.method static synthetic access$1900(Lcom/app/orsozoxi/Views/CircleLayout;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    return p0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Views/CircleLayout;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleWidth:I

    return p0
.end method

.method static synthetic access$2000(Lcom/app/orsozoxi/Views/CircleLayout;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->firstChildPos:F

    return p0
.end method

.method static synthetic access$2100(Lcom/app/orsozoxi/Views/CircleLayout;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->speed:I

    return p0
.end method

.method static synthetic access$2200(Lcom/app/orsozoxi/Views/CircleLayout;F)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Views/CircleLayout;->rotateButtons(F)V

    return-void
.end method

.method static synthetic access$2300(Lcom/app/orsozoxi/Views/CircleLayout;)F
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->deceleration:F

    return p0
.end method

.method static synthetic access$2400(Lcom/app/orsozoxi/Views/CircleLayout;)Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnRotationFinishedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;

    return-object p0
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Views/CircleLayout;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    return p0
.end method

.method static synthetic access$400(DD)I
    .locals 0

    .line 44
    invoke-static {p0, p1, p2, p3}, Lcom/app/orsozoxi/Views/CircleLayout;->getQuadrant(DD)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Views/CircleLayout;)[Z
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->quadrantTouched:[Z

    return-object p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/Views/CircleLayout;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mTappedViewsPostition:I

    return p0
.end method

.method static synthetic access$602(Lcom/app/orsozoxi/Views/CircleLayout;I)I
    .locals 0

    .line 44
    iput p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mTappedViewsPostition:I

    return p1
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/Views/CircleLayout;FF)I
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Views/CircleLayout;->pointToPosition(FF)I

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lcom/app/orsozoxi/Views/CircleLayout;)Landroid/view/View;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mTappedView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$802(Lcom/app/orsozoxi/Views/CircleLayout;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mTappedView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$900(Lcom/app/orsozoxi/Views/CircleLayout;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    return p0
.end method

.method private getAngle(DD)D
    .locals 6

    .line 377
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleWidth:I

    int-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    sub-double/2addr p1, v0

    .line 378
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    int-to-double v4, v0

    sub-double/2addr v4, p3

    int-to-double p3, v0

    div-double/2addr p3, v2

    sub-double/2addr v4, p3

    .line 380
    invoke-static {p1, p2, v4, v5}, Lcom/app/orsozoxi/Views/CircleLayout;->getQuadrant(DD)I

    move-result p3

    const/4 p4, 0x1

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    const-wide v2, 0x4066800000000000L    # 180.0

    if-eq p3, p4, :cond_2

    const/4 p4, 0x2

    if-eq p3, p4, :cond_1

    const/4 p4, 0x3

    if-eq p3, p4, :cond_1

    const/4 p4, 0x4

    if-eq p3, p4, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 389
    :cond_0
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    div-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide p1

    mul-double/2addr p1, v2

    div-double/2addr p1, v0

    const-wide p3, 0x4076800000000000L    # 360.0

    add-double/2addr p1, p3

    return-wide p1

    .line 386
    :cond_1
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    div-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide p1

    mul-double/2addr p1, v2

    div-double/2addr p1, v0

    sub-double/2addr v2, p1

    return-wide v2

    .line 382
    :cond_2
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    div-double/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->asin(D)D

    move-result-wide p1

    mul-double/2addr p1, v2

    div-double/2addr p1, v0

    return-wide p1
.end method

.method private static getQuadrant(DD)I
    .locals 2

    const-wide/16 v0, 0x0

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_1

    cmpl-double p0, p2, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x4

    return p0

    :cond_1
    cmpl-double p0, p2, v0

    if-ltz p0, :cond_2

    const/4 p0, 0x2

    return p0

    :cond_2
    const/4 p0, 0x3

    return p0
.end method

.method private pointToPosition(FF)I
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 642
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 644
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 645
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v3, p1

    if-gez v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v3, p1

    const/4 v4, 0x1

    if-lez v3, :cond_0

    move v3, v4

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v5

    int-to-float v5, v5

    cmpg-float v5, v5, p2

    if-gez v5, :cond_1

    goto :goto_2

    :cond_1
    move v4, v0

    :goto_2
    and-int/2addr v3, v4

    if-eqz v3, :cond_2

    .line 646
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v2, v2, p2

    if-lez v2, :cond_2

    return v1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, -0x1

    return p1
.end method

.method private rotateBall(F)V
    .locals 2

    .line 368
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f090008

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/high16 v1, -0x40800000    # -1.0f

    mul-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/view/View;->setRotation(F)V

    return-void
.end method

.method private rotateButtons(F)V
    .locals 12

    .line 309
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f09000d

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08012c

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 310
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildCount()I

    move-result v0

    const/16 v1, 0x168

    .line 311
    div-int/2addr v1, v0

    int-to-float v1, v1

    .line 312
    iget v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    add-float/2addr v2, p1

    iput v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    const/high16 p1, 0x43b40000    # 360.0f

    cmpl-float v3, v2, p1

    const/4 v4, 0x0

    if-lez v3, :cond_0

    sub-float/2addr v2, p1

    .line 315
    iput v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    goto :goto_0

    :cond_0
    cmpg-float v3, v2, v4

    if-gez v3, :cond_1

    add-float/2addr v2, p1

    .line 318
    iput v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    :cond_1
    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_7

    .line 323
    iget v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    cmpl-float v5, v3, p1

    if-lez v5, :cond_2

    sub-float/2addr v3, p1

    .line 324
    iput v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    goto :goto_2

    :cond_2
    cmpg-float v5, v3, v4

    if-gez v5, :cond_3

    add-float/2addr v3, p1

    .line 327
    iput v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    .line 331
    :cond_3
    :goto_2
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/app/orsozoxi/Views/CircleImageView;

    .line 332
    invoke-virtual {v3}, Lcom/app/orsozoxi/Views/CircleImageView;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-ne v5, v6, :cond_4

    goto/16 :goto_3

    .line 335
    :cond_4
    iget v5, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleWidth:I

    div-int/lit8 v5, v5, 0x2

    iget v6, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    int-to-double v5, v5

    iget v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    int-to-double v7, v7

    iget v9, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    float-to-double v9, v9

    .line 337
    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double/2addr v7, v9

    add-double/2addr v5, v7

    double-to-float v5, v5

    .line 336
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 338
    iget v6, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    div-int/lit8 v6, v6, 0x2

    iget v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childHeight:I

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v6, v7

    int-to-double v6, v6

    iget v8, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    int-to-double v8, v8

    iget v10, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    float-to-double v10, v10

    .line 340
    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    double-to-float v6, v6

    .line 339
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 342
    iget v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    invoke-virtual {v3, v7}, Lcom/app/orsozoxi/Views/CircleImageView;->setAngle(F)V

    if-nez v2, :cond_5

    .line 345
    iget v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    invoke-direct {p0, v7}, Lcom/app/orsozoxi/Views/CircleLayout;->rotateBall(F)V

    .line 348
    :cond_5
    iget v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    iget v8, p0, Lcom/app/orsozoxi/Views/CircleLayout;->firstChildPos:F

    sub-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v1, v8

    cmpg-float v7, v7, v8

    if-gez v7, :cond_6

    iget v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->selected:I

    .line 349
    invoke-virtual {v3}, Lcom/app/orsozoxi/Views/CircleImageView;->getPosition()I

    move-result v8

    if-eq v7, v8, :cond_6

    .line 350
    invoke-virtual {v3}, Lcom/app/orsozoxi/Views/CircleImageView;->getPosition()I

    move-result v7

    iput v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->selected:I

    .line 352
    iget-object v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnItemSelectedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;

    if-eqz v7, :cond_6

    iget-boolean v8, p0, Lcom/app/orsozoxi/Views/CircleLayout;->rotateToCenter:Z

    if-eqz v8, :cond_6

    .line 354
    invoke-virtual {v3}, Lcom/app/orsozoxi/Views/CircleImageView;->getName()Ljava/lang/String;

    move-result-object v8

    .line 353
    invoke-interface {v7, v3, v8}, Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;->onItemSelected(Landroid/view/View;Ljava/lang/String;)V

    .line 358
    :cond_6
    iget v7, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    add-int/2addr v7, v5

    iget v8, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childHeight:I

    add-int/2addr v8, v6

    invoke-virtual {v3, v5, v6, v7, v8}, Lcom/app/orsozoxi/Views/CircleImageView;->layout(IIII)V

    .line 359
    iget v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    add-float/2addr v3, v1

    iput v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_7
    return-void
.end method

.method private rotateViewToCenter(Lcom/app/orsozoxi/Views/CircleImageView;Z)V
    .locals 5

    .line 548
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->rotateToCenter:Z

    if-eqz v0, :cond_3

    .line 550
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->firstChildPos:F

    invoke-virtual {p1}, Lcom/app/orsozoxi/Views/CircleImageView;->getAngle()F

    move-result p1

    sub-float/2addr v0, p1

    const/4 p1, 0x0

    cmpg-float v1, v0, p1

    const/high16 v2, 0x43b40000    # 360.0f

    if-gez v1, :cond_0

    add-float/2addr v0, v2

    :cond_0
    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, v0, v1

    const/4 v3, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    if-lez v1, :cond_1

    sub-float v0, v2, v0

    const/4 v1, -0x1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    cmpg-float v2, p1, v0

    if-gez v2, :cond_2

    .line 564
    iget v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->deceleration:F

    mul-float/2addr v4, v2

    .line 565
    iget v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->speed:I

    int-to-float v2, v2

    div-float v2, v4, v2

    add-float/2addr p1, v2

    goto :goto_0

    .line 568
    :cond_2
    new-instance p1, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;

    int-to-float v0, v1

    mul-float/2addr v0, v4

    xor-int/2addr p2, v3

    invoke-direct {p1, p0, v0, p2}, Lcom/app/orsozoxi/Views/CircleLayout$FlingRunnable;-><init>(Lcom/app/orsozoxi/Views/CircleLayout;FZ)V

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/CircleLayout;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method


# virtual methods
.method public getSelectedItem()Landroid/view/View;
    .locals 1

    .line 177
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->selected:I

    if-ltz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected init(Landroid/util/AttributeSet;)V
    .locals 4

    .line 119
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/app/orsozoxi/Views/CircleLayout$MyGestureListener;-><init>(Lcom/app/orsozoxi/Views/CircleLayout;Lcom/app/orsozoxi/Views/CircleLayout$1;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mGestureDetector:Landroid/view/GestureDetector;

    const/4 v0, 0x5

    .line 121
    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->quadrantTouched:[Z

    if-eqz p1, :cond_3

    .line 124
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/app/orsozoxi/R$styleable;->Circle:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 v0, 0x5a

    const/4 v1, 0x1

    .line 128
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    .line 129
    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->firstChildPos:F

    const/4 v0, 0x3

    .line 131
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->rotateToCenter:Z

    const/4 v0, 0x2

    .line 133
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->isRotating:Z

    const/4 v0, 0x4

    const/16 v1, 0x4b

    .line 134
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->speed:I

    const/high16 v1, 0x40a00000    # 5.0f

    int-to-float v0, v0

    div-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr v1, v0

    .line 135
    iput v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->deceleration:F

    .line 139
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->isRotating:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 140
    iput-boolean v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->rotateToCenter:Z

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageOriginal:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    const/4 v0, -0x1

    .line 144
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-eq v2, v0, :cond_1

    .line 151
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 150
    invoke-static {v0, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageOriginal:Landroid/graphics/Bitmap;

    .line 155
    :cond_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 158
    iget-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->matrix:Landroid/graphics/Matrix;

    if-nez p1, :cond_2

    .line 159
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->matrix:Landroid/graphics/Matrix;

    goto :goto_0

    .line 163
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Matrix;->reset()V

    .line 167
    :goto_0
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->setWillNotDraw(Z)V

    :cond_3
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 183
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    .line 184
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleWidth:I

    .line 186
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageOriginal:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 188
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageScaled:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 189
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->matrix:Landroid/graphics/Matrix;

    .line 190
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    div-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget-object v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageOriginal:Landroid/graphics/Bitmap;

    .line 191
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 192
    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    iget v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    div-int/lit8 v2, v2, 0x4

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageOriginal:Landroid/graphics/Bitmap;

    .line 193
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 194
    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 195
    iget-object v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageOriginal:Landroid/graphics/Bitmap;

    .line 196
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageOriginal:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    iget-object v8, p0, Lcom/app/orsozoxi/Views/CircleLayout;->matrix:Landroid/graphics/Matrix;

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 195
    invoke-static/range {v3 .. v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageScaled:Landroid/graphics/Bitmap;

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageScaled:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 202
    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleWidth:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    .line 203
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageScaled:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    .line 206
    iget v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleWidth:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 207
    iget-object v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->imageScaled:Landroid/graphics/Bitmap;

    int-to-float v1, v1

    int-to-float v0, v0

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 8

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 263
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildCount()I

    move-result p1

    if-gt p4, p5, :cond_0

    .line 265
    div-int/lit8 p2, p4, 0x3

    goto :goto_0

    .line 266
    :cond_0
    div-int/lit8 p2, p5, 0x3

    :goto_0
    iput p2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    mul-int/lit8 p3, p2, 0x5

    .line 268
    div-int/lit8 p3, p3, 0x5

    iput p3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    mul-int/lit8 p2, p2, 0x5

    .line 269
    div-int/lit8 p2, p2, 0x5

    iput p2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childHeight:I

    const/16 p2, 0x168

    .line 271
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildCount()I

    move-result p3

    div-int/2addr p2, p3

    int-to-float p2, p2

    const/4 p3, 0x0

    :goto_1
    if-ge p3, p1, :cond_4

    .line 274
    invoke-virtual {p0, p3}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Views/CircleImageView;

    .line 275
    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/CircleImageView;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_1

    goto :goto_3

    .line 279
    :cond_1
    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    const/high16 v2, 0x43b40000    # 360.0f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_2

    sub-float/2addr v1, v2

    .line 280
    iput v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    cmpg-float v3, v1, v3

    if-gez v3, :cond_3

    add-float/2addr v1, v2

    .line 283
    iput v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    .line 287
    :cond_3
    :goto_2
    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/CircleImageView;->setAngle(F)V

    .line 288
    invoke-virtual {v0, p3}, Lcom/app/orsozoxi/Views/CircleImageView;->setPosition(I)V

    .line 290
    div-int/lit8 v1, p4, 0x2

    iget v2, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-double v1, v1

    iget v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    int-to-double v3, v3

    iget v5, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    float-to-double v5, v5

    .line 292
    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    double-to-float v1, v1

    .line 291
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 293
    div-int/lit8 v2, p5, 0x2

    iget v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childHeight:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    int-to-double v2, v2

    iget v4, p0, Lcom/app/orsozoxi/Views/CircleLayout;->radius:I

    int-to-double v4, v4

    iget v6, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    float-to-double v6, v6

    .line 295
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    double-to-float v2, v2

    .line 294
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 297
    iget v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childWidth:I

    add-int/2addr v3, v1

    iget v4, p0, Lcom/app/orsozoxi/Views/CircleLayout;->childHeight:I

    add-int/2addr v4, v2

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/app/orsozoxi/Views/CircleImageView;->layout(IIII)V

    .line 298
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->angle:F

    :goto_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 8

    const/4 v0, 0x0

    .line 215
    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildWidth:I

    .line 216
    iput v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildHeight:I

    .line 220
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    const/high16 v2, -0x80000000

    .line 219
    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 222
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    .line 221
    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 224
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildCount()I

    move-result v3

    move v4, v0

    :goto_0
    const/16 v5, 0x8

    if-ge v4, v3, :cond_1

    .line 226
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 227
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-ne v7, v5, :cond_0

    goto :goto_1

    .line 231
    :cond_0
    invoke-virtual {v6, v1, v2}, Landroid/view/View;->measure(II)V

    .line 233
    iget v5, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildWidth:I

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildWidth:I

    .line 234
    iget v5, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildHeight:I

    .line 235
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    .line 234
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildHeight:I

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 239
    :cond_1
    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildWidth:I

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 241
    iget v4, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildHeight:I

    invoke-static {v4, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    :goto_2
    if-ge v0, v3, :cond_3

    .line 245
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 246
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-ne v6, v5, :cond_2

    goto :goto_3

    .line 250
    :cond_2
    invoke-virtual {v4, v1, v2}, Landroid/view/View;->measure(II)V

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 253
    :cond_3
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildWidth:I

    invoke-static {v0, p1}, Lcom/app/orsozoxi/Views/CircleLayout;->resolveSize(II)I

    move-result p1

    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mMaxChildHeight:I

    .line 254
    invoke-static {v0, p2}, Lcom/app/orsozoxi/Views/CircleLayout;->resolveSize(II)I

    move-result p2

    .line 253
    invoke-virtual {p0, p1, p2}, Lcom/app/orsozoxi/Views/CircleLayout;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 412
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleLayout;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 413
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->isRotating:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v0, :cond_4

    .line 414
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    if-eq v0, v3, :cond_1

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 427
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v0, v0

    .line 428
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-double v4, v4

    .line 427
    invoke-direct {p0, v0, v1, v4, v5}, Lcom/app/orsozoxi/Views/CircleLayout;->getAngle(DD)D

    move-result-wide v0

    .line 429
    iget-wide v4, p0, Lcom/app/orsozoxi/Views/CircleLayout;->startAngle:D

    sub-double/2addr v4, v0

    double-to-float v4, v4

    invoke-direct {p0, v4}, Lcom/app/orsozoxi/Views/CircleLayout;->rotateButtons(F)V

    .line 430
    iput-wide v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->startAngle:D

    goto :goto_1

    .line 433
    :cond_1
    iput-boolean v3, p0, Lcom/app/orsozoxi/Views/CircleLayout;->allowRotating:Z

    .line 434
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->selected:I

    .line 435
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Views/CircleLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Views/CircleImageView;

    .line 434
    invoke-direct {p0, v0, v1}, Lcom/app/orsozoxi/Views/CircleLayout;->rotateViewToCenter(Lcom/app/orsozoxi/Views/CircleImageView;Z)V

    goto :goto_1

    :cond_2
    move v0, v1

    .line 418
    :goto_0
    iget-object v4, p0, Lcom/app/orsozoxi/Views/CircleLayout;->quadrantTouched:[Z

    array-length v5, v4

    if-ge v0, v5, :cond_3

    .line 419
    aput-boolean v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 422
    :cond_3
    iput-boolean v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->allowRotating:Z

    .line 424
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-double v4, v4

    invoke-direct {p0, v0, v1, v4, v5}, Lcom/app/orsozoxi/Views/CircleLayout;->getAngle(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->startAngle:D

    .line 441
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->quadrantTouched:[Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v4, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleWidth:I

    div-int/2addr v4, v2

    int-to-float v4, v4

    sub-float/2addr v1, v4

    float-to-double v4, v1

    iget v1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    int-to-float v1, v1

    .line 442
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    sub-float/2addr v1, v6

    iget v6, p0, Lcom/app/orsozoxi/Views/CircleLayout;->circleHeight:I

    div-int/2addr v6, v2

    int-to-float v2, v6

    sub-float/2addr v1, v2

    float-to-double v1, v1

    .line 441
    invoke-static {v4, v5, v1, v2}, Lcom/app/orsozoxi/Views/CircleLayout;->getQuadrant(DD)I

    move-result v1

    aput-boolean v3, v0, v1

    .line 443
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v3

    :cond_5
    return v1
.end method

.method public setOnCenterClickListener(Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;)V
    .locals 0

    .line 677
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnCenterClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnCenterClickListener;

    return-void
.end method

.method public setOnItemClickListener(Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;)V
    .locals 0

    .line 659
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnItemClickListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemClickListener;

    return-void
.end method

.method public setOnItemSelectedListener(Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;)V
    .locals 0

    .line 668
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnItemSelectedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnItemSelectedListener;

    return-void
.end method

.method public setOnRotationFinishedListener(Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;)V
    .locals 0

    .line 686
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleLayout;->mOnRotationFinishedListener:Lcom/app/orsozoxi/Views/CircleLayout$OnRotationFinishedListener;

    return-void
.end method
