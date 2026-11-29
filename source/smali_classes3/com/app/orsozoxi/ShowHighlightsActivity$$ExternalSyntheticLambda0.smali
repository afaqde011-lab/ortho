.class public final synthetic Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/ShowHighlightsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/ShowHighlightsActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/ShowHighlightsActivity;->lambda$getData$0$com-app-orsozoxi-ShowHighlightsActivity()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
