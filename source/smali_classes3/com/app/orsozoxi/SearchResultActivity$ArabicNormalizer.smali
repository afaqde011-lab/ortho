.class public final Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;
.super Ljava/lang/Object;
.source "SearchResultActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/SearchResultActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ArabicNormalizer"
.end annotation


# instance fields
.field private input:Ljava/lang/String;

.field private final output:Ljava/lang/String;

.field final synthetic this$0:Lcom/app/orsozoxi/SearchResultActivity;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/SearchResultActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 357
    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->this$0:Lcom/app/orsozoxi/SearchResultActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 358
    iput-object p2, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 359
    invoke-direct {p0}, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->normalize()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->output:Ljava/lang/String;

    return-void
.end method

.method private normalize()Ljava/lang/String;
    .locals 3

    .line 370
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    const-string/jumbo v1, "\u0615"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 371
    const-string/jumbo v1, "\u0616"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 372
    const-string/jumbo v1, "\u0617"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 373
    const-string/jumbo v1, "\u0618"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 374
    const-string/jumbo v1, "\u0619"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 375
    const-string/jumbo v1, "\u061a"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 376
    const-string/jumbo v1, "\u06d6"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 377
    const-string/jumbo v1, "\u06d7"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 378
    const-string/jumbo v1, "\u06d8"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 379
    const-string/jumbo v1, "\u06d9"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 380
    const-string/jumbo v1, "\u06da"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 381
    const-string/jumbo v1, "\u06db"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 382
    const-string/jumbo v1, "\u06dc"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 383
    const-string/jumbo v1, "\u06dd"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 384
    const-string/jumbo v1, "\u06de"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 385
    const-string/jumbo v1, "\u06df"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 386
    const-string/jumbo v1, "\u06e0"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 387
    const-string/jumbo v1, "\u06e1"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 388
    const-string/jumbo v1, "\u06e2"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 389
    const-string/jumbo v1, "\u06e3"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 390
    const-string/jumbo v1, "\u06e4"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 391
    const-string/jumbo v1, "\u06e5"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 392
    const-string/jumbo v1, "\u06e6"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 393
    const-string/jumbo v1, "\u06e7"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 394
    const-string/jumbo v1, "\u06e8"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 395
    const-string/jumbo v1, "\u06e9"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 396
    const-string/jumbo v1, "\u06ea"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 397
    const-string/jumbo v1, "\u06eb"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 398
    const-string/jumbo v1, "\u06ec"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 399
    const-string/jumbo v1, "\u06ed"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 402
    const-string/jumbo v1, "\u0640"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 405
    const-string/jumbo v1, "\u064b"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 406
    const-string/jumbo v1, "\u064c"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 407
    const-string/jumbo v1, "\u064d"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 408
    const-string/jumbo v1, "\u064e"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 409
    const-string/jumbo v1, "\u064f"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 410
    const-string/jumbo v1, "\u0650"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 411
    const-string/jumbo v1, "\u0651"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 412
    const-string/jumbo v1, "\u0652"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 413
    const-string/jumbo v1, "\u0653"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 414
    const-string/jumbo v1, "\u0654"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 415
    const-string/jumbo v1, "\u0655"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 416
    const-string/jumbo v1, "\u0656"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 417
    const-string/jumbo v1, "\u0657"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 418
    const-string/jumbo v1, "\u0658"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 419
    const-string/jumbo v1, "\u0659"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 420
    const-string/jumbo v1, "\u065a"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 421
    const-string/jumbo v1, "\u065b"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 422
    const-string/jumbo v1, "\u065c"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 423
    const-string/jumbo v1, "\u065d"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 424
    const-string/jumbo v1, "\u065e"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 425
    const-string/jumbo v1, "\u065f"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 426
    const-string/jumbo v1, "\u0670"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 429
    const-string/jumbo v1, "\u0624"

    const-string/jumbo v2, "\u0648"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 432
    const-string/jumbo v1, "\u0629"

    const-string/jumbo v2, "\u0647"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 436
    const-string/jumbo v1, "\u064a"

    const-string/jumbo v2, "\u0649"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 437
    const-string/jumbo v1, "\u0626"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 441
    const-string/jumbo v1, "\u0622"

    const-string/jumbo v2, "\u0627"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 442
    const-string/jumbo v1, "\u0623"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    .line 443
    const-string/jumbo v1, "\u0625"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->input:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public getOutput()Ljava/lang/String;
    .locals 1

    .line 452
    iget-object v0, p0, Lcom/app/orsozoxi/SearchResultActivity$ArabicNormalizer;->output:Ljava/lang/String;

    return-object v0
.end method
