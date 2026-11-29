.class Lcom/app/orsozoxi/MainActivity_sanksar$3$5;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$5;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$5;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$5;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_sanksar;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 286
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_sanksar$3$5;->this$1:Lcom/app/orsozoxi/MainActivity_sanksar$3;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar$3;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_sanksar;->spinner2:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->performClick()Z

    :cond_0
    return-void
.end method
