.class Lcom/app/orsozoxi/AyatDetailsActivity$5;
.super Ljava/lang/Object;
.source "AyatDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AyatDetailsActivity;->initFloating()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/AyatDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AyatDetailsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity$5;->this$0:Lcom/app/orsozoxi/AyatDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 193
    iget-object p1, p0, Lcom/app/orsozoxi/AyatDetailsActivity$5;->this$0:Lcom/app/orsozoxi/AyatDetailsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/AyatDetailsActivity;->access$000(Lcom/app/orsozoxi/AyatDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method
