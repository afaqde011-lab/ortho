.class Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;
.super Ljava/lang/Object;
.source "UKHorizontalScrollView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Views/UKHorizontalScrollView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyOnGlobalLayoutListener"
.end annotation


# instance fields
.field children:[Landroid/view/View;

.field parent:Landroid/view/ViewGroup;

.field scrollToViewIdx:I

.field scrollToViewPos:I

.field sizeCallback:Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;

.field final synthetic this$0:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView;Landroid/view/ViewGroup;[Landroid/view/View;ILcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->this$0:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 94
    iput p1, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->scrollToViewPos:I

    .line 109
    iput-object p2, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->parent:Landroid/view/ViewGroup;

    .line 110
    iput-object p3, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->children:[Landroid/view/View;

    .line 111
    iput p4, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->scrollToViewIdx:I

    .line 112
    iput-object p5, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->sizeCallback:Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 10

    .line 119
    iget-object v0, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->this$0:Lcom/app/orsozoxi/Views/UKHorizontalScrollView;

    .line 122
    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 128
    iget-object v1, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->sizeCallback:Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;

    invoke-interface {v1}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;->onGlobalLayout()V

    .line 130
    iget-object v1, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->children:[Landroid/view/View;

    array-length v2, v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/view/ViewGroup;->removeViewsInLayout(II)V

    .line 132
    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getMeasuredWidth()I

    move-result v1

    .line 133
    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getMeasuredHeight()I

    move-result v2

    const/4 v4, 0x2

    .line 139
    new-array v4, v4, [I

    .line 140
    iput v3, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->scrollToViewPos:I

    move v5, v3

    .line 141
    :goto_0
    iget-object v6, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->children:[Landroid/view/View;

    array-length v6, v6

    if-ge v5, v6, :cond_1

    .line 142
    iget-object v6, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->sizeCallback:Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;

    invoke-interface {v6, v5, v1, v2, v4}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$SizeCallback;->getViewSize(III[I)V

    .line 145
    iget-object v6, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->children:[Landroid/view/View;

    aget-object v6, v6, v5

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    .line 146
    iget-object v6, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->parent:Landroid/view/ViewGroup;

    iget-object v7, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->children:[Landroid/view/View;

    aget-object v7, v7, v5

    aget v8, v4, v3

    const/4 v9, 0x1

    aget v9, v4, v9

    invoke-virtual {v6, v7, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    .line 147
    iget v6, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->scrollToViewIdx:I

    if-ge v5, v6, :cond_0

    .line 148
    iget v6, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->scrollToViewPos:I

    aget v7, v4, v3

    add-int/2addr v6, v7

    iput v6, p0, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;->scrollToViewPos:I

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 155
    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener$1;

    invoke-direct {v2, p0, v0}, Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener$1;-><init>(Lcom/app/orsozoxi/Views/UKHorizontalScrollView$MyOnGlobalLayoutListener;Landroid/widget/HorizontalScrollView;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
