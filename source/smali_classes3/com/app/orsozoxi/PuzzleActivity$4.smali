.class synthetic Lcom/app/orsozoxi/PuzzleActivity$4;
.super Ljava/lang/Object;
.source "PuzzleActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/PuzzleActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$app$orsozoxi$GamesBeans$PuzzleView$ShowNumbers:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 681
    invoke-static {}, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->values()[Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/app/orsozoxi/PuzzleActivity$4;->$SwitchMap$com$app$orsozoxi$GamesBeans$PuzzleView$ShowNumbers:[I

    :try_start_0
    sget-object v1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->ALL:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/app/orsozoxi/PuzzleActivity$4;->$SwitchMap$com$app$orsozoxi$GamesBeans$PuzzleView$ShowNumbers:[I

    sget-object v1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->SOME:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
