.class Lcom/app/orsozoxi/ShowHighlightsActivity$1;
.super Ljava/lang/Object;
.source "ShowHighlightsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ShowHighlightsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

.field final synthetic val$slide_me:Lcom/navdrawer/SimpleSideDrawer;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ShowHighlightsActivity;Lcom/navdrawer/SimpleSideDrawer;)V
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

    .line 105
    iput-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$1;->this$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$1;->val$slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 110
    iget-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$1;->val$slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-virtual {p1}, Lcom/navdrawer/SimpleSideDrawer;->toggleLeftDrawer()V

    return-void
.end method
