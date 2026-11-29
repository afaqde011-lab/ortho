.class Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;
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

    .line 454
    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 460
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_0

    .line 463
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 464
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentActivity;->stopService(Landroid/content/Intent;)Z

    return-void

    .line 467
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/Radio/SongService;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 468
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$7;->this$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentActivity;->stopService(Landroid/content/Intent;)Z

    return-void
.end method
