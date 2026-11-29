.class public final synthetic Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/Daily_bible_twoyears;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/Daily_bible_twoyears;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Daily_bible_twoyears;->lambda$updateData$1$com-app-orsozoxi-Daily_bible_twoyears(Ljava/util/List;)V

    return-void
.end method
