.class Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;
.super Ljava/lang/Object;
.source "FlyBitchJobService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->addNewBubble(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

.field final synthetic val$msgStr:Ljava/lang/String;

.field final synthetic val$scrollView:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;Ljava/lang/String;Landroid/widget/ScrollView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 280
    iput-object p1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    iput-object p2, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;->val$msgStr:Ljava/lang/String;

    iput-object p3, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;->val$scrollView:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 285
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 286
    const-string v0, "android.intent.action.SEND"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;->val$msgStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n\u062a\u0645 \u0627\u0631\u0633\u0627\u0644 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0645\u0646 \u062a\u0637\u0628\u064a\u0642 \u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633\nhttps://www.orsozoxi.net/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 290
    const-string v1, "android.intent.extra.TEXT"

    .line 291
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 294
    const-string/jumbo v0, "text/plain"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 295
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;->val$scrollView:Landroid/widget/ScrollView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 296
    iget-object v0, p0, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService$1;->this$0:Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;

    const-string/jumbo v1, "\u0623\u0631\u062b\u0648\u0630\u0643\u0633\u0649+\u0627\u0644\u0642\u0637\u0645\u0627\u0631\u0633"

    invoke-static {p1, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    const v1, 0x10008000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Alarm/Services/FlyBitchJobService;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
