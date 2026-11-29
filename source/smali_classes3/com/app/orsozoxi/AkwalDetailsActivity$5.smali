.class Lcom/app/orsozoxi/AkwalDetailsActivity$5;
.super Ljava/lang/Object;
.source "AkwalDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AkwalDetailsActivity;->initFloating()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AkwalDetailsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 383
    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$5;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 387
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$5;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AkwalDetailsActivity;->access$000(Lcom/app/orsozoxi/AkwalDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method
