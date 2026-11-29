.class public Lcom/app/orsozoxi/Youtube/Beans/Resource;
.super Ljava/lang/Object;
.source "Resource.java"


# instance fields
.field private kind:Ljava/lang/String;

.field private videoId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getKind()Ljava/lang/String;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/Resource;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoId()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/Beans/Resource;->videoId:Ljava/lang/String;

    return-object v0
.end method

.method public setKind(Ljava/lang/String;)V
    .locals 0

    .line 11
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/Resource;->kind:Ljava/lang/String;

    return-void
.end method

.method public setVideoId(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/Beans/Resource;->videoId:Ljava/lang/String;

    return-void
.end method
