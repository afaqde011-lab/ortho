.class Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;
.super Landroid/os/CountDownTimer;
.source "SnowFlakesLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Views/SnowFlakesLayout;->showSnow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

.field final synthetic val$snowAnimationView:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Views/SnowFlakesLayout;JJLandroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 140
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    iput-object p6, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;->val$snowAnimationView:Landroid/widget/ImageView;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    iget-object v1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$1;->val$snowAnimationView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public onTick(J)V
    .locals 0

    return-void
.end method
