.class Lcom/app/orsozoxi/MainActivity_Bible$4$1;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_Bible$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 326
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$1;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 331
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$1;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    const-class v1, Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 332
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$1;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-boolean v0, v0, Lcom/app/orsozoxi/MainActivity_Bible;->isOld:Z

    const-string v1, "isOld"

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 335
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 340
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 342
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$4$1;->this$1:Lcom/app/orsozoxi/MainActivity_Bible$4;

    iget-object v0, v0, Lcom/app/orsozoxi/MainActivity_Bible$4;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_Bible;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
