.class Lcom/app/orsozoxi/Fragments/RadioHomeFragment$3;
.super Ljava/lang/Object;
.source "RadioHomeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->setListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 399
    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$3;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 402
    const-string p1, "TAG"

    const-string v0, "TAG Tapped INOUT(IN)"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$3;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/app/orsozoxi/Others/Util;->hasConnection(Landroid/app/Activity;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 406
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$3;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f120308

    invoke-static {p1, v0}, Lcom/app/orsozoxi/Others/Util;->showToast(Landroid/app/Activity;I)V

    return-void

    .line 410
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$3;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-static {p1}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->access$100(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V

    return-void
.end method
