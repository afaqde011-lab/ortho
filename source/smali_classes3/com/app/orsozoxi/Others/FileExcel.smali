.class public Lcom/app/orsozoxi/Others/FileExcel;
.super Ljava/lang/Object;
.source "FileExcel.java"


# instance fields
.field private cell:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cellPos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private row:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCell()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lcom/app/orsozoxi/Others/FileExcel;->cell:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getCellPos()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 11
    iget-object v0, p0, Lcom/app/orsozoxi/Others/FileExcel;->cellPos:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getRow()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/app/orsozoxi/Others/FileExcel;->row:I

    return v0
.end method

.method public setCell(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 26
    iput-object p1, p0, Lcom/app/orsozoxi/Others/FileExcel;->cell:Ljava/util/ArrayList;

    return-void
.end method

.method public setCellPos(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/Others/FileExcel;->cellPos:Ljava/util/ArrayList;

    return-void
.end method

.method public setRow(I)V
    .locals 0

    .line 20
    iput p1, p0, Lcom/app/orsozoxi/Others/FileExcel;->row:I

    return-void
.end method
