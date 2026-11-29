.class Lcom/app/orsozoxi/MainActivity_sanksar$2;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_sanksar;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_sanksar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$2;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 131
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$2;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    iget-object p1, p1, Lcom/app/orsozoxi/MainActivity_sanksar;->slide_me:Lcom/navdrawer/SimpleSideDrawer;

    invoke-virtual {p1}, Lcom/navdrawer/SimpleSideDrawer;->toggleLeftDrawer()V

    return-void
.end method
