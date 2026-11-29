.class Lcom/app/orsozoxi/KatamarasTafserActivity$2;
.super Ljava/lang/Object;
.source "KatamarasTafserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/KatamarasTafserActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/KatamarasTafserActivity;

.field final synthetic val$slide_me:Lcom/navdrawer/SimpleSideDrawer;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/KatamarasTafserActivity;Lcom/navdrawer/SimpleSideDrawer;)V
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

    .line 87
    iput-object p1, p0, Lcom/app/orsozoxi/KatamarasTafserActivity$2;->this$0:Lcom/app/orsozoxi/KatamarasTafserActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/KatamarasTafserActivity$2;->val$slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 92
    iget-object p1, p0, Lcom/app/orsozoxi/KatamarasTafserActivity$2;->val$slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-virtual {p1}, Lcom/navdrawer/SimpleSideDrawer;->toggleLeftDrawer()V

    return-void
.end method
