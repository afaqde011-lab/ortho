.class public Lcom/app/orsozoxi/PuzzleActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "PuzzleActivity.java"


# static fields
.field protected static final DEFAULT_SIZE:I = 0x3

.field protected static final FILENAME_DIR:Ljava/lang/String; = "name.schedenig.android.ntilepuzzle"

.field protected static final FILENAME_DISABLE_INTERNAL_IMAGES:Ljava/lang/String; = ".disable_internal_images"

.field protected static final FILENAME_IMAGE_PREFIX:Ljava/lang/String; = "image_"

.field protected static final FILENAME_PHOTO:Ljava/lang/String; = "photo.jpg"

.field protected static final FILENAME_PHOTO_DIR:Ljava/lang/String; = "name.schedenig.android.ntilepuzzle/photo"

.field protected static final KEY_IMAGE_URI:Ljava/lang/String; = "imageUri"

.field protected static final KEY_MOVE_AVERAGE_PREFIX:Ljava/lang/String; = "moveAvg_"

.field protected static final KEY_MOVE_BEST_PREFIX:Ljava/lang/String; = "moveBest_"

.field protected static final KEY_MOVE_COUNT:Ljava/lang/String; = "moveCount"

.field protected static final KEY_PLAYS_PREFIX:Ljava/lang/String; = "plays_"

.field protected static final KEY_PUZZLE:Ljava/lang/String; = "puzzle"

.field protected static final KEY_PUZZLE_SIZE:Ljava/lang/String; = "puzzleSize"

.field protected static final KEY_SHOW_NUMBERS:Ljava/lang/String; = "showNumbers"

.field protected static final MAX_WIDTH:I = 0x6

.field protected static final MENU_ABOUT:I = 0x7

.field protected static final MENU_CHANGE_TILING:I = 0x5

.field protected static final MENU_NEW_IMAGE:I = 0x1

.field protected static final MENU_SCRAMBLE:I = 0x0

.field protected static final MENU_SELECT_IMAGE:I = 0x2

.field protected static final MENU_SHOW_NUMBERS:I = 0x4

.field protected static final MENU_STATS:I = 0x6

.field protected static final MENU_TAKE_PHOTO:I = 0x3

.field protected static final MIN_WIDTH:I = 0x2

.field protected static final RESULT_SELECT_IMAGE:I = 0x0

.field protected static final RESULT_TAKE_PHOTO:I = 0x1

.field protected static final SUFFIX_JPEG:Ljava/lang/String; = ".jpeg"

.field protected static final SUFFIX_JPG:Ljava/lang/String; = ".jpg"

.field protected static final SUFFIX_PNG:Ljava/lang/String; = ".png"


# instance fields
.field protected LABELS_SHOW_NUMBERS_ITEMS:[Ljava/lang/String;

.field private bitmapOptions:Landroid/graphics/BitmapFactory$Options;

.field private expert:Z

.field private imageUri:Landroid/net/Uri;

.field private menuShowNumbers:Landroid/view/MenuItem;

.field private portrait:Z

.field private puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

.field private puzzleHeight:I

.field private puzzleWidth:I

.field private view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    const/4 v0, 0x1

    .line 95
    iput v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    .line 96
    iput v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/PuzzleActivity;)Lcom/app/orsozoxi/GamesBeans/PuzzleView;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/app/orsozoxi/PuzzleActivity;)Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/app/orsozoxi/PuzzleActivity;->expert:Z

    return p0
.end method

.method static synthetic access$102(Lcom/app/orsozoxi/PuzzleActivity;Z)Z
    .locals 0

    .line 51
    iput-boolean p1, p0, Lcom/app/orsozoxi/PuzzleActivity;->expert:Z

    return p1
.end method

.method private changeTiling()V
    .locals 9

    .line 412
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getImageAspectRatio()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_0

    div-float v0, v1, v0

    .line 419
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f1204a6

    .line 420
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x5

    .line 422
    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_3

    .line 430
    iget-boolean v6, p0, Lcom/app/orsozoxi/PuzzleActivity;->portrait:Z

    if-eqz v6, :cond_1

    add-int/lit8 v6, v4, 0x2

    int-to-float v7, v6

    mul-float/2addr v7, v0

    float-to-int v7, v7

    goto :goto_1

    :cond_1
    add-int/lit8 v7, v4, 0x2

    int-to-float v6, v7

    mul-float/2addr v6, v0

    float-to-int v6, v6

    .line 441
    :goto_1
    invoke-virtual {p0, v6, v7}, Lcom/app/orsozoxi/PuzzleActivity;->sizeToString(II)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v4

    add-int/lit8 v6, v4, 0x2

    .line 443
    iget v7, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    iget v8, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ne v6, v7, :cond_2

    move v5, v4

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 449
    :cond_3
    new-instance v0, Lcom/app/orsozoxi/PuzzleActivity$2;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/PuzzleActivity$2;-><init>(Lcom/app/orsozoxi/PuzzleActivity;)V

    invoke-virtual {v1, v3, v5, v0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 459
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private getImageAspectRatio()F
    .locals 2

    .line 464
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 471
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 472
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    return v1
.end method

.method private getSaveDirectory()Ljava/io/File;
    .locals 3

    .line 396
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 397
    new-instance v1, Ljava/io/File;

    const-string v2, "name.schedenig.android.ntilepuzzle/photo"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 401
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    return-object v0

    :cond_1
    return-object v1
.end method

.method private scramble()V
    .locals 3

    .line 143
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    iget v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    iget v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    invoke-virtual {v0, v1, v2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->init(II)V

    .line 144
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v0}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->scramble()V

    .line 145
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->invalidate()V

    .line 146
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getShowNumbers()Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object v0

    sget-object v1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->NONE:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->expert:Z

    return-void
.end method

.method private selectImage()V
    .locals 2

    .line 333
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PICK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 334
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x0

    .line 335
    invoke-virtual {p0, v0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private setBitmap(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 323
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->portrait:Z

    .line 325
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 326
    iget p1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    iget v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p0, p1, v2}, Lcom/app/orsozoxi/PuzzleActivity;->setPuzzleSize(IZ)V

    .line 328
    iget-boolean p1, p0, Lcom/app/orsozoxi/PuzzleActivity;->portrait:Z

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method private showStats()V
    .locals 7

    .line 798
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 800
    iget-boolean v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->expert:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/16 v1, 0x2710

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    .line 801
    invoke-virtual {v3}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v4}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    mul-int/lit8 v3, v3, 0x64

    add-int/2addr v1, v3

    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    .line 802
    invoke-virtual {v3}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v4}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v1, v3

    .line 803
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 805
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "plays_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 806
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "moveBest_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 807
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "moveAvg_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 809
    new-instance v1, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;

    invoke-direct {v1, v3, v4, v0, v2}, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;-><init>(IIFZ)V

    .line 810
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->showStats(Lcom/app/orsozoxi/GamesBeans/PuzzleStats;)V

    return-void
.end method

.method private toggleShowNumbers()V
    .locals 4

    .line 515
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1204a7

    .line 516
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 518
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getShowNumbers()Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->showNumbersToInt(Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;)I

    move-result v1

    .line 520
    iget-object v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->LABELS_SHOW_NUMBERS_ITEMS:[Ljava/lang/String;

    new-instance v3, Lcom/app/orsozoxi/PuzzleActivity$3;

    invoke-direct {v3, p0}, Lcom/app/orsozoxi/PuzzleActivity$3;-><init>(Lcom/app/orsozoxi/PuzzleActivity;)V

    invoke-virtual {v0, v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 549
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method


# virtual methods
.method protected findExternalImages(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 207
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 208
    new-instance v1, Ljava/io/File;

    const-string v2, "name.schedenig.android.ntilepuzzle"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 210
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 215
    :cond_0
    new-instance v0, Lcom/app/orsozoxi/PuzzleActivity$1;

    invoke-direct {v0, p0}, Lcom/app/orsozoxi/PuzzleActivity$1;-><init>(Lcom/app/orsozoxi/PuzzleActivity;)V

    invoke-virtual {v1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    .line 228
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 230
    invoke-static {v3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method protected findInternalImages(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getResourceBaseUri()Ljava/lang/String;

    move-result-object v0

    .line 172
    const-class v1, Lcom/app/orsozoxi/R$drawable;

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f080028

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f080029

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f08002a

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f08002b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f08002c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f08002d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v0, 0x7f08002e

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected getPreferences()Landroid/content/SharedPreferences;
    .locals 2

    .line 621
    const-class v0, Lcom/app/orsozoxi/PuzzleActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public getPuzzle()Lcom/app/orsozoxi/GamesBeans/Puzzle;
    .locals 1

    .line 869
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    return-object v0
.end method

.method protected getResourceBaseUri()Ljava/lang/String;
    .locals 2

    .line 755
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "android.resource://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Lcom/app/orsozoxi/PuzzleActivity;

    invoke-virtual {v1}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getView()Lcom/app/orsozoxi/GamesBeans/PuzzleView;
    .locals 1

    .line 864
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    return-object v0
.end method

.method protected intToShowNumbers(I)Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 675
    sget-object p1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->NONE:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    return-object p1

    .line 669
    :cond_0
    sget-object p1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->ALL:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    return-object p1

    .line 672
    :cond_1
    sget-object p1, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->SOME:Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    return-object p1
.end method

.method protected isUseInternalImages()Z
    .locals 3

    .line 192
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 193
    new-instance v1, Ljava/io/File;

    const-string v2, "name.schedenig.android.ntilepuzzle"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 200
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v2, ".disable_internal_images"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method protected loadBitmap(Landroid/net/Uri;)V
    .locals 13

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 238
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 239
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 241
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    const/4 v4, 0x0

    .line 242
    invoke-static {v3, v4, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 244
    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v3}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getTargetWidth()I

    move-result v3

    .line 245
    iget-object v5, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v5}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getTargetHeight()I

    move-result v5

    .line 247
    iget v6, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v6, v7, :cond_0

    if-ge v3, v5, :cond_0

    move v12, v5

    move v5, v3

    move v3, v12

    .line 254
    :cond_0
    iget v6, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lt v3, v6, :cond_2

    iget v6, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-ge v5, v6, :cond_1

    goto :goto_0

    .line 264
    :cond_1
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_1

    :cond_2
    :goto_0
    int-to-double v6, v3

    .line 256
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-double v8, v3

    div-double/2addr v6, v8

    int-to-double v8, v5

    .line 257
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-double v10, v3

    div-double/2addr v8, v10

    .line 258
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 260
    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v5

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    invoke-static {v7, v8}, Ljava/lang/Math;->log(D)D

    move-result-wide v7

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v3, v5

    int-to-double v5, v3

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-int v3, v5

    iput v3, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 267
    :goto_1
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 268
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 270
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    .line 271
    invoke-static {v3, v4, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :cond_3

    const p1, 0x7f120189

    .line 275
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 281
    :cond_3
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v0, "orientation"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v7, p1

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v7

    if-eqz p1, :cond_6

    .line 287
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 289
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, -0x1

    if-ne v3, v4, :cond_5

    :cond_4
    move v3, v2

    .line 299
    :cond_5
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 300
    throw v0

    :cond_6
    move v3, v2

    :goto_2
    if-eqz v3, :cond_7

    .line 305
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p1, v3

    .line 306
    invoke-virtual {v10, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 308
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v11, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 311
    :cond_7
    invoke-direct {p0, v5}, Lcom/app/orsozoxi/PuzzleActivity;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 312
    iput-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->imageUri:Landroid/net/Uri;
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    const v0, 0x7f12018a

    .line 316
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected loadPreferences()Z
    .locals 8

    .line 696
    const-string/jumbo v0, "showNumbers"

    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    .line 700
    :try_start_0
    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    const/4 v4, 0x1

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/app/orsozoxi/PuzzleActivity;->intToShowNumbers(I)Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->setShowNumbers(Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;)V

    .line 702
    const-string v3, "imageUri"

    const/4 v5, 0x0

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    .line 706
    iput-object v5, p0, Lcom/app/orsozoxi/PuzzleActivity;->imageUri:Landroid/net/Uri;

    goto :goto_0

    .line 710
    :cond_0
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/PuzzleActivity;->loadBitmap(Landroid/net/Uri;)V

    .line 713
    :goto_0
    const-string v3, "puzzleSize"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 714
    const-string v6, "puzzle"

    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-lez v3, :cond_2

    if-eqz v5, :cond_2

    .line 718
    const-string v6, "\\;"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 720
    array-length v6, v5

    div-int/2addr v6, v3

    if-le v6, v4, :cond_2

    .line 722
    invoke-virtual {p0, v3, v2}, Lcom/app/orsozoxi/PuzzleActivity;->setPuzzleSize(IZ)V

    .line 723
    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    iget v4, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    iget v6, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    invoke-virtual {v3, v4, v6}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->init(II)V

    .line 725
    array-length v3, v5

    new-array v4, v3, [I
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_1

    move v6, v2

    :goto_1
    if-ge v6, v3, :cond_1

    .line 731
    :try_start_1
    aget-object v7, v5, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    aput v7, v4, v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 738
    :cond_1
    :try_start_2
    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->setTiles([I)V

    .line 742
    :cond_2
    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    const-string v4, "moveCount"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->setMoveCount(I)V

    .line 744
    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_1

    return v0

    :catch_1
    return v2
.end method

.method protected newImage()V
    .locals 3

    .line 151
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 154
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->isUseInternalImages()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 156
    :cond_0
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->findInternalImages(Ljava/util/List;)V

    .line 159
    :cond_1
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const v0, 0x7f120189

    .line 161
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 165
    :cond_2
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 166
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->loadBitmap(Landroid/net/Uri;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 357
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-eqz p1, :cond_1

    const/4 p3, 0x1

    if-eq p1, p3, :cond_0

    goto :goto_0

    :cond_0
    if-ne p2, v0, :cond_2

    .line 376
    new-instance p1, Ljava/io/File;

    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getSaveDirectory()Ljava/io/File;

    move-result-object p2

    const-string p3, "photo.jpg"

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 378
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 380
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 384
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->loadBitmap(Landroid/net/Uri;)V

    return-void

    :cond_1
    if-ne p2, v0, :cond_2

    .line 365
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 366
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->loadBitmap(Landroid/net/Uri;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 0

    .line 583
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 104
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f1201fe

    .line 108
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f1201ff

    .line 109
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f1201fd

    .line 110
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {p1, v0, v1}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/PuzzleActivity;->LABELS_SHOW_NUMBERS_ITEMS:[Ljava/lang/String;

    const/4 p1, 0x1

    .line 113
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->requestWindowFeature(I)Z

    const/4 v0, 0x3

    .line 114
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->setVolumeControlStream(I)V

    .line 116
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->bitmapOptions:Landroid/graphics/BitmapFactory$Options;

    const/4 v2, 0x0

    .line 117
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 119
    new-instance v1, Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-direct {v1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;-><init>()V

    iput-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    .line 121
    new-instance v1, Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    iget-object v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-direct {v1, p0, v2}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;-><init>(Landroid/content/Context;Lcom/app/orsozoxi/GamesBeans/Puzzle;)V

    iput-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    .line 122
    new-instance v1, Lcom/app/orsozoxi/GamesBeans/ButtonView;

    iget-object v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-direct {v1, p0, v2}, Lcom/app/orsozoxi/GamesBeans/ButtonView;-><init>(Lcom/app/orsozoxi/PuzzleActivity;Landroid/view/View;)V

    .line 123
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->setContentView(Landroid/view/View;)V

    .line 124
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "besho0"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 125
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->scramble()V

    .line 126
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "besho01"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 127
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->loadPreferences()Z

    move-result v1

    if-nez v1, :cond_0

    .line 129
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "besho02"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0, v0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->setPuzzleSize(IZ)V

    .line 132
    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "besho03"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 133
    iget-object p1, p0, Lcom/app/orsozoxi/PuzzleActivity;->imageUri:Landroid/net/Uri;

    if-nez p1, :cond_1

    .line 135
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "besho04"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->newImage()V

    .line 137
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "besho05"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    .line 560
    invoke-super {p0, p1, p2, p3}, Lcom/app/orsozoxi/BaseActivity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 562
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/PuzzleActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .line 568
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.camera"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    const v0, 0x7f120292

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 570
    invoke-interface {p1, v1, v2, v1, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    const v0, 0x7f120293

    .line 571
    invoke-interface {p1, v1, v1, v1, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    const/4 v0, 0x5

    const v3, 0x7f120291

    .line 572
    invoke-interface {p1, v1, v0, v1, v3}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    const/4 v0, 0x4

    .line 573
    const-string v3, ""

    invoke-interface {p1, v1, v0, v1, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->menuShowNumbers:Landroid/view/MenuItem;

    const/4 v0, 0x6

    const v3, 0x7f120295

    .line 574
    invoke-interface {p1, v1, v0, v1, v3}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 575
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->updateMenuShowNumbers()V

    return v2
.end method

.method public onFinish()V
    .locals 2

    .line 857
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->updateStats()Lcom/app/orsozoxi/GamesBeans/PuzzleStats;

    move-result-object v0

    .line 858
    invoke-virtual {v0}, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->isNewBest()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f110007

    goto :goto_0

    :cond_0
    const v1, 0x7f110008

    :goto_0
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->playSound(I)V

    .line 859
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->showStats(Lcom/app/orsozoxi/GamesBeans/PuzzleStats;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 589
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v1, :cond_4

    const/4 v2, 0x4

    if-eq v0, v2, :cond_3

    const/4 v2, 0x5

    if-eq v0, v2, :cond_2

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1

    const/4 v2, 0x7

    if-eq v0, v2, :cond_0

    .line 615
    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 611
    :cond_0
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->showAbout()V

    return v1

    .line 607
    :cond_1
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->showStats()V

    return v1

    .line 599
    :cond_2
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->changeTiling()V

    return v1

    .line 603
    :cond_3
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->toggleShowNumbers()V

    return v1

    .line 596
    :cond_4
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->newImage()V

    return v1

    .line 592
    :cond_5
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->scramble()V

    return v1
.end method

.method protected onStop()V
    .locals 0

    .line 626
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStop()V

    .line 628
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->savePreferences()V

    return-void
.end method

.method public playSound(I)V
    .locals 0

    .line 851
    invoke-static {p0, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    .line 852
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

.method protected savePreferences()V
    .locals 7

    .line 760
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 761
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 762
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getShowNumbers()Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->showNumbersToInt(Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;)I

    move-result v1

    const-string/jumbo v2, "showNumbers"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 764
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->imageUri:Landroid/net/Uri;

    const-string v2, "imageUri"

    if-nez v1, :cond_0

    .line 766
    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 770
    :cond_0
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 775
    :goto_0
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getTiles()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_2

    aget v5, v1, v4

    if-nez v3, :cond_1

    .line 779
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_2

    :cond_1
    const/16 v6, 0x3b

    .line 783
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 786
    :goto_2
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 789
    :cond_2
    iget v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    iget v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const-string v2, "puzzleSize"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 790
    const-string v1, "puzzle"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 791
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getMoveCount()I

    move-result v1

    const-string v2, "moveCount"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 793
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method protected setPuzzleSize(IZ)V
    .locals 4

    .line 479
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getImageAspectRatio()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_0

    div-float v0, v1, v0

    .line 489
    :cond_0
    iget-boolean v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->portrait:Z

    if-eqz v1, :cond_1

    int-to-float v1, p1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    goto :goto_0

    :cond_1
    int-to-float v1, p1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    move v3, v0

    move v0, p1

    move p1, v3

    :goto_0
    if-nez p2, :cond_3

    .line 500
    iget p2, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    if-ne p1, p2, :cond_3

    iget p2, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    if-eq v0, p2, :cond_2

    goto :goto_1

    :cond_2
    return-void

    .line 502
    :cond_3
    :goto_1
    iput p1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    .line 503
    iput v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    .line 504
    invoke-direct {p0}, Lcom/app/orsozoxi/PuzzleActivity;->scramble()V

    return-void
.end method

.method public showAbout()V
    .locals 3

    .line 840
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f120490

    .line 841
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f1201fc

    const/4 v2, 0x0

    .line 842
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x7f0f0000

    .line 843
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 844
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 845
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    const v1, 0x102000b

    .line 846
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    return-void
.end method

.method protected showNumbersToInt(Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;)I
    .locals 2

    .line 681
    sget-object v0, Lcom/app/orsozoxi/PuzzleActivity$4;->$SwitchMap$com$app$orsozoxi$GamesBeans$PuzzleView$ShowNumbers:[I

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    return v1

    :cond_1
    return v0
.end method

.method public showStats(Lcom/app/orsozoxi/GamesBeans/PuzzleStats;)V
    .locals 10

    .line 815
    iget v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleWidth:I

    iget v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzleHeight:I

    invoke-virtual {p0, v0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->sizeToString(II)Ljava/lang/String;

    move-result-object v0

    .line 819
    iget-object v1, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v1}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->isSolved()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x3

    if-eqz v1, :cond_0

    const v1, 0x7f1201bc

    .line 821
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-boolean v6, p0, Lcom/app/orsozoxi/PuzzleActivity;->expert:Z

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v7}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getMoveCount()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v8, v5, [Ljava/lang/Object;

    aput-object v0, v8, v4

    aput-object v6, v8, v3

    aput-object v7, v8, v2

    invoke-static {v1, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const v1, 0x7f1204b5

    .line 825
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-boolean v6, p0, Lcom/app/orsozoxi/PuzzleActivity;->expert:Z

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v7}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getMoveCount()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v8, v5, [Ljava/lang/Object;

    aput-object v0, v8, v4

    aput-object v6, v8, v3

    aput-object v7, v8, v2

    invoke-static {v1, v8}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const v1, 0x7f120298

    .line 828
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->getBest()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->getAvg()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->getPlays()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v0, v9, v4

    aput-object v6, v9, v3

    aput-object v7, v9, v2

    aput-object v8, v9, v5

    invoke-static {v1, v9}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 830
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 831
    iget-object v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v2}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->isSolved()Z

    move-result v2

    if-nez v2, :cond_1

    const p1, 0x7f1204a9

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;->isNewBest()Z

    move-result p1

    if-eqz p1, :cond_2

    const p1, 0x7f1204a5

    goto :goto_1

    :cond_2
    const p1, 0x7f1204a8

    :goto_1
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 832
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p1, 0x7f1201fc

    const/4 v0, 0x0

    .line 833
    invoke-virtual {v1, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 835
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method protected sizeToString(II)Ljava/lang/String;
    .locals 3

    const v0, 0x7f120371

    .line 510
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected updateMenuShowNumbers()V
    .locals 5

    .line 554
    iget-object v0, p0, Lcom/app/orsozoxi/PuzzleActivity;->menuShowNumbers:Landroid/view/MenuItem;

    const v1, 0x7f120294

    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/PuzzleActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->LABELS_SHOW_NUMBERS_ITEMS:[Ljava/lang/String;

    iget-object v3, p0, Lcom/app/orsozoxi/PuzzleActivity;->view:Lcom/app/orsozoxi/GamesBeans/PuzzleView;

    invoke-virtual {v3}, Lcom/app/orsozoxi/GamesBeans/PuzzleView;->getShowNumbers()Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/app/orsozoxi/PuzzleActivity;->showNumbersToInt(Lcom/app/orsozoxi/GamesBeans/PuzzleView$ShowNumbers;)I

    move-result v3

    aget-object v2, v2, v3

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    return-void
.end method

.method public updateStats()Lcom/app/orsozoxi/GamesBeans/PuzzleStats;
    .locals 11

    .line 633
    invoke-virtual {p0}, Lcom/app/orsozoxi/PuzzleActivity;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 634
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 636
    iget-boolean v2, p0, Lcom/app/orsozoxi/PuzzleActivity;->expert:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const/16 v2, 0x2710

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    iget-object v4, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    .line 637
    invoke-virtual {v4}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v5}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    mul-int/lit8 v4, v4, 0x64

    add-int/2addr v2, v4

    iget-object v4, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    .line 638
    invoke-virtual {v4}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v5}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/2addr v2, v4

    .line 639
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 641
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "plays_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 642
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "moveBest_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 643
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "moveAvg_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    invoke-interface {v0, v8, v10}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    add-int/lit8 v8, v4, 0x1

    if-eqz v6, :cond_1

    .line 646
    iget-object v10, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v10}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getMoveCount()I

    move-result v10

    if-le v6, v10, :cond_2

    :cond_1
    const/4 v3, 0x1

    :cond_2
    if-eqz v3, :cond_3

    .line 650
    iget-object v6, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v6}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getMoveCount()I

    move-result v6

    :cond_3
    int-to-float v4, v4

    mul-float/2addr v0, v4

    .line 653
    iget-object v4, p0, Lcom/app/orsozoxi/PuzzleActivity;->puzzle:Lcom/app/orsozoxi/GamesBeans/Puzzle;

    invoke-virtual {v4}, Lcom/app/orsozoxi/GamesBeans/Puzzle;->getMoveCount()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v0, v4

    int-to-float v4, v8

    div-float/2addr v0, v4

    .line 655
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 656
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 657
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 659
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 661
    new-instance v1, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;

    invoke-direct {v1, v8, v6, v0, v3}, Lcom/app/orsozoxi/GamesBeans/PuzzleStats;-><init>(IIFZ)V

    return-object v1
.end method
