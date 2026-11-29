.class public final synthetic Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/MainActivity;

.field public final synthetic f$1:Landroid/app/ProgressDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/MainActivity;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/app/orsozoxi/MainActivity;

    iput-object p2, p0, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda2;->f$1:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/app/orsozoxi/MainActivity;

    iget-object v1, p0, Lcom/app/orsozoxi/MainActivity$$ExternalSyntheticLambda2;->f$1:Landroid/app/ProgressDialog;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, v1, p1}, Lcom/app/orsozoxi/MainActivity;->lambda$copyDatabasesTask$2$com-app-orsozoxi-MainActivity(Landroid/app/ProgressDialog;Ljava/lang/Boolean;)V

    return-void
.end method
