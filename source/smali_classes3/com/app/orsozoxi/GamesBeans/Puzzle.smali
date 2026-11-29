.class public Lcom/app/orsozoxi/GamesBeans/Puzzle;
.super Ljava/lang/Object;
.source "Puzzle.java"


# static fields
.field public static final DIRECTION_DOWN:I = 0x3

.field public static final DIRECTION_LEFT:I = 0x0

.field public static final DIRECTION_RIGHT:I = 0x2

.field public static final DIRECTION_UP:I = 0x1

.field public static final DIRECTION_X:[I

.field public static final DIRECTION_Y:[I


# instance fields
.field private handleLocation:I

.field private height:I

.field private moveCount:I

.field private random:Ljava/util/Random;

.field private tiles:[I

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 32
    filled-new-array {v0, v1, v2, v1}, [I

    move-result-object v3

    sput-object v3, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_X:[I

    .line 33
    filled-new-array {v1, v0, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_Y:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->random:Ljava/util/Random;

    return-void
.end method

.method private invertMove(I)I
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    return v1

    :cond_1
    const/16 v3, 0x8

    const/4 v4, 0x2

    if-ne p1, v4, :cond_2

    return v3

    :cond_2
    if-ne p1, v1, :cond_3

    return v2

    :cond_3
    if-ne p1, v3, :cond_4

    return v4

    :cond_4
    return v0
.end method

.method private pickRandomMove(I)I
    .locals 2

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 174
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getPossibleMoves()I

    move-result v1

    not-int p1, p1

    and-int/2addr p1, v1

    and-int/lit8 v1, p1, 0x1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 178
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    and-int/lit8 v1, p1, 0x2

    if-lez v1, :cond_1

    const/4 v1, 0x1

    .line 183
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    and-int/lit8 v1, p1, 0x4

    if-lez v1, :cond_2

    const/4 v1, 0x2

    .line 188
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    and-int/lit8 p1, p1, 0x8

    if-lez p1, :cond_3

    const/4 p1, 0x3

    .line 193
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->random:Ljava/util/Random;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method


# virtual methods
.method public getColumnAt(I)I
    .locals 1

    .line 92
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    rem-int/2addr p1, v0

    return p1
.end method

.method public getDirection(I)I
    .locals 3

    .line 234
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    sub-int/2addr p1, v0

    .line 236
    iget v1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    rem-int v2, p1, v1

    if-nez v2, :cond_1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x3

    return p1

    .line 240
    :cond_1
    div-int v2, v0, v1

    add-int/2addr v0, p1

    div-int/2addr v0, v1

    if-ne v2, v0, :cond_3

    if-gez p1, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    const/4 p1, 0x2

    return p1

    :cond_3
    const/4 p1, -0x1

    return p1
.end method

.method public getHandleLocation()I
    .locals 1

    .line 262
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 107
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->height:I

    return v0
.end method

.method public getMoveCount()I
    .locals 1

    .line 252
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->moveCount:I

    return v0
.end method

.method public getPossibleMoves()I
    .locals 7

    .line 218
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getColumnAt(I)I

    move-result v0

    .line 219
    iget v1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getRowAt(I)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    .line 222
    :goto_0
    iget v5, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    sub-int/2addr v5, v2

    if-ge v0, v5, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    if-lez v1, :cond_2

    move v5, v2

    goto :goto_2

    :cond_2
    move v5, v3

    .line 224
    :goto_2
    iget v6, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->height:I

    sub-int/2addr v6, v2

    if-ge v1, v6, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    if-eqz v0, :cond_4

    const/4 v0, 0x4

    goto :goto_4

    :cond_4
    move v0, v3

    :goto_4
    or-int/2addr v0, v4

    if-eqz v5, :cond_5

    const/4 v1, 0x2

    goto :goto_5

    :cond_5
    move v1, v3

    :goto_5
    or-int/2addr v0, v1

    if-eqz v2, :cond_6

    const/16 v3, 0x8

    :cond_6
    or-int/2addr v0, v3

    return v0
.end method

.method public getRowAt(I)I
    .locals 1

    .line 97
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    div-int/2addr p1, v0

    return p1
.end method

.method public getTiles()[I
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->tiles:[I

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 102
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    return v0
.end method

.method public hammingDistance()I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 114
    :goto_0
    iget-object v2, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->tiles:[I

    array-length v3, v2

    if-ge v0, v3, :cond_0

    .line 116
    aget v2, v2, v0

    sub-int v2, v0, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public init(II)V
    .locals 2

    .line 45
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    .line 46
    iput p2, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->height:I

    mul-int/2addr p1, p2

    .line 47
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->tiles:[I

    const/4 p1, 0x0

    move p2, p1

    .line 49
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->tiles:[I

    array-length v1, v0

    if-ge p2, v1, :cond_0

    .line 51
    aput p2, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 54
    :cond_0
    array-length p2, v0

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    .line 55
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->moveCount:I

    return-void
.end method

.method public isSolved()Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 60
    :goto_0
    iget-object v2, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->tiles:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 62
    aget v2, v2, v1

    if-eq v2, v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public move(II)Z
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v1, p2, :cond_1

    .line 205
    iget v4, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    sget-object v5, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_X:[I

    aget v5, v5, p1

    add-int/2addr v5, v4

    sget-object v6, Lcom/app/orsozoxi/GamesBeans/Puzzle;->DIRECTION_Y:[I

    aget v6, v6, p1

    iget v7, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    mul-int/2addr v6, v7

    add-int/2addr v5, v6

    .line 206
    iget-object v6, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->tiles:[I

    aget v7, v6, v5

    aput v7, v6, v4

    if-ne v7, v4, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    move v4, v0

    :goto_1
    or-int/2addr v2, v4

    .line 208
    array-length v4, v6

    sub-int/2addr v4, v3

    aput v4, v6, v5

    .line 209
    iput v5, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 212
    :cond_1
    iget p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->moveCount:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->moveCount:I

    return v2
.end method

.method public scramble()V
    .locals 4

    .line 124
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->width:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2

    iget v2, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->height:I

    if-ge v2, v1, :cond_0

    goto :goto_1

    :cond_0
    mul-int v1, v0, v2

    .line 129
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/2addr v1, v0

    const/4 v0, 0x0

    move v2, v0

    .line 132
    :goto_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->hammingDistance()I

    move-result v3

    if-ge v3, v1, :cond_1

    .line 134
    invoke-direct {p0, v2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->invertMove(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->pickRandomMove(I)I

    move-result v2

    const/4 v3, 0x1

    .line 135
    invoke-virtual {p0, v2, v3}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->move(II)Z

    goto :goto_0

    .line 138
    :cond_1
    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->moveCount:I

    :cond_2
    :goto_1
    return-void
.end method

.method public setMoveCount(I)V
    .locals 0

    .line 257
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->moveCount:I

    return-void
.end method

.method public setTiles([I)V
    .locals 3

    .line 73
    iput-object p1, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->tiles:[I

    const/4 v0, 0x0

    .line 75
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 77
    aget v1, p1, v0

    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_0

    .line 79
    iput v0, p0, Lcom/app/orsozoxi/GamesBeans/Puzzle;->handleLocation:I

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
