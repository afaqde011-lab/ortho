.class Lcom/app/orsozoxi/AkwalDetailsActivity$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "AkwalDetailsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AkwalDetailsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AkwalDetailsActivity;Z)V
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

    .line 90
    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$1;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$1;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->access$000(Lcom/app/orsozoxi/AkwalDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/github/clans/fab/FloatingActionMenu;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$1;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->access$000(Lcom/app/orsozoxi/AkwalDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 97
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity$1;->setEnabled(Z)V

    .line 98
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$1;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    return-void
.end method
