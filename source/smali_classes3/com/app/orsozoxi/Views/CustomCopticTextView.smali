.class public Lcom/app/orsozoxi/Views/CustomCopticTextView;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "CustomCopticTextView.java"


# static fields
.field public static final TWO_CHINESE_BLANK:Ljava/lang/String; = "  "


# instance fields
.field private mLineY:I

.field private mViewWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawScaledText(Landroid/graphics/Canvas;ILjava/lang/String;F)V
    .locals 8

    .line 64
    invoke-direct {p0, p2, p3}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->isFirstLineOfParagraph(ILjava/lang/String;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 66
    iget p2, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    int-to-float p2, p2

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {p1, v2, v0, p2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 67
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/text/StaticLayout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result p2

    add-float/2addr v0, p2

    const/4 p2, 0x3

    .line 70
    invoke-virtual {p3, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    .line 73
    :cond_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v1, 0x1

    sub-int/2addr p2, v1

    .line 75
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, " "

    const-string v4, "%"

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-le v2, v5, :cond_1

    invoke-virtual {p3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v7, 0x3000

    if-ne v2, v7, :cond_1

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v7, :cond_1

    .line 76
    invoke-virtual {p3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 77
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/StaticLayout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v2

    .line 78
    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v6, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    int-to-float v6, v6

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    invoke-virtual {p1, v1, v0, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v0, v2

    goto :goto_0

    :cond_1
    move v5, v6

    .line 83
    :goto_0
    iget v1, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mViewWidth:I

    int-to-float v1, v1

    sub-float/2addr v1, p4

    int-to-float p2, p2

    div-float/2addr v1, p2

    .line 84
    :goto_1
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-ge v5, p2, :cond_2

    .line 85
    invoke-virtual {p3, v5}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p2

    .line 86
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p4

    invoke-static {p2, p4}, Landroid/text/StaticLayout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result p4

    .line 87
    invoke-virtual {p2, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget v2, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    invoke-virtual {p1, p2, v0, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr p4, v1

    add-float/2addr v0, p4

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private isFirstLineOfParagraph(ILjava/lang/String;)Z
    .locals 2

    .line 93
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-le p1, v0, :cond_0

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-ne p2, v0, :cond_0

    return p1

    :cond_0
    return v1
.end method

.method private needScale(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 97
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0xa

    if-eq p1, v1, :cond_1

    return v2

    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 29
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    .line 30
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getCurrentTextColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 31
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getDrawableState()[I

    move-result-object v1

    iput-object v1, v0, Landroid/text/TextPaint;->drawableState:[I

    .line 32
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getMeasuredWidth()I

    move-result v1

    iput v1, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mViewWidth:I

    .line 33
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 34
    iput v2, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    int-to-float v3, v2

    .line 35
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getTextSize()F

    move-result v4

    add-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    .line 36
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getLayout()Landroid/text/Layout;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_2

    .line 43
    :cond_0
    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v4

    .line 45
    iget v5, v4, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v4, v4, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v5, v4

    float-to-double v4, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    int-to-float v4, v4

    .line 46
    invoke-virtual {v3}, Landroid/text/Layout;->getSpacingMultiplier()F

    move-result v5

    mul-float/2addr v4, v5

    invoke-virtual {v3}, Landroid/text/Layout;->getSpacingAdd()F

    move-result v5

    add-float/2addr v4, v5

    float-to-int v4, v4

    .line 48
    :goto_0
    invoke-virtual {v3}, Landroid/text/Layout;->getLineCount()I

    move-result v5

    if-ge v2, v5, :cond_2

    .line 49
    invoke-virtual {v3, v2}, Landroid/text/Layout;->getLineStart(I)I

    move-result v5

    .line 50
    invoke-virtual {v3, v2}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v6

    .line 51
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    invoke-static {v1, v5, v6, v7}, Landroid/text/StaticLayout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F

    move-result v7

    .line 52
    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 53
    invoke-direct {p0, v6}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->needScale(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v3}, Landroid/text/Layout;->getLineCount()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    if-ge v2, v8, :cond_1

    .line 54
    invoke-direct {p0, p1, v5, v6, v7}, Lcom/app/orsozoxi/Views/CustomCopticTextView;->drawScaledText(Landroid/graphics/Canvas;ILjava/lang/String;F)V

    goto :goto_1

    .line 56
    :cond_1
    const-string v5, "%"

    const-string v7, " "

    invoke-virtual {v6, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-virtual {p1, v5, v7, v6, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 58
    :goto_1
    iget v5, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    add-int/2addr v5, v4

    iput v5, p0, Lcom/app/orsozoxi/Views/CustomCopticTextView;->mLineY:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 24
    invoke-super/range {p0 .. p5}, Landroidx/appcompat/widget/AppCompatTextView;->onLayout(ZIIII)V

    return-void
.end method
