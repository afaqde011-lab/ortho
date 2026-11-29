.class public final synthetic Lcom/app/orsozoxi/saints/ScrollSyncManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/saints/ScrollSyncManager;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/saints/ScrollSyncManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/saints/ScrollSyncManager;

    return-void
.end method


# virtual methods
.method public final onScrollChange(Landroid/view/View;IIII)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/saints/ScrollSyncManager$$ExternalSyntheticLambda1;->f$0:Lcom/app/orsozoxi/saints/ScrollSyncManager;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/app/orsozoxi/saints/ScrollSyncManager;->lambda$registerScrollView$1$com-app-orsozoxi-saints-ScrollSyncManager(Landroid/view/View;IIII)V

    return-void
.end method
