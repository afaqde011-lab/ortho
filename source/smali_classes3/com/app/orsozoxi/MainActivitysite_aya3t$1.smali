.class Lcom/app/orsozoxi/MainActivitysite_aya3t$1;
.super Ljava/lang/Object;
.source "MainActivitysite_aya3t.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivitysite_aya3t;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

.field final synthetic val$slide_me:Lcom/navdrawer/SimpleSideDrawer;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivitysite_aya3t;Lcom/navdrawer/SimpleSideDrawer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$1;->this$0:Lcom/app/orsozoxi/MainActivitysite_aya3t;

    iput-object p2, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$1;->val$slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 105
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivitysite_aya3t$1;->val$slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-virtual {p1}, Lcom/navdrawer/SimpleSideDrawer;->toggleLeftDrawer()V

    return-void
.end method
