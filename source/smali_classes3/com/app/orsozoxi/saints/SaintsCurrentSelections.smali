.class public Lcom/app/orsozoxi/saints/SaintsCurrentSelections;
.super Ljava/lang/Object;
.source "SaintsCurrentSelections.java"


# instance fields
.field private isArbaNaqosAdded:Z

.field private isArbaNaqosAvailable:Z

.field private isDefaultArbaNaqos:Z

.field private isDefaultZoxology:Z

.field private isZoxologyAdded:Z

.field private isZoxologyAvailable:Z

.field private saintId:Ljava/lang/String;

.field private saintName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSaintId()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->saintId:Ljava/lang/String;

    return-object v0
.end method

.method public getSaintName()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->saintName:Ljava/lang/String;

    return-object v0
.end method

.method public isArbaNaqosAdded()Z
    .locals 1

    .line 48
    iget-boolean v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAdded:Z

    return v0
.end method

.method public isArbaNaqosAvailable()Z
    .locals 1

    .line 64
    iget-boolean v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAvailable:Z

    return v0
.end method

.method public isDefaultArbaNaqos()Z
    .locals 1

    .line 80
    iget-boolean v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isDefaultArbaNaqos:Z

    return v0
.end method

.method public isDefaultZoxology()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isDefaultZoxology:Z

    return v0
.end method

.method public isZoxologyAdded()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAdded:Z

    return v0
.end method

.method public isZoxologyAvailable()Z
    .locals 1

    .line 56
    iget-boolean v0, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAvailable:Z

    return v0
.end method

.method public setArbaNaqosAdded(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAdded:Z

    return-void
.end method

.method public setArbaNaqosAvailable(Z)V
    .locals 0

    .line 68
    iput-boolean p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isArbaNaqosAvailable:Z

    return-void
.end method

.method public setDefaultArbaNaqos(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isDefaultArbaNaqos:Z

    return-void
.end method

.method public setDefaultZoxology(Z)V
    .locals 0

    .line 76
    iput-boolean p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isDefaultZoxology:Z

    return-void
.end method

.method public setSaintId(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->saintId:Ljava/lang/String;

    return-void
.end method

.method public setSaintName(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->saintName:Ljava/lang/String;

    return-void
.end method

.method public setZoxologyAdded(Z)V
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAdded:Z

    return-void
.end method

.method public setZoxologyAvailable(Z)V
    .locals 0

    .line 60
    iput-boolean p1, p0, Lcom/app/orsozoxi/saints/SaintsCurrentSelections;->isZoxologyAvailable:Z

    return-void
.end method
