.class Lcom/app/orsozoxi/SplashScreen$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "SplashScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SplashScreen;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SplashScreen;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SplashScreen;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/app/orsozoxi/SplashScreen$1;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$1;->this$0:Lcom/app/orsozoxi/SplashScreen;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/app/orsozoxi/SplashScreen;->access$002(Lcom/app/orsozoxi/SplashScreen;Z)Z

    .line 61
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$1;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-virtual {v0}, Lcom/app/orsozoxi/SplashScreen;->finish()V

    return-void
.end method
