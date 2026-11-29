.class public Lcom/app/orsozoxi/Beans/kolagy_item_details;
.super Ljava/lang/Object;
.source "kolagy_item_details.java"


# instance fields
.field private arabicContent:Ljava/lang/String;

.field private copticContent:Ljava/lang/String;

.field private isboth:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getArabicContent()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/kolagy_item_details;->arabicContent:Ljava/lang/String;

    return-object v0
.end method

.method public getCopticContent()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/kolagy_item_details;->copticContent:Ljava/lang/String;

    return-object v0
.end method

.method public isIsboth()Z
    .locals 1

    .line 9
    iget-boolean v0, p0, Lcom/app/orsozoxi/Beans/kolagy_item_details;->isboth:Z

    return v0
.end method

.method public setArabicContent(Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/kolagy_item_details;->arabicContent:Ljava/lang/String;

    return-void
.end method

.method public setCopticContent(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/kolagy_item_details;->copticContent:Ljava/lang/String;

    return-void
.end method

.method public setIsboth(Z)V
    .locals 0

    .line 12
    iput-boolean p1, p0, Lcom/app/orsozoxi/Beans/kolagy_item_details;->isboth:Z

    return-void
.end method
