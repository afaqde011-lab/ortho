.class Lcom/app/orsozoxi/Games$3;
.super Ljava/lang/Object;
.source "Games.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Games;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Games;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Games;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 53
    iput-object p1, p0, Lcom/app/orsozoxi/Games$3;->this$0:Lcom/app/orsozoxi/Games;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 58
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Games$3;->this$0:Lcom/app/orsozoxi/Games;

    const-class v1, Lcom/app/orsozoxi/Manager;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    iget-object v0, p0, Lcom/app/orsozoxi/Games$3;->this$0:Lcom/app/orsozoxi/Games;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Games;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
