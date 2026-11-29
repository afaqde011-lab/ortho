.class public Lcom/app/orsozoxi/Beans/SaintPrefs;
.super Ljava/lang/Object;
.source "SaintPrefs.java"


# instance fields
.field private saintsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Saints;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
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
            "Lcom/app/orsozoxi/Beans/Saints;",
            ">;"
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/SaintPrefs;->saintsList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setSaintsList(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/Beans/Saints;",
            ">;)V"
        }
    .end annotation

    .line 18
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/SaintPrefs;->saintsList:Ljava/util/ArrayList;

    return-void
.end method
