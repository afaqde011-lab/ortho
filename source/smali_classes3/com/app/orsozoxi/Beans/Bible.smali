.class public Lcom/app/orsozoxi/Beans/Bible;
.super Ljava/lang/Object;
.source "Bible.java"


# instance fields
.field private born:Ljava/lang/String;

.field private isFirstNbwah:Z

.field private isNbwat:Z

.field private katamarasNewItem:Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Bible;->name:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lcom/app/orsozoxi/Beans/Bible;->born:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getKatamarasNewItem()Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Bible;->katamarasNewItem:Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Bible;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNick()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Bible;->born:Ljava/lang/String;

    return-object v0
.end method

.method public isFirstNbwah()Z
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/app/orsozoxi/Beans/Bible;->isFirstNbwah:Z

    return v0
.end method

.method public isNbwat()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/app/orsozoxi/Beans/Bible;->isNbwat:Z

    return v0
.end method

.method public setFirstNbwah(Z)V
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/app/orsozoxi/Beans/Bible;->isFirstNbwah:Z

    return-void
.end method

.method public setKatamarasNewItem(Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Bible;->katamarasNewItem:Lcom/app/orsozoxi/KholgayBeans/KatamarasNewItem;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Bible;->name:Ljava/lang/String;

    return-void
.end method

.method public setNbwat(Z)V
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/app/orsozoxi/Beans/Bible;->isNbwat:Z

    return-void
.end method

.method public setNick(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Bible;->born:Ljava/lang/String;

    return-void
.end method
