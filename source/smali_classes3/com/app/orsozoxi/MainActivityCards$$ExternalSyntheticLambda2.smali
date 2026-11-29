.class public final synthetic Lcom/app/orsozoxi/MainActivityCards$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/MainActivityCards;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/MainActivityCards;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivityCards$$ExternalSyntheticLambda2;->f$0:Lcom/app/orsozoxi/MainActivityCards;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivityCards$$ExternalSyntheticLambda2;->f$0:Lcom/app/orsozoxi/MainActivityCards;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/MainActivityCards;->lambda$doRssFeedTask$2$com-app-orsozoxi-MainActivityCards(Ljava/util/List;)V

    return-void
.end method
