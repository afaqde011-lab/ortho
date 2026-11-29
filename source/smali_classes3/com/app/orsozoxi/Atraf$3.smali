.class Lcom/app/orsozoxi/Atraf$3;
.super Ljava/lang/Object;
.source "Atraf.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Atraf;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Atraf;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Atraf;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/app/orsozoxi/Atraf$3;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 121
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf$3;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Atraf;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f120036

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 122
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf$3;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Atraf;->cancelalarm()V

    .line 123
    iget-object p1, p0, Lcom/app/orsozoxi/Atraf$3;->this$0:Lcom/app/orsozoxi/Atraf;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Atraf;->finish()V

    return-void
.end method
