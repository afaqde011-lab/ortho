.class public Lcom/app/orsozoxi/Others/CustomView;
.super Landroid/widget/RelativeLayout;
.source "CustomView.java"


# static fields
.field static final ANDROIDXML:Ljava/lang/String; = "http://schemas.android.com/apk/res/android"

.field static final MATERIALDESIGNXML:Ljava/lang/String; = "http://schemas.android.com/apk/res-auto"


# instance fields
.field animation:Z

.field beforeBackground:I

.field final disabledBackgroundColor:I

.field public isLastTouch:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 14
    const-string p1, "#E2E2E2"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/app/orsozoxi/Others/CustomView;->disabledBackgroundColor:I

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/app/orsozoxi/Others/CustomView;->isLastTouch:Z

    .line 34
    iput-boolean p1, p0, Lcom/app/orsozoxi/Others/CustomView;->animation:Z

    return-void
.end method


# virtual methods
.method protected onAnimationEnd()V
    .locals 1

    .line 44
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAnimationEnd()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/app/orsozoxi/Others/CustomView;->animation:Z

    return-void
.end method

.method protected onAnimationStart()V
    .locals 1

    .line 38
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAnimationStart()V

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lcom/app/orsozoxi/Others/CustomView;->animation:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 50
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 51
    iget-boolean p1, p0, Lcom/app/orsozoxi/Others/CustomView;->animation:Z

    if-eqz p1, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/CustomView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 26
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setEnabled(Z)V

    if-eqz p1, :cond_0

    .line 28
    iget p1, p0, Lcom/app/orsozoxi/Others/CustomView;->beforeBackground:I

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Others/CustomView;->setBackgroundColor(I)V

    goto :goto_0

    .line 30
    :cond_0
    iget p1, p0, Lcom/app/orsozoxi/Others/CustomView;->disabledBackgroundColor:I

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Others/CustomView;->setBackgroundColor(I)V

    .line 31
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/CustomView;->invalidate()V

    return-void
.end method
