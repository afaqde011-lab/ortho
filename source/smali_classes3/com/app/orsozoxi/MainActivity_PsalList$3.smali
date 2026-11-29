.class Lcom/app/orsozoxi/MainActivity_PsalList$3;
.super Ljava/lang/Object;
.source "MainActivity_PsalList.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity_PsalList;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity_PsalList;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity_PsalList;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_PsalList$3;->this$0:Lcom/app/orsozoxi/MainActivity_PsalList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 86
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_PsalList$3;->this$0:Lcom/app/orsozoxi/MainActivity_PsalList;

    const-class v1, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 87
    const-string v0, "isAdd"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 88
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_PsalList$3;->this$0:Lcom/app/orsozoxi/MainActivity_PsalList;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivity_PsalList;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
