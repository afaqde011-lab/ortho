.class Lcom/app/orsozoxi/AkwalActivity$RssAdapter;
.super Landroid/widget/ArrayAdapter;
.source "AkwalActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/AkwalActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RssAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/app/orsozoxi/Beans/RSSFeed;",
        ">;"
    }
.end annotation


# instance fields
.field list:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private rssFeedLst:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/app/orsozoxi/AkwalActivity;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/AkwalActivity;Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Lcom/app/orsozoxi/Beans/RSSFeed;",
            ">;)V"
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/AkwalActivity;

    .line 199
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 197
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->list:Ljava/util/ArrayList;

    .line 200
    iput-object p4, p0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->rssFeedLst:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public LoadImageFromWebOperations(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 190
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getContent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    .line 191
    const-string/jumbo v0, "src name"

    invoke-static {p1, v0}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10

    .line 204
    const-string p3, "EEE, dd MMM yyyy"

    if-nez p2, :cond_0

    .line 206
    iget-object p2, p0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/AkwalActivity;

    const v0, 0x7f0c00c2

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->rssFeedLst:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Beans/RSSFeed;

    .line 211
    new-instance v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;

    invoke-direct {v0}, Lcom/app/orsozoxi/AkwalActivity$RssHolder;-><init>()V

    const v1, 0x7f090144

    .line 212
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->description:Landroid/widget/TextView;

    const v1, 0x7f0903f6

    .line 213
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->title:Landroid/widget/TextView;

    const v1, 0x7f090139

    .line 214
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    const v1, 0x7f0901f0

    .line 215
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->src:Landroid/widget/ImageView;

    .line 217
    new-instance v1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {v1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 220
    new-instance v1, Lcom/app/orsozoxi/Others/SavePrefs;

    iget-object v2, p0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/AkwalActivity;

    const-class v3, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v1, v2, v3}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 221
    invoke-virtual {v1}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    const/16 v2, -0x100

    .line 222
    const-string v3, "#FF6600"

    const/4 v4, -0x1

    if-eqz v1, :cond_2

    .line 224
    invoke-virtual {v1}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v1

    if-nez v1, :cond_1

    .line 226
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 227
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 233
    :cond_1
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->description:Landroid/widget/TextView;

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 234
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 236
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    const v2, -0xffff01

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 241
    :cond_2
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 242
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 244
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 257
    :goto_0
    iget-object v1, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 258
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getPubDate()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 259
    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getFeedburnerOrigLink()Ljava/lang/String;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 261
    array-length v5, v2

    const/16 v6, 0xa

    const-string v7, ""

    if-le v5, v6, :cond_4

    move v5, v3

    move-object v8, v7

    :goto_1
    if-ge v5, v6, :cond_3

    .line 265
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v2, v5

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 267
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "...\u0627\u0644\u0645\u0632\u064a\u062f"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_4
    move-object v2, v7

    .line 270
    :goto_2
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 271
    iget-object v2, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->description:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 273
    :cond_5
    iget-object v4, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 274
    iget-object v3, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->description:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 279
    :goto_3
    :try_start_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    invoke-direct {v2, p3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 280
    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    .line 282
    new-instance v3, Ljava/text/SimpleDateFormat;

    new-instance v4, Ljava/util/Locale;

    const-string v5, "ar"

    invoke-direct {v4, v5}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, p3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 283
    iget-object p3, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 286
    :catch_0
    iget-object p3, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->pubDate:Landroid/widget/TextView;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    :goto_4
    iget-object p3, p0, Lcom/app/orsozoxi/AkwalActivity$RssAdapter;->this$0:Lcom/app/orsozoxi/AkwalActivity;

    invoke-static {p3}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p3

    invoke-virtual {p1}, Lcom/app/orsozoxi/Beans/RSSFeed;->getGuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/squareup/picasso/RequestCreator;->fit()Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p3, 0x7f080388

    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p3, v0, Lcom/app/orsozoxi/AkwalActivity$RssHolder;->src:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    return-object p2
.end method
