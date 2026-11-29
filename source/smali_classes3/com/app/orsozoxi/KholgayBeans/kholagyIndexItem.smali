.class public Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;
.super Ljava/lang/Object;
.source "kholagyIndexItem.java"


# instance fields
.field private id:Ljava/lang/String;

.field private isReadFromZoksologyOfApsalmodySanawy:Z

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public isReadFromZoksologyOfApsalmodySanawy()Z
    .locals 1

    .line 24
    iget-boolean v0, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->isReadFromZoksologyOfApsalmodySanawy:Z

    return v0
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->id:Ljava/lang/String;

    return-void
.end method

.method public setReadFromZoksologyOfApsalmodySanawy(Z)V
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->isReadFromZoksologyOfApsalmodySanawy:Z

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/kholagyIndexItem;->title:Ljava/lang/String;

    return-void
.end method
