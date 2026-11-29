.class public final synthetic Lcom/app/orsozoxi/MainActivity_kholagy_menu$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;


# direct methods
.method public synthetic constructor <init>(Lcom/app/orsozoxi/MainActivity_kholagy_menu;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/app/orsozoxi/MainActivity_kholagy_menu$$ExternalSyntheticLambda0;->f$0:Lcom/app/orsozoxi/MainActivity_kholagy_menu;

    invoke-virtual {v0}, Lcom/app/orsozoxi/MainActivity_kholagy_menu;->lambda$downloadHTMLFileAsync$0$com-app-orsozoxi-MainActivity_kholagy_menu()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
