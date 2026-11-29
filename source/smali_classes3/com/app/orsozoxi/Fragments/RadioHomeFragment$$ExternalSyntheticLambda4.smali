.class public final synthetic Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/Fragments/RadioHomeFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda4;->f$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/RadioHomeFragment$$ExternalSyntheticLambda4;->f$0:Lcom/app/orsozoxi/Fragments/RadioHomeFragment;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Fragments/RadioHomeFragment;->lambda$parseData$4$com-app-orsozoxi-Fragments-RadioHomeFragment()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method
