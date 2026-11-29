.class public Lcom/app/orsozoxi/Views/NoUnderlineClickableSpan;
.super Landroid/text/style/ClickableSpan;
.source "NoUnderlineClickableSpan.java"


# instance fields
.field private color:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    const/4 v0, -0x1

    .line 13
    iput v0, p0, Lcom/app/orsozoxi/Views/NoUnderlineClickableSpan;->color:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public setColor(I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/app/orsozoxi/Views/NoUnderlineClickableSpan;->color:I

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 27
    const-string v0, "#EE7429"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method
