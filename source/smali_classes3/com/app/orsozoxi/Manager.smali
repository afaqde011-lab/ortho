.class public Lcom/app/orsozoxi/Manager;
.super Lcom/app/orsozoxi/BaseActivity;
.source "Manager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/app/orsozoxi/Manager$UpdateCardsHandler;,
        Lcom/app/orsozoxi/Manager$ButtonListener;
    }
.end annotation


# static fields
.field private static COL_COUNT:I = -0x1

.field private static ROW_COUNT:I = -0x1

.field private static lock:Ljava/lang/Object;


# instance fields
.field private backImage:Landroid/graphics/drawable/Drawable;

.field private buttonListener:Lcom/app/orsozoxi/Manager$ButtonListener;

.field private cards:[[I

.field private context:Landroid/content/Context;

.field private firstCard:Lcom/app/orsozoxi/Beans/Card;

.field private handler:Lcom/app/orsozoxi/Manager$UpdateCardsHandler;

.field private images:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private mainTable:Landroid/widget/TableLayout;

.field private seconedCard:Lcom/app/orsozoxi/Beans/Card;

.field turns:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/Manager;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/Manager;II)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/app/orsozoxi/Manager;->newGame(II)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .locals 1

    .line 29
    sget-object v0, Lcom/app/orsozoxi/Manager;->lock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$200(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/app/orsozoxi/Manager;->firstCard:Lcom/app/orsozoxi/Beans/Card;

    return-object p0
.end method

.method static synthetic access$202(Lcom/app/orsozoxi/Manager;Lcom/app/orsozoxi/Beans/Card;)Lcom/app/orsozoxi/Beans/Card;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->firstCard:Lcom/app/orsozoxi/Beans/Card;

    return-object p1
.end method

.method static synthetic access$300(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Beans/Card;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/app/orsozoxi/Manager;->seconedCard:Lcom/app/orsozoxi/Beans/Card;

    return-object p0
.end method

.method static synthetic access$302(Lcom/app/orsozoxi/Manager;Lcom/app/orsozoxi/Beans/Card;)Lcom/app/orsozoxi/Beans/Card;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->seconedCard:Lcom/app/orsozoxi/Beans/Card;

    return-object p1
.end method

.method static synthetic access$400(Lcom/app/orsozoxi/Manager;)[[I
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/app/orsozoxi/Manager;->cards:[[I

    return-object p0
.end method

.method static synthetic access$500(Lcom/app/orsozoxi/Manager;)Ljava/util/List;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/app/orsozoxi/Manager;)Lcom/app/orsozoxi/Manager$UpdateCardsHandler;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/app/orsozoxi/Manager;->handler:Lcom/app/orsozoxi/Manager$UpdateCardsHandler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/app/orsozoxi/Manager;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/app/orsozoxi/Manager;->backImage:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method private createImageButton(II)Landroid/view/View;
    .locals 2

    .line 229
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/app/orsozoxi/Manager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 230
    iget-object v1, p0, Lcom/app/orsozoxi/Manager;->backImage:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x3c

    .line 231
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setHeight(I)V

    const/16 v1, 0x32

    .line 232
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setWidth(I)V

    mul-int/lit8 p1, p1, 0x64

    add-int/2addr p1, p2

    .line 233
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setId(I)V

    .line 234
    iget-object p1, p0, Lcom/app/orsozoxi/Manager;->buttonListener:Lcom/app/orsozoxi/Manager$ButtonListener;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private createRow(I)Landroid/widget/TableRow;
    .locals 3

    .line 218
    new-instance v0, Landroid/widget/TableRow;

    iget-object v1, p0, Lcom/app/orsozoxi/Manager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    .line 219
    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setHorizontalGravity(I)V

    const/4 v1, 0x0

    .line 221
    :goto_0
    sget v2, Lcom/app/orsozoxi/Manager;->COL_COUNT:I

    if-ge v1, v2, :cond_0

    .line 222
    invoke-direct {p0, v1, p1}, Lcom/app/orsozoxi/Manager;->createImageButton(II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private loadCards()V
    .locals 10

    .line 184
    const-string v0, "loadCards()"

    .line 0
    const-string/jumbo v1, "size="

    .line 184
    :try_start_0
    sget v2, Lcom/app/orsozoxi/Manager;->ROW_COUNT:I

    sget v3, Lcom/app/orsozoxi/Manager;->COL_COUNT:I

    mul-int/2addr v2, v3

    .line 186
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    .line 191
    new-instance v5, Ljava/lang/Integer;

    invoke-direct {v5, v4}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 195
    :cond_0
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    add-int/lit8 v5, v2, -0x1

    :goto_1
    if-ltz v5, :cond_2

    if-lez v5, :cond_1

    .line 201
    invoke-virtual {v4, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    goto :goto_2

    :cond_1
    move v6, v3

    .line 204
    :goto_2
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 205
    iget-object v7, p0, Lcom/app/orsozoxi/Manager;->cards:[[I

    sget v8, Lcom/app/orsozoxi/Manager;->COL_COUNT:I

    rem-int v9, v5, v8

    aget-object v7, v7, v9

    div-int v8, v5, v8

    div-int/lit8 v9, v2, 0x2

    rem-int/2addr v6, v9

    aput v6, v7, v8

    .line 207
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "card["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v7, Lcom/app/orsozoxi/Manager;->COL_COUNT:I

    rem-int v7, v5, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v7, Lcom/app/orsozoxi/Manager;->COL_COUNT:I

    div-int v7, v5, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/app/orsozoxi/Manager;->cards:[[I

    sget v8, Lcom/app/orsozoxi/Manager;->COL_COUNT:I

    rem-int v9, v5, v8

    aget-object v7, v7, v9

    div-int v8, v5, v8

    aget v7, v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    :cond_2
    return-void

    :catch_0
    move-exception v1

    .line 212
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private loadImages()V
    .locals 3

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    .line 160
    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800cc

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800ce

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800cf

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800d0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800d1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800d2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800d3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800d4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800c9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800ca

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800cb

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->images:Ljava/util/List;

    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800cd

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private newGame(II)V
    .locals 2

    .line 129
    sput p2, Lcom/app/orsozoxi/Manager;->ROW_COUNT:I

    .line 130
    sput p1, Lcom/app/orsozoxi/Manager;->COL_COUNT:I

    const/4 v0, 0x2

    .line 132
    new-array v0, v0, [I

    const/4 v1, 0x1

    aput p2, v0, v1

    const/4 p2, 0x0

    aput p1, v0, p2

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->cards:[[I

    .line 135
    iget-object p1, p0, Lcom/app/orsozoxi/Manager;->mainTable:Landroid/widget/TableLayout;

    const v0, 0x7f090018

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TableLayout;->removeView(Landroid/view/View;)V

    .line 136
    iget-object p1, p0, Lcom/app/orsozoxi/Manager;->mainTable:Landroid/widget/TableLayout;

    const v0, 0x7f090019

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TableLayout;->removeView(Landroid/view/View;)V

    const p1, 0x7f09001a

    .line 138
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TableRow;

    .line 139
    invoke-virtual {p1}, Landroid/widget/TableRow;->removeAllViews()V

    .line 141
    new-instance v0, Landroid/widget/TableLayout;

    iget-object v1, p0, Lcom/app/orsozoxi/Manager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/app/orsozoxi/Manager;->mainTable:Landroid/widget/TableLayout;

    .line 142
    invoke-virtual {p1, v0}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    move p1, p2

    .line 144
    :goto_0
    sget v0, Lcom/app/orsozoxi/Manager;->ROW_COUNT:I

    if-ge p1, v0, :cond_0

    .line 145
    iget-object v0, p0, Lcom/app/orsozoxi/Manager;->mainTable:Landroid/widget/TableLayout;

    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Manager;->createRow(I)Landroid/widget/TableRow;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 148
    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->firstCard:Lcom/app/orsozoxi/Beans/Card;

    .line 149
    invoke-direct {p0}, Lcom/app/orsozoxi/Manager;->loadCards()V

    .line 151
    iput p2, p0, Lcom/app/orsozoxi/Manager;->turns:I

    const p1, 0x7f0904af

    .line 152
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Tries: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/app/orsozoxi/Manager;->turns:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 48
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    new-instance p1, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;

    invoke-direct {p1, p0}, Lcom/app/orsozoxi/Manager$UpdateCardsHandler;-><init>(Lcom/app/orsozoxi/Manager;)V

    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->handler:Lcom/app/orsozoxi/Manager$UpdateCardsHandler;

    .line 53
    invoke-direct {p0}, Lcom/app/orsozoxi/Manager;->loadImages()V

    const p1, 0x7f0c00c8

    .line 54
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Manager;->setContentView(I)V

    .line 56
    invoke-virtual {p0}, Lcom/app/orsozoxi/Manager;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f080287

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->backImage:Landroid/graphics/drawable/Drawable;

    .line 70
    new-instance p1, Lcom/app/orsozoxi/Manager$ButtonListener;

    invoke-direct {p1, p0}, Lcom/app/orsozoxi/Manager$ButtonListener;-><init>(Lcom/app/orsozoxi/Manager;)V

    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->buttonListener:Lcom/app/orsozoxi/Manager$ButtonListener;

    const p1, 0x7f090017

    .line 72
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TableLayout;

    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->mainTable:Landroid/widget/TableLayout;

    .line 75
    invoke-virtual {p1}, Landroid/widget/TableLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/Manager;->context:Landroid/content/Context;

    const p1, 0x7f090014

    .line 77
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Manager;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    const v0, 0x7f03002c

    const v1, 0x1090008

    .line 78
    invoke-static {p0, v0, v1}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v0

    const v1, 0x1090009

    .line 80
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 81
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 84
    new-instance v0, Lcom/app/orsozoxi/Manager$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/Manager$1;-><init>(Lcom/app/orsozoxi/Manager;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method
