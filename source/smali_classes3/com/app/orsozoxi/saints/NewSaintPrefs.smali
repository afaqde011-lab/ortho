.class public Lcom/app/orsozoxi/saints/NewSaintPrefs;
.super Ljava/lang/Object;
.source "NewSaintPrefs.java"


# instance fields
.field private saintsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/saints/NewSaints;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSaintsList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/saints/NewSaints;",
            ">;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/app/orsozoxi/saints/NewSaintPrefs;->saintsList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setSaintsList(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/saints/NewSaints;",
            ">;)V"
        }
    .end annotation

    .line 17
    iput-object p1, p0, Lcom/app/orsozoxi/saints/NewSaintPrefs;->saintsList:Ljava/util/ArrayList;

    return-void
.end method
