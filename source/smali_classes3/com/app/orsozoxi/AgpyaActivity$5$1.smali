.class Lcom/app/orsozoxi/AgpyaActivity$5$1;
.super Ljava/lang/Object;
.source "AgpyaActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AgpyaActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/AgpyaActivity$5;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AgpyaActivity$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 360
    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$5$1;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity$5$1;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/AgpyaActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity$5$1;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/AgpyaActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 365
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity$5$1;->this$1:Lcom/app/orsozoxi/AgpyaActivity$5;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity$5;->this$0:Lcom/app/orsozoxi/AgpyaActivity;

    iget-object v0, v0, Lcom/app/orsozoxi/AgpyaActivity;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->performClick()Z

    :cond_0
    return-void
.end method
