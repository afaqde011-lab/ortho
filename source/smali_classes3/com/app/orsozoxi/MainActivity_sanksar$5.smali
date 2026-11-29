.class Lcom/app/orsozoxi/MainActivity_sanksar$5;
.super Ljava/lang/Object;
.source "MainActivity_sanksar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_sanksar;->initFloating()V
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

    .line 328
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$5;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 332
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity_sanksar$5;->this$0:Lcom/app/orsozoxi/MainActivity_sanksar;

    invoke-static {p1}, Lcom/app/orsozoxi/MainActivity_sanksar;->access$100(Lcom/app/orsozoxi/MainActivity_sanksar;)Lcom/github/clans/fab/FloatingActionMenu;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    return-void
.end method
