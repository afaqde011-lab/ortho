.class Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;
.super Ljava/lang/Object;
.source "BibleFunctions.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 500
    iput-object p1, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;->this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 505
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;->this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    iget-object p2, p2, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$activity:Landroid/app/Activity;

    const-class v0, Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 507
    iget-object p2, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;->this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    iget-object p2, p2, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getSafrId()I

    move-result p2

    const/16 v0, 0x2f

    const/4 v1, 0x0

    const-string v2, "isOld"

    const/4 v3, 0x1

    if-lt p2, v0, :cond_0

    .line 508
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_0

    .line 510
    :cond_0
    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 511
    :goto_0
    iget-object p2, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;->this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    iget-object p2, p2, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getSafrId()I

    move-result p2

    const-string v0, "safr"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 512
    iget-object p2, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;->this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    iget-object p2, p2, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAs7a7Id()I

    move-result p2

    sub-int/2addr p2, v3

    const-string v0, "as7a7"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 513
    iget-object p2, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;->this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    iget-object p2, p2, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$shawahedList:Lcom/app/orsozoxi/ShawahedBeans/Shahed;

    invoke-virtual {p2}, Lcom/app/orsozoxi/ShawahedBeans/Shahed;->getAyat()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    sub-int/2addr p2, v3

    const-string v0, "ayah"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 514
    iget-object p2, p0, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1$2;->this$0:Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;

    iget-object p2, p2, Lcom/app/orsozoxi/ShawahedBeans/BibleFunctions$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
