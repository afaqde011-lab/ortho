.class Lcom/app/orsozoxi/MainActivityGCM$1;
.super Ljava/lang/Object;
.source "MainActivityGCM.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivityGCM;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivityGCM;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivityGCM;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 51
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityGCM$1;->this$0:Lcom/app/orsozoxi/MainActivityGCM;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 56
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityGCM$1;->this$0:Lcom/app/orsozoxi/MainActivityGCM;

    const-class v1, Lcom/app/orsozoxi/MainActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 57
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityGCM$1;->this$0:Lcom/app/orsozoxi/MainActivityGCM;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivityGCM;->startActivity(Landroid/content/Intent;)V

    .line 58
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivityGCM$1;->this$0:Lcom/app/orsozoxi/MainActivityGCM;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivityGCM;->finish()V

    return-void
.end method
