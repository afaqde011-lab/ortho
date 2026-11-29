.class public Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;
.super Landroidx/recyclerview/widget/LinearLayoutManager;
.source "WrappingLinearLayoutManager.java"


# instance fields
.field private mMeasuredDimension:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 20
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->mMeasuredDimension:[I

    return-void
.end method

.method private measureScrapChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;III[I)V
    .locals 5

    .line 82
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;

    move-result-object p2

    .line 83
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    .line 84
    aput v3, p5, v3

    .line 85
    aput v3, p5, v2

    return-void

    .line 89
    :cond_0
    invoke-super {p0, p2, v3, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V

    .line 90
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    .line 93
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getPaddingRight()I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getDecoratedLeft(Landroid/view/View;)I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getDecoratedRight(Landroid/view/View;)I

    move-result v4

    add-int/2addr v1, v4

    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->width:I

    .line 91
    invoke-static {p3, v1, v4}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p3

    .line 97
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getPaddingBottom()I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getDecoratedBottom(Landroid/view/View;)I

    move-result v4

    add-int/2addr v1, v4

    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->height:I

    .line 95
    invoke-static {p4, v1, v4}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result p4

    .line 99
    invoke-virtual {p2, p3, p4}, Landroid/view/View;->measure(II)V

    .line 102
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getDecoratedMeasuredWidth(Landroid/view/View;)I

    move-result p3

    iget p4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I

    add-int/2addr p3, p4

    iget p4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I

    add-int/2addr p3, p4

    aput p3, p5, v3

    .line 103
    invoke-virtual {p0, p2}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I

    move-result p3

    iget p4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    add-int/2addr p3, p4

    iget p4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I

    add-int/2addr p3, p4

    aput p3, p5, v2

    .line 104
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public canScrollVertically()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onMeasure(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
    .locals 14

    .line 30
    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 31
    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 33
    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 34
    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    const/4 v4, 0x0

    move v7, v4

    move v11, v7

    move v12, v11

    .line 38
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getItemCount()I

    move-result v5

    if-ge v7, v5, :cond_2

    .line 39
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->getOrientation()I

    move-result v5

    const/4 v13, 0x1

    if-nez v5, :cond_0

    .line 41
    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    iget-object v10, p0, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->mMeasuredDimension:[I

    move-object v5, p0

    move-object v6, p1

    move/from16 v9, p4

    .line 40
    invoke-direct/range {v5 .. v10}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->measureScrapChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;III[I)V

    .line 45
    iget-object v6, p0, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->mMeasuredDimension:[I

    aget v8, v6, v4

    add-int/2addr v12, v8

    if-nez v7, :cond_1

    .line 47
    aget v11, v6, v13

    goto :goto_1

    .line 52
    :cond_0
    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    iget-object v10, p0, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->mMeasuredDimension:[I

    move-object v5, p0

    move-object v6, p1

    move/from16 v8, p3

    .line 50
    invoke-direct/range {v5 .. v10}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->measureScrapChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;III[I)V

    .line 55
    iget-object v6, p0, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->mMeasuredDimension:[I

    aget v8, v6, v13

    add-int/2addr v11, v8

    if-nez v7, :cond_1

    .line 57
    aget v12, v6, v4

    :cond_1
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    const/high16 p1, 0x40000000    # 2.0f

    if-eq v0, p1, :cond_3

    move v2, v12

    :cond_3
    if-eq v1, p1, :cond_4

    move v3, v11

    .line 76
    :cond_4
    invoke-virtual {p0, v2, v3}, Lcom/app/orsozoxi/Views/WrappingLinearLayoutManager;->setMeasuredDimension(II)V

    return-void
.end method
