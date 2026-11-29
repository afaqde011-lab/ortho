.class public final synthetic Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/Radio/SongService;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/Radio/SongService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda2;->f$0:Lcom/app/orsozoxi/Radio/SongService;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/Radio/SongService$$ExternalSyntheticLambda2;->f$0:Lcom/app/orsozoxi/Radio/SongService;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Radio/SongService;->lambda$getRadioDetails$2$com-app-orsozoxi-Radio-SongService(Ljava/lang/Long;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
