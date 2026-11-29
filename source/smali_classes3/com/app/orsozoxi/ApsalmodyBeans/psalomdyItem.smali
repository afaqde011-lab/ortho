.class public Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;
.super Ljava/lang/Object;
.source "psalomdyItem.java"


# instance fields
.field private arabicCopticText:Ljava/lang/String;

.field private arabicText:Ljava/lang/String;

.field private copticText:Ljava/lang/String;

.field private isColored:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getArabicCopticText()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->arabicCopticText:Ljava/lang/String;

    return-object v0
.end method

.method public getArabicText()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->arabicText:Ljava/lang/String;

    return-object v0
.end method

.method public getCopticText()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->copticText:Ljava/lang/String;

    return-object v0
.end method

.method public isColored()Z
    .locals 1

    .line 29
    iget-boolean v0, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->isColored:Z

    return v0
.end method

.method public setArabicCopticText(Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->arabicCopticText:Ljava/lang/String;

    return-void
.end method

.method public setArabicText(Ljava/lang/String;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->arabicText:Ljava/lang/String;

    return-void
.end method

.method public setColored(Z)V
    .locals 0

    .line 32
    iput-boolean p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->isColored:Z

    return-void
.end method

.method public setCopticText(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/app/orsozoxi/ApsalmodyBeans/psalomdyItem;->copticText:Ljava/lang/String;

    return-void
.end method
