.class public Lcom/app/orsozoxi/Beans/LeftSliderMenu;
.super Ljava/lang/Object;
.source "LeftSliderMenu.java"


# instance fields
.field private defaultImageId:I

.field private itemImageView:Landroid/widget/ImageView;

.field private itemLayout:Landroid/widget/RelativeLayout;

.field private selectedImageId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getImageId()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->defaultImageId:I

    return v0
.end method

.method public getItemImageView()Landroid/widget/ImageView;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->itemImageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getItemLayout()Landroid/widget/RelativeLayout;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->itemLayout:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method public getSelectedImageId()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->selectedImageId:I

    return v0
.end method

.method public setImageId(I)V
    .locals 0

    .line 22
    iput p1, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->defaultImageId:I

    return-void
.end method

.method public setItemImageView(Landroid/widget/ImageView;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->itemImageView:Landroid/widget/ImageView;

    return-void
.end method

.method public setItemLayout(Landroid/widget/RelativeLayout;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->itemLayout:Landroid/widget/RelativeLayout;

    return-void
.end method

.method public setSelectedImageId(I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/app/orsozoxi/Beans/LeftSliderMenu;->selectedImageId:I

    return-void
.end method
