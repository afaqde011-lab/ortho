.class Lcom/app/orsozoxi/NewsActivationActivity$2;
.super Ljava/lang/Object;
.source "NewsActivationActivity.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/NewsActivationActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/NewsActivationActivity;

.field final synthetic val$terms:Lcom/app/orsozoxi/Others/SavePrefs;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/NewsActivationActivity;Lcom/app/orsozoxi/Others/SavePrefs;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->this$0:Lcom/app/orsozoxi/NewsActivationActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->val$terms:Lcom/app/orsozoxi/Others/SavePrefs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 0

    const p1, 0x7f09050f

    if-ne p2, p1, :cond_0

    .line 60
    iget-object p1, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->this$0:Lcom/app/orsozoxi/NewsActivationActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/NewsActivationActivity;->access$000(Lcom/app/orsozoxi/NewsActivationActivity;)Lcom/app/orsozoxi/Beans/NewsActivition;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/NewsActivition;->setNewsActivated(Z)V

    .line 61
    iget-object p1, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->val$terms:Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object p2, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->this$0:Lcom/app/orsozoxi/NewsActivationActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/NewsActivationActivity;->access$000(Lcom/app/orsozoxi/NewsActivationActivity;)Lcom/app/orsozoxi/Beans/NewsActivition;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void

    .line 65
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->this$0:Lcom/app/orsozoxi/NewsActivationActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/NewsActivationActivity;->access$000(Lcom/app/orsozoxi/NewsActivationActivity;)Lcom/app/orsozoxi/Beans/NewsActivition;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Beans/NewsActivition;->setNewsActivated(Z)V

    .line 66
    iget-object p1, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->val$terms:Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object p2, p0, Lcom/app/orsozoxi/NewsActivationActivity$2;->this$0:Lcom/app/orsozoxi/NewsActivationActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/NewsActivationActivity;->access$000(Lcom/app/orsozoxi/NewsActivationActivity;)Lcom/app/orsozoxi/Beans/NewsActivition;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/app/orsozoxi/Others/SavePrefs;->save(Ljava/lang/Object;)V

    return-void
.end method
