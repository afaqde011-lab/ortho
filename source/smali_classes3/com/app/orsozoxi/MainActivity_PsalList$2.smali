.class Lcom/app/orsozoxi/MainActivity_PsalList$2;
.super Ljava/lang/Object;
.source "MainActivity_PsalList.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 69
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_PsalList$2;->this$0:Lcom/app/orsozoxi/MainActivity_PsalList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 75
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_PsalList$2;->this$0:Lcom/app/orsozoxi/MainActivity_PsalList;

    const-class p4, Lcom/app/orsozoxi/MainActivity_absalmodyaKiahk;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 76
    const-string p2, "day"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 77
    iget-object p2, p0, Lcom/app/orsozoxi/MainActivity_PsalList$2;->this$0:Lcom/app/orsozoxi/MainActivity_PsalList;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/MainActivity_PsalList;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
