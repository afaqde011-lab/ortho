.class public Lcom/app/orsozoxi/Others/LineProgress;
.super Landroid/view/View;
.source "LineProgress.java"


# instance fields
.field public paint:Landroid/graphics/Paint;

.field public progress:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Others/LineProgress;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Others/LineProgress;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Others/LineProgress;->paint:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 29
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Others/LineProgress;->paint:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    .line 32
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 33
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/LineProgress;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/LineProgress;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/app/orsozoxi/Others/LineProgress;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 35
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Others/LineProgress;->paint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 36
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 37
    iget p1, p0, Lcom/app/orsozoxi/Others/LineProgress;->progress:I

    int-to-float v10, p1

    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/LineProgress;->getHeight()I

    move-result p1

    int-to-float v11, p1

    iget-object v12, p0, Lcom/app/orsozoxi/Others/LineProgress;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, v1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setLineProgress(I)V
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/LineProgress;->getWidth()I

    move-result v0

    .line 42
    div-int/lit8 v0, v0, 0x64

    mul-int/2addr p1, v0

    iput p1, p0, Lcom/app/orsozoxi/Others/LineProgress;->progress:I

    .line 43
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/LineProgress;->invalidate()V

    return-void
.end method
