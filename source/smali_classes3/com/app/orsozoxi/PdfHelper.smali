.class public final Lcom/app/orsozoxi/PdfHelper;
.super Ljava/lang/Object;
.source "PdfHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0007\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/app/orsozoxi/PdfHelper;",
        "",
        "<init>",
        "()V",
        "openPdf",
        "",
        "context",
        "Landroid/content/Context;",
        "filePath",
        "",
        "title",
        "app_playstore_versionRelease"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/app/orsozoxi/PdfHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/app/orsozoxi/PdfHelper;

    invoke-direct {v0}, Lcom/app/orsozoxi/PdfHelper;-><init>()V

    sput-object v0, Lcom/app/orsozoxi/PdfHelper;->INSTANCE:Lcom/app/orsozoxi/PdfHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final openPdf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    sget-object v1, Lcom/rajat/pdfviewer/PdfViewerActivity;->Companion:Lcom/rajat/pdfviewer/PdfViewerActivity$Companion;

    .line 18
    sget-object v5, Lcom/rajat/pdfviewer/util/saveTo;->ASK_EVERYTIME:Lcom/rajat/pdfviewer/util/saveTo;

    .line 20
    sget-object v8, Lcom/rajat/pdfviewer/util/ToolbarTitleBehavior;->SINGLE_LINE_SCROLLABLE:Lcom/rajat/pdfviewer/util/ToolbarTitleBehavior;

    .line 21
    sget-object v9, Lcom/rajat/pdfviewer/util/CacheStrategy;->MAXIMIZE_PERFORMANCE:Lcom/rajat/pdfviewer/util/CacheStrategy;

    const/16 v10, 0x20

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .line 14
    invoke-static/range {v1 .. v11}, Lcom/rajat/pdfviewer/PdfViewerActivity$Companion;->launchPdfFromPath$default(Lcom/rajat/pdfviewer/PdfViewerActivity$Companion;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/rajat/pdfviewer/util/saveTo;ZZLcom/rajat/pdfviewer/util/ToolbarTitleBehavior;Lcom/rajat/pdfviewer/util/CacheStrategy;ILjava/lang/Object;)Landroid/content/Intent;

    move-result-object p0

    .line 13
    invoke-virtual {v2, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
