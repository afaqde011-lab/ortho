.class public Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;
.super Ljava/lang/Object;
.source "PsalmodyEntity.java"


# instance fields
.field private arabicTitle:Ljava/lang/String;

.field private content:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;",
            ">;"
        }
    .end annotation
.end field

.field private copticTitle:Ljava/lang/String;

.field private isArabic:Z

.field private isArabicCoptic:Z

.field private isCoptic:Z

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getArabicTitle()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->arabicTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getContent()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;",
            ">;"
        }
    .end annotation

    .line 10
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->content:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getCopticTitle()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->copticTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isArabic()Z
    .locals 1

    .line 26
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isArabic:Z

    return v0
.end method

.method public isArabicCoptic()Z
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isArabicCoptic:Z

    return v0
.end method

.method public isCoptic()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isCoptic:Z

    return v0
.end method

.method public setArabic(Z)V
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isArabic:Z

    return-void
.end method

.method public setArabicCoptic(Z)V
    .locals 0

    .line 62
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isArabicCoptic:Z

    return-void
.end method

.method public setArabicTitle(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->arabicTitle:Ljava/lang/String;

    return-void
.end method

.method public setContent(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;",
            ">;)V"
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->content:Ljava/util/ArrayList;

    return-void
.end method

.method public setCoptic(Z)V
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->isCoptic:Z

    return-void
.end method

.method public setCopticTitle(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->copticTitle:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/PsalmodyEntity;->title:Ljava/lang/String;

    return-void
.end method
