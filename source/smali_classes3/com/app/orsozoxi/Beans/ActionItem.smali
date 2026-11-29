.class public Lcom/app/orsozoxi/Beans/ActionItem;
.super Ljava/lang/Object;
.source "ActionItem.java"


# instance fields
.field private actionId:I

.field private icon:Landroid/graphics/drawable/Drawable;

.field private selected:Z

.field private sticky:Z

.field private thumb:Landroid/graphics/Bitmap;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 40
    invoke-direct {p0, v0, v1, v1}, Lcom/app/orsozoxi/Beans/ActionItem;-><init>(ILjava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public constructor <init>(ILandroid/graphics/drawable/Drawable;)V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, v0, p2}, Lcom/app/orsozoxi/Beans/ActionItem;-><init>(ILjava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, p2, v0}, Lcom/app/orsozoxi/Beans/ActionItem;-><init>(ILjava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p2, p0, Lcom/app/orsozoxi/Beans/ActionItem;->title:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/app/orsozoxi/Beans/ActionItem;->icon:Landroid/graphics/drawable/Drawable;

    .line 33
    iput p1, p0, Lcom/app/orsozoxi/Beans/ActionItem;->actionId:I

    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 59
    invoke-direct {p0, v0, v1, p1}, Lcom/app/orsozoxi/Beans/ActionItem;-><init>(ILjava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public getActionId()I
    .locals 1

    .line 120
    iget v0, p0, Lcom/app/orsozoxi/Beans/ActionItem;->actionId:I

    return v0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/ActionItem;->icon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getThumb()Landroid/graphics/Bitmap;
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/ActionItem;->thumb:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/ActionItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isSelected()Z
    .locals 1

    .line 154
    iget-boolean v0, p0, Lcom/app/orsozoxi/Beans/ActionItem;->selected:Z

    return v0
.end method

.method public isSticky()Z
    .locals 1

    .line 136
    iget-boolean v0, p0, Lcom/app/orsozoxi/Beans/ActionItem;->sticky:Z

    return v0
.end method

.method public setActionId(I)V
    .locals 0

    .line 113
    iput p1, p0, Lcom/app/orsozoxi/Beans/ActionItem;->actionId:I

    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/ActionItem;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 145
    iput-boolean p1, p0, Lcom/app/orsozoxi/Beans/ActionItem;->selected:Z

    return-void
.end method

.method public setSticky(Z)V
    .locals 0

    .line 129
    iput-boolean p1, p0, Lcom/app/orsozoxi/Beans/ActionItem;->sticky:Z

    return-void
.end method

.method public setThumb(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/ActionItem;->thumb:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/ActionItem;->title:Ljava/lang/String;

    return-void
.end method
