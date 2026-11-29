.class Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener$1;
.super Ljava/lang/Object;
.source "UKHorizontalScrollView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->onGlobalLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;

.field final synthetic val$me:Landroid/widget/HorizontalScrollView;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;Landroid/widget/HorizontalScrollView;)V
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

    .line 155
    iput-object p1, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener$1;->this$1:Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;

    iput-object p2, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener$1;->val$me:Landroid/widget/HorizontalScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 158
    iget-object v0, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener$1;->val$me:Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener$1;->this$1:Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;

    iget v1, v1, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->scrollToViewPos:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/HorizontalScrollView;->scrollBy(II)V

    return-void
.end method
