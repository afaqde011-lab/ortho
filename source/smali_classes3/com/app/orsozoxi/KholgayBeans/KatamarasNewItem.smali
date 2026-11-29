.class public Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;
.super Ljava/lang/Object;
.source "KatamarasNewItem.java"


# instance fields
.field private contentParts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private end:Ljava/lang/String;

.field private intro:Ljava/lang/String;

.field private mainTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContentParts()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->contentParts:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getEnd()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->end:Ljava/lang/String;

    return-object v0
.end method

.method public getIntro()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->intro:Ljava/lang/String;

    return-object v0
.end method

.method public getMainTitle()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->mainTitle:Ljava/lang/String;

    return-object v0
.end method

.method public setContentParts(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->contentParts:Ljava/util/ArrayList;

    return-void
.end method

.method public setEnd(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->end:Ljava/lang/String;

    return-void
.end method

.method public setIntro(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->intro:Ljava/lang/String;

    return-void
.end method

.method public setMainTitle(Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;->mainTitle:Ljava/lang/String;

    return-void
.end method
