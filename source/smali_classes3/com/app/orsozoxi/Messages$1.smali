.class Lcom/app/orsozoxi/Messages$1;
.super Ljava/lang/Object;
.source "Messages.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Messages;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Messages;

.field final synthetic val$commentsListInc:Ljava/util/ArrayList;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Messages;Ljava/util/ArrayList;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lcom/app/orsozoxi/Messages$1;->this$0:Lcom/app/orsozoxi/Messages;

    iput-object p2, p0, Lcom/app/orsozoxi/Messages$1;->val$commentsListInc:Ljava/util/ArrayList;

    iput p3, p0, Lcom/app/orsozoxi/Messages$1;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 126
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 127
    iget-object p2, p0, Lcom/app/orsozoxi/Messages$1;->this$0:Lcom/app/orsozoxi/Messages;

    const-class p4, Lcom/app/orsozoxi/Message_details;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 128
    iget-object p2, p0, Lcom/app/orsozoxi/Messages$1;->val$commentsListInc:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getMsg()Ljava/lang/String;

    move-result-object p2

    const-string p4, "msg"

    invoke-virtual {p1, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 129
    iget-object p2, p0, Lcom/app/orsozoxi/Messages$1;->val$commentsListInc:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getImagelink()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo p3, "url"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    const-string/jumbo p2, "type"

    iget p3, p0, Lcom/app/orsozoxi/Messages$1;->val$type:I

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 132
    iget-object p2, p0, Lcom/app/orsozoxi/Messages$1;->this$0:Lcom/app/orsozoxi/Messages;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/Messages;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
