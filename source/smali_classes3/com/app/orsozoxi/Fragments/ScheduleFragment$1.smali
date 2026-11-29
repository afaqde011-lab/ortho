.class Lcom/app/orsozoxi/Fragments/ScheduleFragment$1;
.super Landroid/webkit/WebViewClient;
.source "ScheduleFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Fragments/ScheduleFragment;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Fragments/ScheduleFragment;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Fragments/ScheduleFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lcom/app/orsozoxi/Fragments/ScheduleFragment$1;->this$0:Lcom/app/orsozoxi/Fragments/ScheduleFragment;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/ScheduleFragment$1;->this$0:Lcom/app/orsozoxi/Fragments/ScheduleFragment;

    invoke-static {v0}, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->access$000(Lcom/app/orsozoxi/Fragments/ScheduleFragment;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 89
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/app/orsozoxi/Fragments/ScheduleFragment$1;->this$0:Lcom/app/orsozoxi/Fragments/ScheduleFragment;

    invoke-static {v0}, Lcom/app/orsozoxi/Fragments/ScheduleFragment;->access$000(Lcom/app/orsozoxi/Fragments/ScheduleFragment;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 81
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method
