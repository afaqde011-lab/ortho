.class public Lcom/app/orsozoxi/Beans/FontPrefs;
.super Ljava/lang/Object;
.source "FontPrefs.java"


# instance fields
.field private fontSize:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFontSize()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/app/orsozoxi/Beans/FontPrefs;->fontSize:I

    return v0
.end method

.method public setFontSize(I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/app/orsozoxi/Beans/FontPrefs;->fontSize:I

    return-void
.end method
