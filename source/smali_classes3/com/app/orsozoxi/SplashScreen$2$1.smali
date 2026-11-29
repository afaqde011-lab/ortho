.class Lcom/app/orsozoxi/SplashScreen$2$1;
.super Ljava/lang/Object;
.source "SplashScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SplashScreen$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/app/orsozoxi/SplashScreen$2;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SplashScreen$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 146
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$100(Lcom/app/orsozoxi/SplashScreen;)I

    move-result v0

    if-eqz v0, :cond_5

    .line 147
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$200(Lcom/app/orsozoxi/SplashScreen;)I

    move-result v0

    const v1, 0x7f080295

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$700(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;

    move-result-object v0

    .line 166
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 161
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$600(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;

    move-result-object v0

    .line 162
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 157
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$500(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;

    move-result-object v0

    .line 158
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 153
    :cond_3
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$400(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;

    move-result-object v0

    .line 154
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 149
    :cond_4
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$300(Lcom/app/orsozoxi/SplashScreen;)Landroid/widget/ImageView;

    move-result-object v0

    .line 150
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 169
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/SplashScreen$2$1;->this$1:Lcom/app/orsozoxi/SplashScreen$2;

    iget-object v0, v0, Lcom/app/orsozoxi/SplashScreen$2;->this$0:Lcom/app/orsozoxi/SplashScreen;

    invoke-static {v0}, Lcom/app/orsozoxi/SplashScreen;->access$208(Lcom/app/orsozoxi/SplashScreen;)I

    :cond_5
    return-void
.end method
