.class Lcom/app/orsozoxi/SendEmailActivityOptions$2;
.super Ljava/lang/Object;
.source "SendEmailActivityOptions.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/SendEmailActivityOptions;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/SendEmailActivityOptions;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/SendEmailActivityOptions;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions$2;->this$0:Lcom/app/orsozoxi/SendEmailActivityOptions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 0

    const p1, 0x7f090392

    if-ne p2, p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions$2;->this$0:Lcom/app/orsozoxi/SendEmailActivityOptions;

    const-string p2, "report@orsozoxi.net"

    iput-object p2, p1, Lcom/app/orsozoxi/SendEmailActivityOptions;->type:Ljava/lang/String;

    return-void

    :cond_0
    const p1, 0x7f090393

    if-ne p2, p1, :cond_1

    .line 76
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions$2;->this$0:Lcom/app/orsozoxi/SendEmailActivityOptions;

    const-string/jumbo p2, "suggest@orsozoxi.net"

    iput-object p2, p1, Lcom/app/orsozoxi/SendEmailActivityOptions;->type:Ljava/lang/String;

    return-void

    :cond_1
    const p1, 0x7f090390

    if-ne p2, p1, :cond_2

    .line 79
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions$2;->this$0:Lcom/app/orsozoxi/SendEmailActivityOptions;

    const-string p2, "ask@orsozoxi.net"

    iput-object p2, p1, Lcom/app/orsozoxi/SendEmailActivityOptions;->type:Ljava/lang/String;

    return-void

    .line 82
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/SendEmailActivityOptions$2;->this$0:Lcom/app/orsozoxi/SendEmailActivityOptions;

    const-string p2, "pray@orsozoxi.net"

    iput-object p2, p1, Lcom/app/orsozoxi/SendEmailActivityOptions;->type:Ljava/lang/String;

    return-void
.end method
