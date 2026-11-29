.class Lcom/app/orsozoxi/Katamaras$7;
.super Ljava/lang/Object;
.source "Katamaras.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Katamaras;->initFloating()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Katamaras;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Katamaras;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lcom/app/orsozoxi/Katamaras$7;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 387
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$7;->this$0:Lcom/app/orsozoxi/Katamaras;

    iget-boolean p1, p1, Lcom/app/orsozoxi/Katamaras;->isSoomKeber:Z

    const v0, 0x7f0902a6

    if-eqz p1, :cond_0

    .line 388
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$7;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 391
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$7;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Katamaras;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 393
    :goto_0
    iget-object p1, p0, Lcom/app/orsozoxi/Katamaras$7;->this$0:Lcom/app/orsozoxi/Katamaras;

    invoke-static {p1}, Lcom/app/orsozoxi/Katamaras;->access$000(Lcom/app/orsozoxi/Katamaras;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method
