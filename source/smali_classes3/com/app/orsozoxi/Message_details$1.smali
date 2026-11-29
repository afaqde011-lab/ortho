.class Lcom/app/orsozoxi/Message_details$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "Message_details.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Message_details;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Message_details;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Message_details;Z)V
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

    .line 75
    iput-object p1, p0, Lcom/app/orsozoxi/Message_details$1;->this$0:Lcom/app/orsozoxi/Message_details;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/app/orsozoxi/Message_details$1;->this$0:Lcom/app/orsozoxi/Message_details;

    invoke-static {v0}, Lcom/app/orsozoxi/Message_details;->access$000(Lcom/app/orsozoxi/Message_details;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/github/clans/fab/FloatingActionMenu;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/app/orsozoxi/Message_details$1;->this$0:Lcom/app/orsozoxi/Message_details;

    invoke-static {v0}, Lcom/app/orsozoxi/Message_details;->access$000(Lcom/app/orsozoxi/Message_details;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 81
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Message_details$1;->setEnabled(Z)V

    .line 82
    iget-object v0, p0, Lcom/app/orsozoxi/Message_details$1;->this$0:Lcom/app/orsozoxi/Message_details;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Message_details;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    return-void
.end method
