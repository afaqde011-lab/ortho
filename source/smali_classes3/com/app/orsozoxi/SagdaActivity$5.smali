.class Lcom/app/orsozoxi/SagdaActivity$5;
.super Ljava/lang/Object;
.source "SagdaActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SagdaActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SagdaActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SagdaActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 226
    iput-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$5;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 232
    invoke-static {}, Lcom/app/orsozoxi/SagdaActivity;->access$1000()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/app/orsozoxi/SagdaActivity;->access$700()Z

    move-result p1

    if-nez p1, :cond_0

    .line 233
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$5;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/SagdaActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1200a4

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 235
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 236
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$5;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SagdaActivity;->access$600(Lcom/app/orsozoxi/SagdaActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 238
    :cond_0
    invoke-static {p2}, Lcom/app/orsozoxi/SagdaActivity;->access$1102(Z)Z

    .line 239
    iget-object p1, p0, Lcom/app/orsozoxi/SagdaActivity$5;->this$0:Lcom/app/orsozoxi/SagdaActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/SagdaActivity;->access$800(Lcom/app/orsozoxi/SagdaActivity;)V

    return-void
.end method
