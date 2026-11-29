.class Lcom/app/orsozoxi/Others/RateThisApp$5;
.super Ljava/lang/Object;
.source "RateThisApp.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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

    .line 274
    iput-object p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$5;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 277
    invoke-static {}, Lcom/app/orsozoxi/Others/RateThisApp;->access$800()Lcom/app/orsozoxi/Others/RateThisApp$Callback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 278
    invoke-static {}, Lcom/app/orsozoxi/Others/RateThisApp;->access$800()Lcom/app/orsozoxi/Others/RateThisApp$Callback;

    move-result-object p1

    invoke-interface {p1}, Lcom/app/orsozoxi/Others/RateThisApp$Callback;->onCancelClicked()V

    .line 280
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$5;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/app/orsozoxi/Others/RateThisApp;->access$1200(Landroid/content/Context;)V

    .line 281
    iget-object p1, p0, Lcom/app/orsozoxi/Others/RateThisApp$5;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/app/orsozoxi/Others/RateThisApp;->access$1300(Landroid/content/Context;)V

    return-void
.end method
