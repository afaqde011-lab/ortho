.class Lcom/app/orsozoxi/KholagyShamasMenuActivity$1;
.super Ljava/lang/Object;
.source "KholagyShamasMenuActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/KholagyShamasMenuActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/KholagyShamasMenuActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/KholagyShamasMenuActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity$1;->this$0:Lcom/app/orsozoxi/KholagyShamasMenuActivity;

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

    .line 54
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity$1;->this$0:Lcom/app/orsozoxi/KholagyShamasMenuActivity;

    const-class p4, Lcom/app/orsozoxi/MainActivity_kholagy;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 55
    const-string/jumbo p2, "type"

    const-string p4, "all"

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 56
    iget-object p2, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity$1;->this$0:Lcom/app/orsozoxi/KholagyShamasMenuActivity;

    iget-object p2, p2, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->mKholagyShamasList:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Beans/KholagyShamas;

    invoke-virtual {p2}, Lcom/app/orsozoxi/Beans/KholagyShamas;->getFileName()Ljava/lang/String;

    move-result-object p2

    const-string p3, "eid_index_file_name"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    iget-object p2, p0, Lcom/app/orsozoxi/KholagyShamasMenuActivity$1;->this$0:Lcom/app/orsozoxi/KholagyShamasMenuActivity;

    invoke-virtual {p2, p1}, Lcom/app/orsozoxi/KholagyShamasMenuActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
