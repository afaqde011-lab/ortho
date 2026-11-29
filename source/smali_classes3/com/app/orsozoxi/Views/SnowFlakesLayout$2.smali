.class Lcom/app/orsozoxi/Views/SnowFlakesLayout$2;
.super Landroid/os/CountDownTimer;
.source "SnowFlakesLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Views/SnowFlakesLayout;->startSnowing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Views/SnowFlakesLayout;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$2;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$2;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->stopSnowing()V

    return-void
.end method

.method public onTick(J)V
    .locals 0

    .line 160
    iget-object p1, p0, Lcom/app/orsozoxi/Views/SnowFlakesLayout$2;->this$0:Lcom/app/orsozoxi/Views/SnowFlakesLayout;

    invoke-static {p1}, Lcom/app/orsozoxi/Views/SnowFlakesLayout;->access$000(Lcom/app/orsozoxi/Views/SnowFlakesLayout;)V

    return-void
.end method
