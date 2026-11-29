.class Lcom/app/orsozoxi/AkwalDetailsActivity$4;
.super Ljava/lang/Object;
.source "AkwalDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/AkwalDetailsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/AkwalDetailsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 239
    iput-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$4;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 244
    iget-object p1, p0, Lcom/app/orsozoxi/AkwalDetailsActivity$4;->this$0:Lcom/app/orsozoxi/AkwalDetailsActivity;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/AkwalDetailsActivity;->showDialog(I)V

    const/4 p1, 0x0

    return p1
.end method
