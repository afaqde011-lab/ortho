.class Lcom/app/orsozoxi/Others/SliderAudio$Ball;
.super Landroid/view/View;
.source "SliderAudio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Others/SliderAudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Ball"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Others/SliderAudio;

.field xCen:F

.field xFin:F

.field xIni:F


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Others/SliderAudio;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->this$0:Lcom/app/orsozoxi/Others/SliderAudio;

    .line 236
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->changeBackground()V

    return-void
.end method


# virtual methods
.method public changeBackground()V
    .locals 2

    const v0, 0x7f080092

    .line 241
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->setBackgroundResource(I)V

    .line 242
    invoke-virtual {p0}, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    const v1, 0x7f0903ea

    .line 243
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    .line 244
    iget-object v1, p0, Lcom/app/orsozoxi/Others/SliderAudio$Ball;->this$0:Lcom/app/orsozoxi/Others/SliderAudio;

    invoke-static {v1}, Lcom/app/orsozoxi/Others/SliderAudio;->access$000(Lcom/app/orsozoxi/Others/SliderAudio;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-void
.end method
