.class public Lcom/app/orsozoxi/PdfViewerOrsoActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "PdfViewerOrsoActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10

    .line 14
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    invoke-virtual {p0}, Lcom/app/orsozoxi/PdfViewerOrsoActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "filepath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 19
    sget-object v1, Lcom/rajat/pdfviewer/PdfViewerActivity;->Companion:Lcom/rajat/pdfviewer/PdfViewerActivity$Companion;

    const p1, 0x7f120043

    .line 22
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PdfViewerOrsoActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/rajat/pdfviewer/util/saveTo;->ASK_EVERYTIME:Lcom/rajat/pdfviewer/util/saveTo;

    const/4 v8, 0x0

    sget-object v9, Lcom/rajat/pdfviewer/util/CacheStrategy;->MAXIMIZE_PERFORMANCE:Lcom/rajat/pdfviewer/util/CacheStrategy;

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    .line 19
    invoke-virtual/range {v1 .. v9}, Lcom/rajat/pdfviewer/PdfViewerActivity$Companion;->launchPdfFromPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/rajat/pdfviewer/util/saveTo;ZZLcom/rajat/pdfviewer/util/ToolbarTitleBehavior;Lcom/rajat/pdfviewer/util/CacheStrategy;)Landroid/content/Intent;

    :cond_0
    return-void
.end method
