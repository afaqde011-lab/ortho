.class public Lcom/app/orsozoxi/Views/CircleImageView;
.super Landroid/widget/ImageView;
.source "CircleImageView.java"


# instance fields
.field private angle:F

.field private name:Ljava/lang/String;

.field private position:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 93
    invoke-direct {p0, p1, v0}, Lcom/app/orsozoxi/Views/CircleImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 101
    invoke-direct {p0, p1, p2, v0}, Lcom/app/orsozoxi/Views/CircleImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 110
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 35
    iput p1, p0, Lcom/app/orsozoxi/Views/CircleImageView;->angle:F

    const/4 p1, 0x0

    .line 37
    iput p1, p0, Lcom/app/orsozoxi/Views/CircleImageView;->position:I

    if-eqz p2, :cond_0

    .line 112
    invoke-virtual {p0}, Lcom/app/orsozoxi/Views/CircleImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object p3, Lcom/app/orsozoxi/R$styleable;->CircleImageView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x5

    .line 115
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleImageView;->name:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method public getAngle()F
    .locals 1

    .line 46
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleImageView;->angle:F

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/app/orsozoxi/Views/CircleImageView;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/app/orsozoxi/Views/CircleImageView;->position:I

    return v0
.end method

.method public setAngle(F)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/app/orsozoxi/Views/CircleImageView;->angle:F

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/app/orsozoxi/Views/CircleImageView;->name:Ljava/lang/String;

    return-void
.end method

.method public setPosition(I)V
    .locals 0

    .line 70
    iput p1, p0, Lcom/app/orsozoxi/Views/CircleImageView;->position:I

    return-void
.end method
