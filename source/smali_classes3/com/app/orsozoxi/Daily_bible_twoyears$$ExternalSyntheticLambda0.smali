.class public final synthetic Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/Daily_bible_twoyears;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    iput-object p2, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/Daily_bible_twoyears;

    iget-object v1, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/app/orsozoxi/Daily_bible_twoyears$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/app/orsozoxi/Daily_bible_twoyears;->lambda$updateData$0$com-app-orsozoxi-Daily_bible_twoyears(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
