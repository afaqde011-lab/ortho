.class Lcom/app/orsozoxi/Views/UrlImageView$2;
.super Ljava/lang/Object;
.source "UrlImageView.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Views/UrlImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Views/UrlImageView;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Views/UrlImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView$2;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 88
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView$2;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-static {p1}, Lcom/app/orsozoxi/Views/UrlImageView;->access$300(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/app/orsozoxi/Views/UrlImageView$2;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-static {v0}, Lcom/app/orsozoxi/Views/UrlImageView;->access$000(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 91
    iget-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView$2;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-static {p1}, Lcom/app/orsozoxi/Views/UrlImageView;->access$300(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 92
    iget-object p1, p0, Lcom/app/orsozoxi/Views/UrlImageView$2;->this$0:Lcom/app/orsozoxi/Views/UrlImageView;

    invoke-static {p1}, Lcom/app/orsozoxi/Views/UrlImageView;->access$400(Lcom/app/orsozoxi/Views/UrlImageView;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
