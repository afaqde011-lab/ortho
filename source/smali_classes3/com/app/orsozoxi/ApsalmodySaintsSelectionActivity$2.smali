.class Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$2;
.super Ljava/lang/Object;
.source "ApsalmodySaintsSelectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 114
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->access$100(Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;)V

    .line 115
    iget-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$2;->this$0:Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;->finish()V

    return-void
.end method
