.class Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter$1;
.super Ljava/lang/Object;
.source "ApsalmodySaintsSelectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 379
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter$1;->this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$SelectArralAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 381
    check-cast p1, Landroid/widget/CheckBox;

    .line 382
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;

    .line 383
    invoke-virtual {v0}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->isByDefault()Z

    move-result v1

    if-nez v1, :cond_0

    .line 385
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setChecked(Z)V

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 388
    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->setChecked(Z)V

    .line 389
    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
