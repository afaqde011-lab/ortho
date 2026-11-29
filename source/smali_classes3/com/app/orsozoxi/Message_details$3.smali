.class Lcom/app/orsozoxi/Message_details$3;
.super Ljava/lang/Object;
.source "Message_details.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Message_details;->initFloating()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Message_details;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Message_details;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 251
    iput-object p1, p0, Lcom/app/orsozoxi/Message_details$3;->this$0:Lcom/app/orsozoxi/Message_details;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 255
    iget-object p1, p0, Lcom/app/orsozoxi/Message_details$3;->this$0:Lcom/app/orsozoxi/Message_details;

    invoke-static {p1}, Lcom/app/orsozoxi/Message_details;->access$000(Lcom/app/orsozoxi/Message_details;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method
