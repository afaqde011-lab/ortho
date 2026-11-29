.class Lcom/app/orsozoxi/TipInWordDetailsActivity$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "TipInWordDetailsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/TipInWordDetailsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;Z)V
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

    .line 98
    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->access$000(Lcom/app/orsozoxi/TipInWordDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/github/clans/fab/FloatingActionMenu;->isOpened()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->access$000(Lcom/app/orsozoxi/TipInWordDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    iput-boolean v1, v0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->backPressed:Z

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;->setEnabled(Z)V

    .line 108
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    return-void
.end method
