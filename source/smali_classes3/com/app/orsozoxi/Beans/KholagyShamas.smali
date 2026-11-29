.class public Lcom/app/orsozoxi/Beans/KholagyShamas;
.super Ljava/lang/Object;
.source "KholagyShamas.java"


# instance fields
.field private displayName:Ljava/lang/String;

.field private fileName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDisplayName()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/KholagyShamas;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public getFileName()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/KholagyShamas;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public setDisplayName(Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/KholagyShamas;->displayName:Ljava/lang/String;

    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/KholagyShamas;->fileName:Ljava/lang/String;

    return-void
.end method
