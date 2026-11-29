.class public final synthetic Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/TipInWordActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/TipInWordActivity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/TipInWordActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/TipInWordActivity;

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/TipInWordActivity;->lambda$getData$0$com-app-orsozoxi-TipInWordActivity(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
