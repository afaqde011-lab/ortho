.class public Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;
.super Landroidx/cursoradapter/widget/SimpleCursorAdapter;
.source "DragNDropCursorAdapter.java"

# interfaces
.implements Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;


# instance fields
.field mHandler:I

.field mPosition:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 30
    invoke-direct/range {v0 .. v6}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    .line 32
    iput p6, v0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mHandler:I

    .line 33
    invoke-direct {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->setup()V

    return-void
.end method

.method private setup()V
    .locals 3

    .line 47
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 49
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 51
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    const/4 v0, 0x0

    .line 53
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    aput v0, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public getDragHandler()I
    .locals 1

    .line 107
    iget v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mHandler:I

    return v0
.end method

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1, p2, p3}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getItemId(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getItemViewType(I)I

    move-result p1

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1, p2, p3}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->isEnabled(I)Z

    move-result p1

    return p1
.end method

.method public onItemDrag(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IJ)V
    .locals 0

    return-void
.end method

.method public onItemDrop(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IIJ)V
    .locals 0

    .line 93
    iget-object p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aget p1, p1, p3

    if-ge p3, p4, :cond_0

    :goto_0
    if-ge p3, p4, :cond_1

    .line 97
    iget-object p2, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    add-int/lit8 p5, p3, 0x1

    aget p6, p2, p5

    aput p6, p2, p3

    move p3, p5

    goto :goto_0

    :cond_0
    if-ge p4, p3, :cond_1

    :goto_1
    if-le p3, p4, :cond_1

    .line 100
    iget-object p2, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    add-int/lit8 p5, p3, -0x1

    aget p5, p2, p5

    aput p5, p2, p3

    add-int/lit8 p3, p3, -0x1

    goto :goto_1

    .line 102
    :cond_1
    iget-object p2, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    aput p1, p2, p4

    return-void
.end method

.method public swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;
    .locals 1

    .line 38
    invoke-super {p0, p1}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->swapCursor(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object p1

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->mPosition:[I

    .line 41
    invoke-direct {p0}, Lcom/app/orsozoxi/Views/DropDown/DragNDropCursorAdapter;->setup()V

    return-object p1
.end method
