.class Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter$1;
.super Ljava/lang/Object;
.source "ApsalmodyMultiSelectListFavouriteActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 330
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter$1;->this$0:Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$SelectArralAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 332
    check-cast p1, Landroid/widget/CheckBox;

    .line 333
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;

    .line 334
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/ApsalmodyMultiSelectListFavouriteActivity$mItems;->setChecked(Z)V

    return-void
.end method
