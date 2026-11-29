.class public Lcom/app/orsozoxi/Beans/DailyMsg;
.super Ljava/lang/Object;
.source "DailyMsg.java"


# instance fields
.field private dateStr:Ljava/lang/String;

.field private message:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDateStr()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/DailyMsg;->dateStr:Ljava/lang/String;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/app/orsozoxi/Beans/DailyMsg;->message:Ljava/lang/String;

    return-object v0
.end method

.method public setDateStr(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/DailyMsg;->dateStr:Ljava/lang/String;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/app/orsozoxi/Beans/DailyMsg;->message:Ljava/lang/String;

    return-void
.end method
