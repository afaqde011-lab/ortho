.class Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;
.super Ljava/lang/Object;
.source "gcmItemsMainAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;->this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 106
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;->this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    iget-object p1, p1, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;->this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    iget-object p2, p2, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;

    invoke-static {p2}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->access$200(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;)Ljava/util/ArrayList;

    move-result-object p2

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;->this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    iget v0, v0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;->val$position:I

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/gcm_msgs;

    invoke-static {p1, p2}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->access$102(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;Lcom/app/orsozoxi/Beans/gcm_msgs;)Lcom/app/orsozoxi/Beans/gcm_msgs;

    .line 107
    iget-object p1, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;->this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    iget-object p1, p1, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;

    iget-object p2, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;->this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    iget-object p2, p2, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;->this$0:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;

    invoke-static {p2}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->access$100(Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;)Lcom/app/orsozoxi/Beans/gcm_msgs;

    move-result-object p2

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/gcm_msgs;->getMsg()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1$1;->this$1:Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;

    iget v0, v0, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter$1;->val$position:I

    invoke-virtual {p1, p2, v0}, Lcom/app/orsozoxi/Adapters/gcmItemsMainAdapter;->getallmsgsAnddeleteold(Ljava/lang/String;I)V

    return-void
.end method
