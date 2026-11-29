.class public final synthetic Lcom/app/orsozoxi/CardsDetailsActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/CardsDetailsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/CardsDetailsActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/CardsDetailsActivity$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/CardsDetailsActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/CardsDetailsActivity$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/CardsDetailsActivity;

    check-cast p1, Ljava/io/File;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/CardsDetailsActivity;->lambda$share$1$com-app-orsozoxi-CardsDetailsActivity(Ljava/io/File;)V

    return-void
.end method
