.class public Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;
.super Landroid/widget/SimpleAdapter;
.source "DragNDropSimpleAdapter.java"

# interfaces
.implements Lcom/app/orsozoxi/Views/DropDown/DragNDropAdapter;


# instance fields
.field mHandler:I

.field private mPosition:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;>;I[",
            "Ljava/lang/String;",
            "[II)V"
        }
    .end annotation

    .line 40
    invoke-direct/range {p0 .. p5}, Landroid/widget/SimpleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[I)V

    move-object p1, p0

    .line 42
    iput p6, p1, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mHandler:I

    .line 43
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->setup(I)V

    return-void
.end method

.method private setup(I)V
    .locals 2

    .line 47
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 49
    iget-object v1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aput v0, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getDragHandler()I
    .locals 1

    .line 103
    iget v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mHandler:I

    return v0
.end method

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1, p2, p3}, Landroid/widget/SimpleAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroid/widget/SimpleAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroid/widget/SimpleAdapter;->getItemId(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroid/widget/SimpleAdapter;->getItemViewType(I)I

    move-result p1

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1, p2, p3}, Landroid/widget/SimpleAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getmPosition()[I
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    return-object v0
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aget p1, v0, p1

    invoke-super {p0, p1}, Landroid/widget/SimpleAdapter;->isEnabled(I)Z

    move-result p1

    return p1
.end method

.method public onItemDrag(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IJ)V
    .locals 0

    return-void
.end method

.method public onItemDrop(Lcom/app/orsozoxi/Views/DropDown/DragNDropListView;Landroid/view/View;IIJ)V
    .locals 0

    .line 89
    iget-object p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aget p1, p1, p3

    if-ge p3, p4, :cond_0

    :goto_0
    if-ge p3, p4, :cond_1

    .line 93
    iget-object p2, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    add-int/lit8 p5, p3, 0x1

    aget p6, p2, p5

    aput p6, p2, p3

    move p3, p5

    goto :goto_0

    :cond_0
    if-ge p4, p3, :cond_1

    :goto_1
    if-le p3, p4, :cond_1

    .line 96
    iget-object p2, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    add-int/lit8 p5, p3, -0x1

    aget p5, p2, p5

    aput p5, p2, p3

    add-int/lit8 p3, p3, -0x1

    goto :goto_1

    .line 98
    :cond_1
    iget-object p2, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    aput p1, p2, p4

    return-void
.end method

.method public setmPosition([I)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/app/orsozoxi/Views/DropDown/DragNDropSimpleAdapter;->mPosition:[I

    return-void
.end method
