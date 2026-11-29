.class Lcom/app/orsozoxi/Views/UrlImageView$1;
.super Ljava/lang/Thread;
.source "UrlImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Views/UrlImageView;->setImageDrawable(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Views/UrlImageView;

.field final synthetic val$imageUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Views/UrlImageView;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView$1;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    iput-object p2, p0, Lcom/app/orsozoxi/Views/UrlImageView$1;->val$imageUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 71
    :try_start_0
    iget-object v1, p0, Lcom/app/orsozoxi/Views/UrlImageView$1;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    iget-object v2, p0, Lcom/app/orsozoxi/Views/UrlImageView$1;->val$imageUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/app/orsozoxi/Views/UrlImageView;->access$100(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/app/orsozoxi/Views/UrlImageView;->access$002(Lcom/app/orsozoxi/Views/UrlImageView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    .line 72
    iget-object v1, p0, Lcom/app/orsozoxi/Views/UrlImageView$1;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/UrlImageView;->access$200(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 76
    :catch_0
    iget-object v1, p0, Lcom/app/orsozoxi/Views/UrlImageView$1;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/UrlImageView;->access$200(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 74
    :catch_1
    iget-object v1, p0, Lcom/app/orsozoxi/Views/UrlImageView$1;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-static {v1}, Lcom/app/orsozoxi/Views/UrlImageView;->access$200(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_0
    return-void
.end method
