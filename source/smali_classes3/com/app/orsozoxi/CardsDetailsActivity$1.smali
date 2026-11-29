.class Lcom/app/orsozoxi/CardsDetailsActivity$1;
.super Ljava/lang/Object;
.source "CardsDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/CardsDetailsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/CardsDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/CardsDetailsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity$1;->this$0:Lcom/app/orsozoxi/CardsDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 90
    iget-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity$1;->this$0:Lcom/app/orsozoxi/CardsDetailsActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->isStoragePermissionGranted()Z

    return-void
.end method
