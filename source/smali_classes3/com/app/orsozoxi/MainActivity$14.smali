.class Lcom/app/orsozoxi/MainActivity$14;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/MainActivity;->closeAlert()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/MainActivity;


# direct methods
.method constructor <init>(Lcom/app/orsozoxi/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 910
    iput-object p1, p0, Lcom/app/orsozoxi/MainActivity$14;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 914
    iget-object p1, p0, Lcom/app/orsozoxi/MainActivity$14;->this$0:Lcom/app/orsozoxi/MainActivity;

    invoke-virtual {p1}, Lcom/app/orsozoxi/MainActivity;->finish()V

    return-void
.end method
