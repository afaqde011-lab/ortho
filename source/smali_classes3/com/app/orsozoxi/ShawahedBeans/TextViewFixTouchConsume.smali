.class public Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;
.super Landroid/widget/TextView;
.source "TextViewFixTouchConsume.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume$LocalLinkMovementMethod;
    }
.end annotation


# instance fields
.field dontConsumeNonUrlClicks:Z

.field linkHit:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;->dontConsumeNonUrlClicks:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;->dontConsumeNonUrlClicks:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;->dontConsumeNonUrlClicks:Z

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;->linkHit:Z

    .line 37
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    .line 39
    iget-boolean v0, p0, Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;->dontConsumeNonUrlClicks:Z

    if-eqz v0, :cond_0

    .line 40
    iget-boolean p1, p0, Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;->linkHit:Z

    :cond_0
    return p1
.end method

.method public setTextViewHTML(Ljava/lang/String;)V
    .locals 1

    .line 47
    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    .line 48
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 50
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/ShawahedBeans/TextViewFixTouchConsume;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
