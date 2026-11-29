.class Lcom/app/orsozoxi/MainActivity_Bible$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "MainActivity_Bible.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_Bible;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_Bible;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible;Z)V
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

    .line 202
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 207
    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/github/clans/fab/FloatingActionMenu;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$000(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$100(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    .line 212
    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$100(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/github/clans/fab/FloatingActionMenu;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 214
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->access$100(Lcom/app/orsozoxi/MainActivity_Bible;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void

    .line 217
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iput-boolean v1, v0, Lcom/app/orsozoxi/MainActivity_Bible;->backPressed:Z

    const/4 v0, 0x0

    .line 219
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/MainActivity_Bible$1;->setEnabled(Z)V

    .line 220
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_Bible$1;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_Bible;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    return-void
.end method
