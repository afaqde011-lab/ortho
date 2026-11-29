.class public Lcom/app/orsozoxi/Beans/Card;
.super Ljava/lang/Object;
.source "Card.java"


# instance fields
.field public button:Landroid/widget/Button;

.field public x:I

.field public y:I


# direct methods
.method public constructor <init>(Landroid/widget/Button;II)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput p2, p0, Lcom/app/orsozoxi/Beans/Card;->x:I

    .line 14
    iput p3, p0, Lcom/app/orsozoxi/Beans/Card;->y:I

    .line 15
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Card;->button:Landroid/widget/Button;

    return-void
.end method
