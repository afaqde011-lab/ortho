.class Lcom/app/orsozoxi/MainActivity$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity;Z)V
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

    .line 110
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity$1;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity$1;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity;->access$000(Lcom/app/orsozoxi/MainActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/github/clans/fab/FloatingActionMenu;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity$1;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/MainActivity;->access$000(Lcom/app/orsozoxi/MainActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity$1;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity;->closeAlert()V

    return-void
.end method
