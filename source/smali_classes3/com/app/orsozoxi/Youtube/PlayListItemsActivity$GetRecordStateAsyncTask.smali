.class Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;
.super Landroid/os/AsyncTask;
.source "PlayListItemsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;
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
.field final synthetic this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;


# direct methods
.method public constructor <init>(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method private getStatusResponse(Ljava/io/InputStream;)V
    .locals 19

    move-object/from16 v1, p0

    .line 266
    const-string v2, "nextPageToken"

    const-string v3, "kind"

    const-string/jumbo v4, "url"

    const-string v5, "etag"

    const-string/jumbo v6, "title"

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    move-object/from16 v8, p1

    invoke-direct {v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 267
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 270
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 271
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 275
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 278
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "val="

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v8, "value"

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 284
    new-instance v7, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;

    invoke-direct {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;-><init>()V

    .line 286
    new-instance v10, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    invoke-direct {v10}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;-><init>()V

    .line 288
    const-string v11, "pageInfo"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 290
    const-string v12, "resultsPerPage"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v10, v12}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->setResultsPerPage(I)V

    .line 291
    const-string/jumbo v12, "totalResults"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->setTotalResults(I)V

    .line 293
    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->setPageInfo(Lcom/app/orsozoxi/Youtube/Beans/PageInfo;)V

    .line 295
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->setEtag(Ljava/lang/String;)V

    .line 296
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->setKind(Ljava/lang/String;)V

    .line 298
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 300
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->setNextPageToken(Ljava/lang/String;)V

    .line 303
    :cond_1
    const-string v2, "items"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 305
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 307
    iget-object v11, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v12

    invoke-static {v11, v12}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$312(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;I)I

    const/4 v11, 0x0

    .line 309
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_3

    .line 312
    new-instance v12, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-direct {v12}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;-><init>()V

    .line 313
    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 315
    invoke-virtual {v13, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->setEtag(Ljava/lang/String;)V

    .line 316
    invoke-virtual {v13, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->setKind(Ljava/lang/String;)V

    .line 317
    const-string v14, "id"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->setId(Ljava/lang/String;)V

    .line 319
    const-string/jumbo v14, "snippet"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    .line 320
    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_2

    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "Private video"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2

    .line 322
    new-instance v14, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;

    invoke-direct {v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;-><init>()V

    .line 324
    const-string v15, "channelId"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->setChannelId(Ljava/lang/String;)V

    .line 325
    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->setTitle(Ljava/lang/String;)V

    .line 326
    invoke-virtual {v13, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->setChannelTitle(Ljava/lang/String;)V

    .line 327
    const-string v15, "description"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->setDescription(Ljava/lang/String;)V

    .line 329
    const-string/jumbo v15, "thumbnails"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 331
    const-string v9, "default"

    invoke-virtual {v15, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    move-object/from16 v16, v2

    .line 332
    const-string v2, "medium"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    move-object/from16 v17, v3

    .line 334
    new-instance v3, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;

    invoke-direct {v3}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;-><init>()V

    move-object/from16 v18, v6

    .line 336
    new-instance v6, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;-><init>()V

    .line 338
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->setUrl(Ljava/lang/String;)V

    .line 340
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->setDefaultItem(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V

    .line 342
    new-instance v6, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;-><init>()V

    .line 344
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->setUrl(Ljava/lang/String;)V

    .line 346
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->setMedium(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V

    .line 348
    const-string v2, "high"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 350
    new-instance v6, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;

    invoke-direct {v6}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;-><init>()V

    .line 352
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;->setUrl(Ljava/lang/String;)V

    .line 354
    invoke-virtual {v3, v6}, Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;->setHigh(Lcom/app/orsozoxi/Youtube/Beans/ThumbItem;)V

    .line 356
    invoke-virtual {v14, v3}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->setThumbnails(Lcom/app/orsozoxi/Youtube/Beans/Thumbnails;)V

    .line 358
    new-instance v2, Lcom/app/orsozoxi/Youtube/Beans/Resource;

    invoke-direct {v2}, Lcom/app/orsozoxi/Youtube/Beans/Resource;-><init>()V

    .line 360
    const-string v3, "resourceId"

    invoke-virtual {v13, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 361
    const-string/jumbo v6, "videoId"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/app/orsozoxi/Youtube/Beans/Resource;->setVideoId(Ljava/lang/String;)V

    .line 363
    invoke-virtual {v14, v2}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;->setResourceId(Lcom/app/orsozoxi/Youtube/Beans/Resource;)V

    .line 365
    invoke-virtual {v12, v14}, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;->setSnippet(Lcom/app/orsozoxi/Youtube/Beans/PlaylistSnippetItemDetails;)V

    .line 368
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v6

    :goto_2
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move-object/from16 v6, v18

    goto/16 :goto_1

    .line 372
    :cond_3
    invoke-virtual {v7, v10}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->setItems(Ljava/util/ArrayList;)V

    .line 374
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getItems()Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getItems()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_7

    .line 376
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getPageInfo()Lcom/app/orsozoxi/Youtube/Beans/PageInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/app/orsozoxi/Youtube/Beans/PageInfo;->getTotalResults()I

    move-result v3

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$402(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;I)I

    .line 377
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$300(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)I

    move-result v2

    if-nez v2, :cond_4

    .line 379
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$500(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :cond_4
    const/4 v2, 0x0

    .line 381
    :goto_3
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getItems()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 382
    iget-object v3, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v3}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$500(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getItems()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/Youtube/Beans/PlaylistItemDetails;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 385
    :cond_5
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getNextPageToken()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 386
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getNextPageToken()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$602(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_4

    .line 388
    :cond_6
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$602(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 390
    :goto_4
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$700(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)V

    .line 391
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$800(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/app/orsozoxi/Youtube/Adapters/PlaylistUltimateRecyclerViewAdapter;->notifyDataSetChanged()V

    .line 393
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_5

    .line 395
    :cond_7
    invoke-virtual {v7}, Lcom/app/orsozoxi/Youtube/Beans/GetPlaylistItemsResponse;->getItems()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_8

    .line 397
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_5

    .line 399
    :cond_8
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    const v3, 0x7f12019e

    invoke-static {v2, v3}, Lcom/app/orsozoxi/Others/Util;->showToast(Landroid/app/Activity;I)V

    .line 400
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 403
    :goto_5
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    .line 405
    iget-object v2, v1, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v2}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 407
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_6
    return-void
.end method

.method private getStatusServiceRequest()Ljava/io/InputStream;
    .locals 3

    .line 234
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "URL="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$200(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "val"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    iget-object v1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$200(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 236
    new-instance v1, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v1}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    const/16 v2, 0x7530

    .line 240
    invoke-static {v1, v2}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 244
    invoke-static {v1, v2}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 246
    new-instance v2, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v2, v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    const/4 v1, 0x0

    .line 248
    :try_start_0
    invoke-virtual {v2, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    .line 249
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

    .line 256
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 257
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 253
    invoke-virtual {v0}, Lorg/apache/http/client/ClientProtocolException;->printStackTrace()V

    .line 254
    iget-object v0, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    invoke-static {v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->access$000(Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Ljava/io/InputStream;
    .locals 0

    .line 204
    invoke-direct {p0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->getStatusServiceRequest()Ljava/io/InputStream;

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

    .line 194
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->doInBackground([Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/io/InputStream;)V
    .locals 1

    .line 209
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->getStatusResponse(Ljava/io/InputStream;)V

    .line 210
    iget-object p1, p0, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->this$0:Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;

    const v0, 0x7f09037d

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity;->findViewById(I)Landroid/view/View;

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

    .line 194
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->onPostExecute(Ljava/io/InputStream;)V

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

    .line 194
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/Youtube/PlayListItemsActivity$GetRecordStateAsyncTask;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 0

    return-void
.end method
