.class Lcom/app/orsozoxi/SplashScreen$2;
.super Ljava/lang/Thread;
.source "SplashScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SplashScreen;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SplashScreen;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SplashScreen;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 142
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$100(Lcom/app/orsozoxi/SplashScreen;)I

    move-result v0

    iget-object v1, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    iget v1, v1, Lcom/app/orsozoxi/SplashScreen;->splashTime:I

    if-gt v0, v1, :cond_1

    .line 143
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    new-instance v1, Lcom/app/orsozoxi/SplashScreen$2$1;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/SplashScreen$2$1;-><init>(Lcom/app/orsozoxi/SplashScreen$2;)V

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/SplashScreen;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 173
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$200(Lcom/app/orsozoxi/SplashScreen;)I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    const-wide/16 v0, 0x2bc

    .line 174
    invoke-static {v0, v1}, Lcom/app/orsozoxi/SplashScreen$2;->sleep(J)V

    .line 175
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    const/16 v1, 0x258

    invoke-static {v0, v1}, Lcom/app/orsozoxi/SplashScreen;->access$112(Lcom/app/orsozoxi/SplashScreen;I)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 180
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$000(Lcom/app/orsozoxi/SplashScreen;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 181
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-virtual {v0}, Lcom/app/orsozoxi/SplashScreen;->jump()V

    return-void

    :catchall_0
    move-exception v0

    .line 180
    iget-object v1, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v1}, Lcom/app/orsozoxi/SplashScreen;->access$000(Lcom/app/orsozoxi/SplashScreen;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 181
    iget-object v1, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-virtual {v1}, Lcom/app/orsozoxi/SplashScreen;->jump()V

    .line 183
    :cond_2
    throw v0

    .line 180
    :catch_0
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$000(Lcom/app/orsozoxi/SplashScreen;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 181
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-virtual {v0}, Lcom/app/orsozoxi/SplashScreen;->jump()V

    :cond_3
    return-void
.end method
