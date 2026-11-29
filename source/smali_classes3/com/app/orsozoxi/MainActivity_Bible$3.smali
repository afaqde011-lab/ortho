.class Lcom/app/orsozoxi/MainActivity_Bible$3;
.super Ljava/lang/Object;
.source "MainActivity_Bible.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_Bible;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_Bible;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_Bible;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$3;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 316
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_Bible$3;->this$0:Lcom/app/orsozoxi/MainActivity_Bible;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_Bible;->slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-virtual {p1}, Lcom/navdrawer/SimpleSideDrawer;->toggleLeftDrawer()V

    return-void
.end method
