.class Lcom/app/orsozoxi/Youtube/MainActivityYoutube$2;
.super Ljava/lang/Object;
.source "MainActivityYoutube.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 140
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$2;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 145
    new-instance v0, Landroid/view/animation/RotateAnimation;

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    const/high16 v2, 0x43b40000    # 360.0f

    const/4 v3, 0x1

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct/range {v0 .. v6}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v1, 0x1f4

    .line 149
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 150
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$2;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 151
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$2;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$100(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V

    return-void
.end method
