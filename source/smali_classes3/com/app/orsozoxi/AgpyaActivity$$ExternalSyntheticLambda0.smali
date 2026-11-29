.class public final synthetic Lcom/app/orsozoxi/AgpyaActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/AgpyaActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/AgpyaActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/AgpyaActivity$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/AgpyaActivity;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/AgpyaActivity$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/AgpyaActivity;

    invoke-virtual {v0}, Lcom/app/orsozoxi/AgpyaActivity;->lambda$downloadHTMLFileAsync$0$com-app-orsozoxi-AgpyaActivity()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
