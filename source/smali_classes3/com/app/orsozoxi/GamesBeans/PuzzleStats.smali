.class public Lcom/app/orsozoxi/GamesBeans/PuzzleStats;
.super Ljava/lang/Object;
.source "PuzzleStats.java"


# instance fields
.field private avg:F

.field private best:I

.field private newBest:Z

.field private plays:I


# direct methods
.method public constructor <init>(IIFZ)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput p1, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->plays:I

    .line 31
    iput p2, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->best:I

    .line 32
    iput p3, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->avg:F

    .line 33
    iput-boolean p4, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->newBest:Z

    return-void
.end method


# virtual methods
.method public getAvg()F
    .locals 1

    .line 48
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->avg:F

    return v0
.end method

.method public getBest()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->best:I

    return v0
.end method

.method public getPlays()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->plays:I

    return v0
.end method

.method public isNewBest()Z
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->newBest:Z

    return v0
.end method
