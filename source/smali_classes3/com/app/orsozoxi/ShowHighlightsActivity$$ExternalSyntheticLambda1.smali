.class public final synthetic Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

.field public final synthetic f$1:Landroid/widget/ProgressBar;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/ShowHighlightsActivity;Landroid/widget/ProgressBar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ProgressBar;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/ShowHighlightsActivity;

    iget-object v1, p0, Lcom/app/orsozoxi/ShowHighlightsActivity$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ProgressBar;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/app/orsozoxi/ShowHighlightsActivity;->lambda$getData$1$com-app-orsozoxi-ShowHighlightsActivity(Landroid/widget/ProgressBar;Ljava/lang/String;)V

    return-void
.end method
