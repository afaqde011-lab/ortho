.class Lcom/app/orsozoxi/NewRadioActivity$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "NewRadioActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/NewRadioActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/NewRadioActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/NewRadioActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/app/orsozoxi/NewRadioActivity$1;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 3

    const/4 v0, 0x0

    .line 52
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/NewRadioActivity$1;->setEnabled(Z)V

    .line 53
    iget-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity$1;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/NewRadioActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    .line 55
    iget-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity$1;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    const v1, 0x7f0904e0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/NewRadioActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 57
    iget-object v0, p0, Lcom/app/orsozoxi/NewRadioActivity$1;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    .line 58
    invoke-virtual {v0}, Lcom/app/orsozoxi/NewRadioActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/NewRadioActivity$1;->this$0:Lcom/app/orsozoxi/NewRadioActivity;

    const v2, 0x7f120376

    .line 59
    invoke-virtual {v1, v2}, Lcom/app/orsozoxi/NewRadioActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->stopPlayer()V

    .line 65
    :cond_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 66
    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_1
    return-void
.end method
