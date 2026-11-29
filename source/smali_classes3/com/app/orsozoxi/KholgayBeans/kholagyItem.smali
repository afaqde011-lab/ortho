.class public Lcom/app/orsozoxi/KholgayBeans/kholagyItem;
.super Ljava/lang/Object;
.source "kholagyItem.java"


# instance fields
.field private kholagyIndexs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getKholagyIndexs()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;"
        }
    .end annotation

    .line 10
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->kholagyIndexs:Ljava/util/ArrayList;

    return-object v0
.end method

.method public setKholagyIndexs(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;",
            ">;)V"
        }
    .end annotation

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyItem;->kholagyIndexs:Ljava/util/ArrayList;

    return-void
.end method
