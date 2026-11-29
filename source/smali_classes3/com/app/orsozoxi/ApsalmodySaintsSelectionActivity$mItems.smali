.class Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;
.super Ljava/lang/Object;
.source "ApsalmodySaintsSelectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "mItems"
.end annotation


# instance fields
.field private checked:Z

.field private id:Ljava/lang/String;

.field private isByDefault:Z

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 261
    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->checked:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 261
    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->checked:Z

    .line 268
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->name:Ljava/lang/String;

    .line 273
    iput-boolean p2, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->checked:Z

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 277
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isByDefault()Z
    .locals 1

    .line 309
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->isByDefault:Z

    return v0
.end method

.method public isChecked()Z
    .locals 1

    .line 285
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->checked:Z

    return v0
.end method

.method public setByDefault(Z)V
    .locals 0

    .line 313
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->isByDefault:Z

    return-void
.end method

.method public setChecked(Z)V
    .locals 0

    .line 289
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->checked:Z

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->id:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->name:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->name:Ljava/lang/String;

    return-object v0
.end method

.method public toggleChecked()V
    .locals 1

    .line 297
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodySaintsSelectionActivity$mItems;->checked:Z

    return-void
.end method
