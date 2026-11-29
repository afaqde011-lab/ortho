.class Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$2;
.super Ljava/lang/Object;
.source "PlayListItemsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$2;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 137
    new-instance v0, Landroid/view/animation/RotateAnimation;

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    const/high16 v2, 0x43b40000    # 360.0f

    const/4 v3, 0x1

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct/range {v0 .. v6}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v1, 0x1f4

    .line 141
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 142
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$2;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 143
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$2;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$100(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V

    return-void
.end method
