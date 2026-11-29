.class Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;
.super Ljava/lang/Object;
.source "PsalmodyListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;I)V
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

    .line 71
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    iput p2, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 76
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 78
    const-string v0, "isAdd"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 79
    iget v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;->val$position:I

    add-int/lit8 v0, v0, -0x8

    const-string v1, "id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 80
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter$1;->this$0:Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;

    invoke-static {v0}, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;->access$000(Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyListAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
