.class Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs$1;
.super Ljava/lang/Object;
.source "ApplicationDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs;->alertDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$finish:Z


# direct methods
.method constructor <init>(ZLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    iput-boolean p1, p0, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs$1;->val$finish:Z

    iput-object p2, p0, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 63
    iget-boolean p1, p0, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs$1;->val$finish:Z

    if-eqz p1, :cond_0

    .line 64
    iget-object p1, p0, Lcom/app/orsozoxi/KholgayBeans/ApplicationDialogs$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
