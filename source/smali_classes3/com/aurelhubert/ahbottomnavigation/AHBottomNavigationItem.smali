.class public Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;
.super Ljava/lang/Object;
.source "AHBottomNavigationItem.java"


# instance fields
.field private color:I

.field private colorRes:I

.field private drawable:Landroid/graphics/drawable/Drawable;

.field private drawableRes:I

.field private title:Ljava/lang/String;

.field private titleRes:I


# direct methods
.method public constructor <init>(III)V
    .locals 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, ""

    iput-object v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    const v0, -0x777778

    .line 22
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    .line 65
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    .line 66
    iput p2, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    .line 67
    iput p3, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, -0x777778

    .line 22
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    .line 30
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    .line 41
    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    .line 42
    iput p2, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    .line 30
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    .line 52
    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    .line 53
    iput p2, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    .line 54
    iput p3, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, -0x777778

    .line 22
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    .line 27
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    .line 30
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    .line 77
    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    .line 78
    iput-object p2, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;I)V
    .locals 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    .line 27
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    .line 30
    iput v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    .line 89
    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    .line 90
    iput-object p2, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawable:Landroid/graphics/drawable/Drawable;

    .line 91
    iput p3, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    return-void
.end method


# virtual methods
.method public getColor(Landroid/content/Context;)I
    .locals 1

    .line 112
    iget v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    if-eqz v0, :cond_0

    .line 113
    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1

    .line 115
    :cond_0
    iget p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    return p1
.end method

.method public getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 129
    iget v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    if-eqz v0, :cond_0

    .line 131
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroidx/vectordrawable/graphics/drawable/VectorDrawableCompat;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 133
    :catch_0
    iget v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 136
    :cond_0
    iget-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawable:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method public getTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 95
    iget v0, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 98
    :cond_0
    iget-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    return-object p1
.end method

.method public setColor(I)V
    .locals 0

    .line 119
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    const/4 p1, 0x0

    .line 120
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    return-void
.end method

.method public setColorRes(I)V
    .locals 0

    .line 124
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->colorRes:I

    const/4 p1, 0x0

    .line 125
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->color:I

    return-void
.end method

.method public setDrawable(I)V
    .locals 0

    .line 140
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    const/4 p1, 0x0

    .line 141
    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawable:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x0

    .line 146
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->drawableRes:I

    return-void
.end method

.method public setTitle(I)V
    .locals 0

    .line 107
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    .line 108
    const-string p1, ""

    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->title:Ljava/lang/String;

    const/4 p1, 0x0

    .line 103
    iput p1, p0, Lcom/aurelhubert/ahbottomnavigation/AHBottomNavigationItem;->titleRes:I

    return-void
.end method
