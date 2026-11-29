.class public Lcom/app/orsozoxi/Beans/Itemsforagb;
.super Ljava/lang/Object;
.source "Itemsforagb.java"


# instance fields
.field private description:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Itemsforagb;->title:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/Itemsforagb;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/Itemsforagb;->title:Ljava/lang/String;

    return-void
.end method
