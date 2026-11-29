.class public Lcom/app/orsozoxi/KholgayBeans/Bible;
.super Ljava/lang/Object;
.source "Bible.java"


# instance fields
.field private born:Ljava/lang/String;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/Bible;->name:Ljava/lang/String;

    .line 6
    iput-object p2, p0, Lcom/app/orsozoxi/KholgayBeans/Bible;->born:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/Bible;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNick()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/Bible;->born:Ljava/lang/String;

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/Bible;->name:Ljava/lang/String;

    return-void
.end method

.method public setNick(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/Bible;->born:Ljava/lang/String;

    return-void
.end method
