.class Lcom/app/orsozoxi/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity;->onItemClick(Landroid/view/View;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 522
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity$9;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 525
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity$9;->this$0:Lcom/app/orsozoxi/MainActivity;

    const-class v2, Lcom/app/orsozoxi/Bible_options;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 527
    const-string/jumbo v1, "type2"

    const-string v2, "bib"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 528
    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity$9;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-virtual {v1, v0}, Lcom/app/orsozoxi/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 529
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity$9;->this$0:Lcom/app/orsozoxi/MainActivity;

    const v1, 0x7f010042

    const v2, 0x7f010022

    invoke-virtual {v0, v1, v2}, Lcom/app/orsozoxi/MainActivity;->overridePendingTransition(II)V

    return-void
.end method
