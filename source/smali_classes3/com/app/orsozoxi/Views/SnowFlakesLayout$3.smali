.class Lcom/app/orsozoxi/Views/SnowFlakesLayout$3;
.super Ljava/lang/Object;
.source "SnowFlakesLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Views/SnowFlakesLayout;->stopSnowing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Views/SnowFlakesLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$3;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 176
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$3;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 178
    iget-object v2, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$3;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v2, v1}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 180
    invoke-virtual {v2}, Landroid/view/View;->clearAnimation()V

    :cond_0
    const v3, 0x7f090461

    .line 182
    invoke-virtual {v2, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/CountDownTimer;

    if-eqz v2, :cond_1

    .line 184
    invoke-virtual {v2}, Landroid/os/CountDownTimer;->cancel()V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 187
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$3;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->removeAllViews()V

    return-void
.end method
