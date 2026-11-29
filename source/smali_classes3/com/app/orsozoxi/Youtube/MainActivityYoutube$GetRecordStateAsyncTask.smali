.class Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;
.super Landroid/os/AsyncTask;
.source "MainActivityYoutube.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Youtube/MainActivityYoutube;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GetRecordStateAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method private getStatusResponse(Ljava/io/InputStream;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 274
    const-string v2, "nextPageToken"

    const-string v3, "kind"

    const-string/jumbo v4, "url"

    const-string v5, "etag"

    if-eqz v0, :cond_8

    .line 277
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-direct {v7, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 278
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 281
    :goto_0
    :try_start_0
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 282
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 286
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 289
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "val="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v6, "value"

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 295
    new-instance v7, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;

    invoke-direct {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;-><init>()V

    .line 297
    new-instance v9, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    invoke-direct {v9}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;-><init>()V

    .line 299
    const-string v10, "pageInfo"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 301
    const-string v11, "resultsPerPage"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v9, v11}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->setResultsPerPage(I)V

    .line 302
    const-string/jumbo v11, "totalResults"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->setTotalResults(I)V

    .line 304
    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->setPageInfo(Lcom/app/orsozoxi/Youtube/Beans/PageInfo;)V

    .line 306
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->setEtag(Ljava/lang/String;)V

    .line 307
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->setKind(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 313
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->setNextPageToken(Ljava/lang/String;)V

    .line 316
    :cond_1
    const-string v2, "items"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 318
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    new-array v9, v9, [Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    .line 320
    iget-object v10, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v11

    invoke-static {v10, v11}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$312(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;I)I

    const/4 v10, 0x0

    .line 321
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_2

    .line 323
    new-instance v11, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    invoke-direct {v11}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;-><init>()V

    .line 324
    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 326
    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->setEtag(Ljava/lang/String;)V

    .line 327
    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->setKind(Ljava/lang/String;)V

    .line 328
    const-string v13, "id"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->setId(Ljava/lang/String;)V

    .line 330
    const-string/jumbo v13, "snippet"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 332
    new-instance v13, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;

    invoke-direct {v13}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;-><init>()V

    .line 334
    const-string v14, "channelId"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->setChannelId(Ljava/lang/String;)V

    .line 335
    const-string/jumbo v14, "title"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->setChannelTitle(Ljava/lang/String;)V

    .line 336
    const-string v14, "description"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->setDescription(Ljava/lang/String;)V

    .line 338
    const-string/jumbo v14, "thumbnails"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 340
    const-string v14, "default"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 341
    const-string v15, "medium"

    invoke-virtual {v12, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 343
    new-instance v8, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    invoke-direct {v8}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;-><init>()V

    move-object/from16 v16, v2

    .line 345
    new-instance v2, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;-><init>()V

    .line 347
    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->setUrl(Ljava/lang/String;)V

    .line 349
    invoke-virtual {v8, v2}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->setDefaultItem(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V

    .line 351
    new-instance v2, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    invoke-direct {v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;-><init>()V

    .line 353
    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->setUrl(Ljava/lang/String;)V

    .line 355
    invoke-virtual {v8, v2}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->setMedium(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V

    .line 357
    const-string v2, "high"

    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 359
    new-instance v12, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    invoke-direct {v12}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;-><init>()V

    .line 361
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->setUrl(Ljava/lang/String;)V

    .line 363
    invoke-virtual {v8, v12}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->setHigh(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V

    .line 366
    invoke-virtual {v13, v8}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;->setThumbnails(Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;)V

    .line 368
    invoke-virtual {v11, v13}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;->setSnippet(Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItem;)V

    .line 371
    aput-object v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v2, v16

    goto/16 :goto_1

    .line 374
    :cond_2
    invoke-virtual {v7, v9}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->setItems([Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;)V

    .line 378
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getItems()[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getItems()[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    move-result-object v2

    array-length v2, v2

    if-lez v2, :cond_6

    .line 380
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getPageInfo()Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->getTotalResults()I

    move-result v3

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$402(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;I)I

    .line 381
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$300(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)I

    move-result v2

    if-nez v2, :cond_3

    .line 383
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$500(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :cond_3
    const/4 v2, 0x0

    .line 385
    :goto_2
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getItems()[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    move-result-object v3

    array-length v3, v3

    if-ge v2, v3, :cond_4

    .line 386
    iget-object v3, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v3}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$500(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getItems()[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    move-result-object v4

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 389
    :cond_4
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getNextPageToken()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 390
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getNextPageToken()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$602(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_3

    .line 392
    :cond_5
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$602(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;Ljava/lang/String;)Ljava/lang/String;

    .line 394
    :goto_3
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$700(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)V

    .line 395
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$800(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistsUltimateRecyclerViewAdapter;->notifyDataSetChanged()V

    .line 397
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/ImageView;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4

    .line 399
    :cond_6
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistsResponse;->getItems()[Lcom/app/orsozoxi/Youtube/Beans/PlaylistItem;

    move-result-object v2

    array-length v2, v2

    if-nez v2, :cond_7

    .line 400
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$900(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 401
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4

    .line 403
    :cond_7
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    const v3, 0x7f12019e

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Others/Util;->showToast(Landroid/app/Activity;I)V

    .line 404
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/ImageView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 407
    :goto_4
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    move-exception v0

    .line 409
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$000(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Landroid/widget/ImageView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 411
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_8
    :goto_5
    return-void
.end method

.method private getStatusServiceRequest()Ljava/io/InputStream;
    .locals 3

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "URL="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$200(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "val"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    invoke-static {v1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->access$200(Lcom/app/orsozoxi/Youtube/MainActivityYoutube;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 246
    new-instance v1, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v1}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    const/16 v2, 0x7530

    .line 250
    invoke-static {v1, v2}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 254
    invoke-static {v1, v2}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 256
    new-instance v2, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v2, v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    .line 258
    :try_start_0
    invoke-virtual {v2, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    .line 259
    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 266
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 263
    invoke-virtual {v0}, Lorg/apache/http/client/ClientProtocolException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Ljava/io/InputStream;
    .locals 0

    .line 214
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->getStatusServiceRequest()Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 204
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->doInBackground([Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/io/InputStream;)V
    .locals 1

    .line 220
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->getStatusResponse(Ljava/io/InputStream;)V

    .line 221
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/MainActivityYoutube;

    const v0, 0x7f09037d

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 204
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->onPostExecute(Ljava/io/InputStream;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 204
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/MainActivityYoutube$GetRecordStateAsyncTask;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 0

    return-void
.end method
