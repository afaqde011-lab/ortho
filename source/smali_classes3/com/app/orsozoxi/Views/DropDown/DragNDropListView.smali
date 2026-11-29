.class public Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;
.super Landroid/widget/ListView;
.source "DragNDropListView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;
    }
.end annotation


# instance fields
.field private isDraggingEnabled:Z

.field mDragHandler:I

.field mDragMode:Z

.field mDragNDropListener:Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;

.field mDragPointOffset:I

.field mDragView:Landroid/widget/ImageView;

.field mStartPosition:I

.field mWm:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 43
    iput p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    const/4 p1, 0x0

    .line 45
    iput p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragHandler:I

    const/4 p1, 0x1

    .line 290
    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->isDraggingEnabled:Z

    .line 58
    invoke-direct {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 43
    iput p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    const/4 p1, 0x0

    .line 45
    iput p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragHandler:I

    const/4 p1, 0x1

    .line 290
    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->isDraggingEnabled:Z

    .line 64
    invoke-direct {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 43
    iput p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    const/4 p1, 0x0

    .line 45
    iput p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragHandler:I

    const/4 p1, 0x1

    .line 290
    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->isDraggingEnabled:Z

    .line 70
    invoke-direct {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->init()V

    return-void
.end method

.method private drag(II)V
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 283
    :cond_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 284
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 285
    iget p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragPointOffset:I

    sub-int/2addr p2, p1

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 287
    iget-object p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mWm:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private init()V
    .locals 2

    .line 52
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mWm:Landroid/view/WindowManager;

    return-void
.end method

.method private startDrag(II)V
    .locals 6

    .line 176
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    .line 180
    :cond_0
    iget p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getItemIdAtPosition(I)J

    move-result-wide v4

    .line 182
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragNDropListener:Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;

    if-eqz v0, :cond_1

    .line 183
    iget v3, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    move-object v1, p0

    invoke-interface/range {v0 .. v5}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;->onItemDrag(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IJ)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    .line 185
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    .line 189
    instance-of v0, p1, Landroid/widget/WrapperListAdapter;

    if-eqz v0, :cond_2

    .line 190
    check-cast p1, Landroid/widget/WrapperListAdapter;

    invoke-interface {p1}, Landroid/widget/WrapperListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;

    goto :goto_1

    .line 192
    :cond_2
    check-cast p1, Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;

    :goto_1
    move-object v0, p1

    .line 195
    iget v3, v1, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    invoke-interface/range {v0 .. v5}, Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;->onItemDrag(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IJ)V

    const/4 p1, 0x1

    .line 197
    invoke-virtual {v2, p1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 201
    invoke-virtual {v2}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 203
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/16 v3, 0x30

    .line 204
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v3, 0x0

    .line 205
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 206
    iget v4, v1, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragPointOffset:I

    sub-int/2addr p2, v4

    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 p2, -0x2

    .line 208
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 209
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/16 p2, 0x398

    .line 210
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 p2, -0x3

    .line 215
    iput p2, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 216
    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 218
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 219
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 220
    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 222
    iget-object p1, v1, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mWm:Landroid/view/WindowManager;

    invoke-interface {p1, v3, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    iput-object v3, v1, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    const/4 p1, 0x4

    .line 225
    invoke-virtual {v2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 226
    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private stopDrag(II)V
    .locals 8

    .line 235
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 237
    :cond_0
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 p1, -0x1

    if-eq p2, p1, :cond_3

    .line 240
    iget v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getItemIdAtPosition(I)J

    move-result-wide v6

    .line 242
    iget-object v1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragNDropListener:Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;

    if-eqz v1, :cond_1

    .line 243
    iget v4, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    move-object v2, p0

    move v5, p2

    invoke-interface/range {v1 .. v7}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;->onItemDrop(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IIJ)V

    goto :goto_0

    :cond_1
    move-object v2, p0

    move v5, p2

    .line 245
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p2

    .line 249
    instance-of v0, p2, Landroid/widget/WrapperListAdapter;

    if-eqz v0, :cond_2

    .line 250
    check-cast p2, Landroid/widget/WrapperListAdapter;

    invoke-interface {p2}, Landroid/widget/WrapperListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    move-result-object p2

    check-cast p2, Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;

    goto :goto_1

    .line 252
    :cond_2
    check-cast p2, Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;

    :goto_1
    move-object v1, p2

    .line 255
    iget v4, v2, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    invoke-interface/range {v1 .. v7}, Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;->onItemDrop(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IIJ)V

    goto :goto_2

    :cond_3
    move-object v2, p0

    .line 258
    :goto_2
    iget-object p2, v2, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 259
    iget-object p2, v2, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mWm:Landroid/view/WindowManager;

    iget-object v0, v2, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    invoke-interface {p2, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 261
    iget-object p2, v2, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 262
    iput-object v0, v2, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    const/4 p2, 0x0

    .line 264
    invoke-virtual {v3, p2}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 265
    invoke-virtual {v3}, Landroid/view/View;->destroyDrawingCache()V

    .line 267
    invoke-virtual {v3, p2}, Landroid/view/View;->setVisibility(I)V

    .line 269
    iput p1, v2, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    .line 271
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->invalidateViews()V

    return-void
.end method


# virtual methods
.method public getDragView()Landroid/view/View;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public isDrag(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 89
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 90
    :cond_0
    iget v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragHandler:I

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    .line 92
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 93
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 95
    invoke-virtual {p0, v0, p1}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->pointToPosition(II)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2

    return v2

    .line 99
    :cond_2
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getFirstVisiblePosition()I

    move-result v4

    sub-int/2addr v3, v4

    .line 100
    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 101
    iget v4, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragHandler:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_3

    return v2

    .line 105
    :cond_3
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v5

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v6

    add-int/2addr v5, v6

    .line 106
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v6, v5

    .line 107
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    add-int/2addr v3, v7

    .line 108
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v4, v3

    if-gt v3, v0, :cond_4

    if-gt v0, v4, :cond_4

    if-gt v5, p1, :cond_4

    if-gt p1, v6, :cond_4

    return v1

    :cond_4
    return v2
.end method

.method public isDragging()Z
    .locals 1

    .line 114
    iget-boolean v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragMode:Z

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 123
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 124
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 125
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    const/4 v3, 0x1

    if-nez v0, :cond_0

    .line 128
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->isDrag(Landroid/view/MotionEvent;)Z

    move-result v4

    if-eqz v4, :cond_0

    iput-boolean v3, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragMode:Z

    .line 130
    :cond_0
    iget-boolean v4, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragMode:Z

    if-eqz v4, :cond_6

    iget-boolean v4, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->isDraggingEnabled:Z

    if-nez v4, :cond_1

    goto :goto_2

    :cond_1
    const/4 v4, 0x0

    const/4 v5, -0x1

    if-eqz v0, :cond_4

    const/4 p1, 0x2

    if-eq v0, p1, :cond_3

    .line 152
    iput-boolean v4, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragMode:Z

    .line 155
    iget p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    if-eq p1, v5, :cond_5

    .line 157
    invoke-virtual {p0, v1, v2}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->pointToPosition(II)I

    move-result p1

    .line 158
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getCount()I

    move-result v0

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getFooterViewsCount()I

    move-result v1

    sub-int/2addr v0, v1

    sub-int/2addr v0, v3

    if-le p1, v0, :cond_2

    goto :goto_0

    :cond_2
    move v5, p1

    .line 161
    :goto_0
    iget p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getFirstVisiblePosition()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-direct {p0, p1, v5}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->stopDrag(II)V

    goto :goto_1

    .line 147
    :cond_3
    invoke-direct {p0, v4, v2}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->drag(II)V

    goto :goto_1

    .line 134
    :cond_4
    invoke-virtual {p0, v1, v2}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->pointToPosition(II)I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mStartPosition:I

    if-eq v0, v5, :cond_5

    .line 137
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getFirstVisiblePosition()I

    move-result v1

    sub-int/2addr v0, v1

    .line 138
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    sub-int v1, v2, v1

    iput v1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragPointOffset:I

    .line 139
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    sub-int/2addr p1, v2

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragPointOffset:I

    .line 141
    invoke-direct {p0, v0, v2}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->startDrag(II)V

    .line 142
    invoke-direct {p0, v4, v2}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->drag(II)V

    :cond_5
    :goto_1
    return v3

    .line 130
    :cond_6
    :goto_2
    invoke-super {p0, p1}, Landroid/widget/ListView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setDragNDropAdapter(Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;)V
    .locals 1

    .line 78
    invoke-interface {p1}, Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;->getDragHandler()I

    move-result v0

    iput v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragHandler:I

    .line 79
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setDraggingEnabled(Z)V
    .locals 0

    .line 294
    iput-boolean p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->isDraggingEnabled:Z

    return-void
.end method

.method public setOnItemDragNDropListener(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;->mDragNDropListener:Lcom/app/orsozoxi/Views/DropDown/DragNDropListView$OnItemDragNDropListener;

    return-void
.end method
