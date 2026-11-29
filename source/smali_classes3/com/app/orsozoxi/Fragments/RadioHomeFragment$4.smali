.class Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;
.super Ljava/lang/Object;
.source "RadioHomeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->setListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 415
    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 419
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/NewRadioActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/NewRadioActivity;->dismissProgress2()V

    const/4 p1, 0x1

    .line 420
    sput-boolean p1, Lcom/app/orsozoxi/Radio/PlayerConstants;->SONG_PAUSED:Z

    .line 421
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->updateUI()V

    .line 422
    invoke-static {}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->changeButton()V

    .line 423
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Radio/Controls;->pauseControl(Landroid/content/Context;)V

    .line 436
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$4;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {v1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "STOP_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
