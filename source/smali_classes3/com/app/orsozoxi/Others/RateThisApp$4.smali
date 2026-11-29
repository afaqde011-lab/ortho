.class Lcom/app/orsozoxi/Others/RateThisApp$4;
.super Ljava/lang/Object;
.source "RateThisApp.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Others/RateThisApp;->showRateDialog(Landroid/content/Context;Landroidx/appcompat/app/AlertDialog$Builder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 265
    iput-object p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$4;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 268
    invoke-static {}, Lcom/app/orsozoxi/Others/RateThisApp;->access$800()Lcom/app/orsozoxi/Others/RateThisApp$Callback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 269
    invoke-static {}, Lcom/app/orsozoxi/Others/RateThisApp;->access$800()Lcom/app/orsozoxi/Others/RateThisApp$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/app/orsozoxi/Others/RateThisApp$Callback;->onNoClicked()V

    .line 271
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$4;->val$context:Landroid/content/Context;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Others/RateThisApp;->access$1100(Landroid/content/Context;Z)V

    return-void
.end method
