.class public final Lcom/app/orsozoxi/Others/CommonUtilities;
.super Ljava/lang/Object;
.source "CommonUtilities.java"


# static fields
.field public static final DISPLAY_MESSAGE_ACTION:Ljava/lang/String; = "com.androidhive.pushnotifications.DISPLAY_MESSAGE"

.field public static final EXTRA_MESSAGE:Ljava/lang/String; = "message"

.field public static final SENDER_ID:Ljava/lang/String; = "111326151494"

.field public static final SERVER_URL:Ljava/lang/String; = "https://www.orsozoxi.net/gcmsms/register.php"

.field public static final SERVER_URL_AGPYA_SIGN:Ljava/lang/String; = "https://www.orsozoxi.net/app_update/dd/agbeya.pdf"

.field public static final SERVER_URL_KHOLAGY_SIGN:Ljava/lang/String; = "https://www.orsozoxi.net/app_update/dd/kholagy.pdf"

.field public static final TAG:Ljava/lang/String; = "AndroidHive GCM"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static displayMessage(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 50
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.androidhive.pushnotifications.DISPLAY_MESSAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 51
    const-string v1, "message"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 52
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public static getInternalPath(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 38
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getStoragePath(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 28
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 33
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p0

    .line 34
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
