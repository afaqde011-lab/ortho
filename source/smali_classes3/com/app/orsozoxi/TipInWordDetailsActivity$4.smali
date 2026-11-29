.class Lcom/app/orsozoxi/TipInWordDetailsActivity$4;
.super Ljava/lang/Object;
.source "TipInWordDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/TipInWordDetailsActivity;->initFloating()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$4;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 325
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity$4;->this$0:Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->access$000(Lcom/app/orsozoxi/TipInWordDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method
