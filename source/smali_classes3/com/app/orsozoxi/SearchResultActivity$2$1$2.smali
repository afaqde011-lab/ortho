.class Lcom/app/orsozoxi/SearchResultActivity$2$1$2;
.super Ljava/lang/Object;
.source "SearchResultActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SearchResultActivity$2$1;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SearchResultActivity$2$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$2;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 181
    iget-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$2;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p1, p1, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p1, p1, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    iget-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$2$1$2;->this$2:Lcom/app/orsozoxi/SearchResultActivity$2$1;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2$1;->this$1:Lcom/app/orsozoxi/SearchResultActivity$2;

    iget-object p2, p2, Lcom/app/orsozoxi/SearchResultActivity$2;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-static {p2}, Lcom/app/orsozoxi/SearchResultActivity;->access$200(Lcom/app/orsozoxi/SearchResultActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
