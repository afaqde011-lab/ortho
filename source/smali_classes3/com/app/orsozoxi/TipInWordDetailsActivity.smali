.class public Lcom/app/orsozoxi/TipInWordDetailsActivity;
.super Lcom/app/orsozoxi/BaseActivity;
.source "TipInWordDetailsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ldm/audiostreamer/CurrentSessionCallback;
.implements Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;


# instance fields
.field private final CONTEXT_MENU_ID:I

.field private audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

.field backPressed:Z

.field private btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

.field private category:Ljava/lang/String;

.field private content:Landroid/view/View;

.field private currentSong:Ldm/audiostreamer/MediaMetaData;

.field desc:Ljava/lang/String;

.field feedburner:Landroid/widget/TextView;

.field private gestureDetector:Landroid/view/GestureDetector;

.field gui:Ljava/lang/String;

.field private isWhite:Z

.field link:Landroid/widget/TextView;

.field link2:Ljava/lang/String;

.field private mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

.field private menuDateView:Lcom/app/orsozoxi/Views/MenuDateView;

.field private pgPlayPauseLayout:Landroid/widget/RelativeLayout;

.field pubDate:Landroid/widget/TextView;

.field pubda:Ljava/lang/String;

.field streamingManager:Ldm/audiostreamer/AudioStreamingManager;

.field private time_progress_slide:Landroid/widget/TextView;

.field private time_total_slide:Landroid/widget/TextView;

.field tit:Ljava/lang/String;

.field title:Landroid/widget/TextView;

.field url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 69
    invoke-direct {p0}, Lcom/app/orsozoxi/BaseActivity;-><init>()V

    .line 71
    const-string v0, ""

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->tit:Ljava/lang/String;

    .line 72
    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubda:Ljava/lang/String;

    .line 74
    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->gui:Ljava/lang/String;

    .line 75
    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->url:Ljava/lang/String;

    .line 76
    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link2:Ljava/lang/String;

    const/4 v1, 0x1

    .line 86
    iput v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->CONTEXT_MENU_ID:I

    .line 87
    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    const/4 v0, 0x0

    .line 89
    iput-boolean v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->isWhite:Z

    .line 362
    iput-boolean v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->backPressed:Z

    return-void
.end method

.method static synthetic access$000(Lcom/app/orsozoxi/TipInWordDetailsActivity;)Lcom/github/clans/fab/FloatingActionMenu;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    return-object p0
.end method

.method private getNotificationPendingIntent()Landroid/app/PendingIntent;
    .locals 3

    .line 427
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/app/orsozoxi/TipInWordDetailsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 428
    const-string v1, "openplayer"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 429
    const-string/jumbo v1, "title"

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 430
    const-string v1, "pubDate"

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubda:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 431
    const-string v1, "feedburner"

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 432
    const-string v1, "guid"

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->gui:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 433
    const-string v1, "linkk"

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 434
    const-string v1, "category"

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 435
    const-string/jumbo v1, "url"

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->url:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x10008000

    .line 437
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v1, 0x0

    const/high16 v2, 0x14000000

    .line 443
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private initFloating()V
    .locals 2

    const v0, 0x7f0902a6

    .line 318
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/github/clans/fab/FloatingActionMenu;

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x0

    .line 319
    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setIconAnimated(Z)V

    .line 320
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setClosedOnTouchOutside(Z)V

    .line 321
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    new-instance v1, Lcom/app/orsozoxi/TipInWordDetailsActivity$4;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity$4;-><init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;)V

    invoke-virtual {v0, v1}, Lcom/github/clans/fab/FloatingActionMenu;->setOnMenuButtonClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09019d

    .line 329
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901a6

    .line 331
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initPlayer()V
    .locals 7

    const v0, 0x7f0900ca

    .line 374
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/app/orsozoxi/TipInWordDetailsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 380
    invoke-static {p0}, Ldm/audiostreamer/AudioStreamingManager;->getInstance(Landroid/content/Context;)Ldm/audiostreamer/AudioStreamingManager;

    move-result-object v0

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    const/4 v1, 0x0

    .line 381
    invoke-virtual {v0, v1}, Ldm/audiostreamer/AudioStreamingManager;->setPlayMultiple(Z)V

    .line 382
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ldm/audiostreamer/AudioStreamingManager;->setShowPlayerNotification(Z)V

    .line 383
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-direct {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getNotificationPendingIntent()Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldm/audiostreamer/AudioStreamingManager;->setPendingIntentAct(Landroid/app/PendingIntent;)V

    .line 384
    new-instance v0, Ldm/audiostreamer/MediaMetaData;

    invoke-direct {v0}, Ldm/audiostreamer/MediaMetaData;-><init>()V

    iput-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    .line 385
    const-string v2, "0"

    invoke-virtual {v0, v2}, Ldm/audiostreamer/MediaMetaData;->setMediaId(Ljava/lang/String;)V

    .line 386
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    const-string v2, "https://"

    const-string v3, "http://"

    if-eqz v0, :cond_0

    .line 387
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ldm/audiostreamer/MediaMetaData;->setMediaUrl(Ljava/lang/String;)V

    .line 389
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ldm/audiostreamer/MediaMetaData;->setMediaTitle(Ljava/lang/String;)V

    .line 390
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getDurationInMilliseconds()I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    int-to-long v4, v0

    .line 391
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ldm/audiostreamer/MediaMetaData;->setMediaDuration(Ljava/lang/String;)V

    .line 392
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    iget-object v6, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ldm/audiostreamer/MediaMetaData;->setMediaComposer(Ljava/lang/String;)V

    .line 393
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    iget-object v6, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ldm/audiostreamer/MediaMetaData;->setMediaArtist(Ljava/lang/String;)V

    .line 394
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    iget-object v6, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->gui:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ldm/audiostreamer/MediaMetaData;->setMediaArt(Ljava/lang/String;)V

    .line 396
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    invoke-virtual {v0}, Ldm/audiostreamer/MediaMetaData;->getMediaUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    .line 397
    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    invoke-virtual {v0}, Ldm/audiostreamer/MediaMetaData;->getMediaUrl()Ljava/lang/String;

    move-result-object v0

    iget-object v6, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    invoke-virtual {v6, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 399
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 400
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/PlayPauseView;->Play()V

    goto :goto_0

    .line 402
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/PlayPauseView;->Pause()V

    goto :goto_0

    .line 407
    :cond_2
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->onPause()V

    .line 408
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/PlayPauseView;->Pause()V

    .line 411
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SliderAudio;->setValue(I)V

    .line 412
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SliderAudio;->setMin(I)V

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "progress audioPg max"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    long-to-int v2, v4

    mul-int/lit16 v2, v2, 0x3e8

    invoke-virtual {v0, v2}, Lcom/app/orsozoxi/Others/SliderAudio;->setMax(I)V

    .line 415
    invoke-direct {p0, v1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->setPGTime(I)V

    .line 416
    invoke-direct {p0, v4, v5}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->setMaxTime(J)V

    .line 417
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    invoke-virtual {v0, p0}, Lcom/app/orsozoxi/Others/SliderAudio;->setOnValueChangedListener(Lcom/app/orsozoxi/Others/SliderAudio$OnValueChangedListener;)V

    return-void
.end method

.method private playPauseEvent(Landroid/view/View;)V
    .locals 4

    .line 477
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    invoke-virtual {v0}, Ldm/audiostreamer/MediaMetaData;->getMediaUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 487
    :cond_0
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    invoke-virtual {v0}, Ldm/audiostreamer/MediaMetaData;->getMediaUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    .line 488
    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->getCurrentAudio()Ldm/audiostreamer/MediaMetaData;

    move-result-object v0

    invoke-virtual {v0}, Ldm/audiostreamer/MediaMetaData;->getMediaUrl()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    const-string v2, "http://"

    const-string v3, "https://"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 490
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 491
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->onPause()V

    .line 492
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->Pause()V

    return-void

    .line 494
    :cond_1
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    invoke-virtual {v0, v1}, Ldm/audiostreamer/AudioStreamingManager;->onPlay(Ldm/audiostreamer/MediaMetaData;)V

    .line 495
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->Play()V

    return-void

    .line 499
    :cond_2
    invoke-direct {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->playSong()V

    return-void

    .line 479
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 480
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->onPause()V

    .line 481
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->Pause()V

    return-void

    .line 483
    :cond_4
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    invoke-virtual {v0, v1}, Ldm/audiostreamer/AudioStreamingManager;->onPlay(Ldm/audiostreamer/MediaMetaData;)V

    .line 484
    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->Play()V

    return-void
.end method

.method private playSong()V
    .locals 2

    .line 504
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    if-eqz v0, :cond_0

    .line 505
    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->onStop()V

    .line 506
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->clearList()V

    .line 508
    invoke-direct {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->initPlayer()V

    .line 509
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    invoke-virtual {v0, v1}, Ldm/audiostreamer/AudioStreamingManager;->onPlay(Ldm/audiostreamer/MediaMetaData;)V

    .line 510
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {v0}, Lcom/app/orsozoxi/Others/PlayPauseView;->Play()V

    :cond_0
    return-void
.end method

.method private setMaxTime(J)V
    .locals 0

    .line 467
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1

    invoke-static {p1, p2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p1

    .line 469
    iget-object p2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_total_slide:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 471
    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    return-void
.end method

.method private setPGTime(I)V
    .locals 6

    .line 612
    :try_start_0
    const-string v0, "00.00"

    .line 613
    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    if-eqz v1, :cond_0

    int-to-long v2, p1

    invoke-virtual {v1}, Ldm/audiostreamer/MediaMetaData;->getMediaDuration()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-eqz v1, :cond_0

    .line 614
    div-int/lit16 v0, p1, 0x3e8

    int-to-long v0, v0

    invoke-static {v0, v1}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v0

    .line 616
    :cond_0
    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_progress_slide:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 617
    const-string v0, "progress linePG"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 619
    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public currentSeekBarPosition(I)V
    .locals 2

    .line 593
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "progress"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    invoke-virtual {v0, p1}, Lcom/app/orsozoxi/Others/SliderAudio;->setValue(I)V

    .line 595
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->setPGTime(I)V

    return-void
.end method

.method public getDurationInMilliseconds()I
    .locals 4

    .line 454
    :try_start_0
    new-instance v0, Lwseemann/media/FFmpegMediaMetadataRetriever;

    invoke-direct {v0}, Lwseemann/media/FFmpegMediaMetadataRetriever;-><init>()V

    .line 455
    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    const-string v2, "https://"

    const-string v3, "http://"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lwseemann/media/FFmpegMediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 456
    const-string v1, "duration"

    invoke-virtual {v0, v1}, Lwseemann/media/FFmpegMediaMetadataRetriever;->extractMetadata(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 457
    invoke-virtual {v0}, Lwseemann/media/FFmpegMediaMetadataRetriever;->release()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$initPlayer$0$com-app-orsozoxi-TipInWordDetailsActivity(Landroid/view/View;)V
    .locals 1

    .line 375
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    if-eqz v0, :cond_0

    .line 376
    invoke-direct {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->playPauseEvent(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 339
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09019d

    const/4 v1, 0x0

    const-string v2, "\n"

    if-eq p1, v0, :cond_1

    const v0, 0x7f0901a6

    if-eq p1, v0, :cond_0

    return-void

    .line 354
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 355
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->shareText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 342
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->mHomeFloatingActionMenu:Lcom/github/clans/fab/FloatingActionMenu;

    invoke-virtual {p1, v1}, Lcom/github/clans/fab/FloatingActionMenu;->toggle(Z)V

    .line 344
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 345
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/app/orsozoxi/app;->copyText(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 93
    const-string v0, "-"

    const-string v1, "EEE, dd MMM yyyy"

    const-string v2, "<<------------- Before SetAdapter11-------------->>"

    const-string v3, "BEFORE"

    invoke-super {p0, p1}, Lcom/app/orsozoxi/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c002b

    .line 94
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->setContentView(I)V

    .line 96
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    new-instance v4, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;

    const/4 v5, 0x1

    invoke-direct {v4, p0, v5}, Lcom/app/orsozoxi/TipInWordDetailsActivity$1;-><init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;Z)V

    invoke-virtual {p1, p0, v4}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 115
    :try_start_0
    const-string p1, "<<------------- Before SetAdapter-------------->>"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f090499

    .line 120
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    const p1, 0x7f09013a

    .line 123
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubDate:Landroid/widget/TextView;

    .line 125
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f090121

    .line 126
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    const p1, 0x7f09001d

    .line 128
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link:Landroid/widget/TextView;

    const p1, 0x7f090369

    .line 130
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pgPlayPauseLayout:Landroid/widget/RelativeLayout;

    const p1, 0x7f0900ca

    .line 131
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Others/PlayPauseView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    const p1, 0x7f090401

    .line 132
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_progress_slide:Landroid/widget/TextView;

    const p1, 0x7f090077

    .line 133
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/app/orsozoxi/Others/SliderAudio;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    const p1, 0x7f090402

    .line 134
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_total_slide:Landroid/widget/TextView;

    .line 136
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v4, 0x80

    invoke-virtual {p1, v4}, Landroid/view/Window;->addFlags(I)V

    .line 137
    new-instance p1, Lcom/app/orsozoxi/Others/checksim;

    invoke-direct {p1}, Lcom/app/orsozoxi/Others/checksim;-><init>()V

    .line 139
    new-instance v4, Lcom/app/orsozoxi/Others/SavePrefs;

    const-class v6, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;

    invoke-direct {v4, p0, v6}, Lcom/app/orsozoxi/Others/SavePrefs;-><init>(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 140
    invoke-virtual {v4}, Lcom/app/orsozoxi/Others/SavePrefs;->load()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v6, -0x100

    .line 141
    const-string v7, "#FF6600"

    const-string v8, "#ffffff"

    const v9, 0x7f080091

    const/4 v10, -0x1

    if-eqz v4, :cond_1

    .line 143
    :try_start_1
    invoke-virtual {v4}, Lcom/app/orsozoxi/Beans/WhiteBackgroundActivition;->isWhiteBackground()Z

    move-result v4

    if-nez v4, :cond_0

    .line 145
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 146
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 147
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 148
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 149
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_progress_slide:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_total_slide:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 156
    :cond_0
    iput-boolean v5, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->isWhite:Z

    .line 157
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 158
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 159
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 160
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 161
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_progress_slide:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 162
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_total_slide:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 167
    :cond_1
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 168
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 171
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_progress_slide:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 173
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_total_slide:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 176
    :goto_0
    invoke-direct {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->initFloating()V

    const v4, 0x7f0900d4

    .line 178
    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 179
    new-instance v5, Lcom/navdrawer/SimpleSideDrawer;

    invoke-direct {v5, p0}, Lcom/navdrawer/SimpleSideDrawer;-><init>(Landroid/app/Activity;)V

    const v6, 0x7f0c00bd

    .line 180
    invoke-virtual {v5, v6}, Lcom/navdrawer/SimpleSideDrawer;->setLeftBehindContentView(I)Landroid/view/View;

    const/4 v6, 0x0

    .line 181
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 182
    invoke-static {p0}, Lcom/app/orsozoxi/Slider;->prepareListData(Landroid/app/Activity;)V

    const v7, 0x7f090245

    .line 183
    invoke-virtual {p0, v7}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ExpandableListView;

    .line 184
    new-instance v8, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;

    sget-object v9, Lcom/app/orsozoxi/Slider;->listDataHeader:Ljava/util/List;

    sget-object v10, Lcom/app/orsozoxi/Slider;->listDataChild:Ljava/util/HashMap;

    invoke-direct {v8, p0, p0, v9, v10}, Lcom/app/orsozoxi/Adapters/ExpandableListAdapter;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/util/List;Ljava/util/HashMap;)V

    .line 186
    invoke-virtual {v7, v8}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 187
    new-instance v7, Lcom/app/orsozoxi/TipInWordDetailsActivity$2;

    invoke-direct {v7, p0, v5}, Lcom/app/orsozoxi/TipInWordDetailsActivity$2;-><init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;Lcom/navdrawer/SimpleSideDrawer;)V

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 197
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const/high16 v7, 0x40a00000    # 5.0f

    add-float/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 198
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 199
    iget-object v4, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/app/orsozoxi/Others/checksim;->checkfontsize(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 200
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    invoke-virtual {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 203
    const-string v2, "<<------------- Before SetAdapter111-------------->>"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    const-string/jumbo v2, "title"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->tit:Ljava/lang/String;

    .line 205
    const-string v2, "pubDate"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubda:Ljava/lang/String;

    .line 206
    const-string v2, "feedburner"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->desc:Ljava/lang/String;

    .line 207
    const-string v2, "guid"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->gui:Ljava/lang/String;

    .line 208
    const-string/jumbo v2, "url"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->url:Ljava/lang/String;

    .line 209
    const-string v2, "linkk"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link2:Ljava/lang/String;

    .line 210
    const-string v2, "category"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    const p1, 0x7f0904be

    .line 212
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v2, 0x7f12048e

    .line 213
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 214
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    const-string p1, "<<------------- Before SetAdapter1111-------------->>"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->title:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->tit:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link2:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->link:Landroid/widget/TextView;

    new-instance v2, Lcom/app/orsozoxi/TipInWordDetailsActivity$3;

    invoke-direct {v2, p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity$3;-><init>(Lcom/app/orsozoxi/TipInWordDetailsActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubda:Ljava/lang/String;

    const/16 v2, 0x10

    invoke-virtual {p1, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 238
    :try_start_2
    new-instance v2, Ljava/text/SimpleDateFormat;

    invoke-direct {v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 239
    invoke-virtual {v2, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    .line 241
    new-instance v4, Ljava/text/SimpleDateFormat;

    new-instance v5, Ljava/util/Locale;

    const-string v7, "ar"

    invoke-direct {v5, v7}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v1, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 242
    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 244
    :catch_0
    :try_start_3
    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pubDate:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    :goto_1
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    const-string v1, "null"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    .line 248
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 250
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v6

    iput-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    .line 252
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->feedburner:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->category:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    const-string p1, "<<------------- Before SetAdapter1-------------->>"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f0901e8

    .line 266
    invoke-virtual {p0, p1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 267
    invoke-static {p0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->gui:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/squareup/picasso/RequestCreator;->fit()Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    const v1, 0x7f080388

    invoke-virtual {v0, v1}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    .line 271
    :catch_1
    const-string p1, "<<------------- Before SetAdapter2-------------->>"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    const-string p1, "Error"

    const-string v0, "Loading exception"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    :goto_2
    invoke-direct {p0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->initPlayer()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 535
    :try_start_0
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    if-eqz v0, :cond_0

    .line 538
    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->unSubscribeCallBack()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 541
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 543
    :cond_0
    :goto_0
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onDestroy()V

    return-void
.end method

.method public onStart()V
    .locals 1

    .line 516
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStart()V

    .line 517
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    if-eqz v0, :cond_0

    .line 518
    invoke-virtual {v0, p0}, Ldm/audiostreamer/AudioStreamingManager;->subscribesCallBack(Ldm/audiostreamer/CurrentSessionCallback;)V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 524
    invoke-super {p0}, Lcom/app/orsozoxi/BaseActivity;->onStop()V

    .line 525
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    if-eqz v0, :cond_0

    .line 528
    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->unSubscribeCallBack()V

    :cond_0
    return-void
.end method

.method public onValueChanged(I)V
    .locals 3

    .line 625
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ldm/audiostreamer/AudioStreamingManager;->onSeekTo(J)V

    .line 626
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->streamingManager:Ldm/audiostreamer/AudioStreamingManager;

    invoke-virtual {v0}, Ldm/audiostreamer/AudioStreamingManager;->scheduleSeekBarUpdate()V

    .line 627
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "progress onValueChanged"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public playCurrent(ILdm/audiostreamer/MediaMetaData;)V
    .locals 0

    return-void
.end method

.method public playNext(ILdm/audiostreamer/MediaMetaData;)V
    .locals 0

    return-void
.end method

.method public playPrevious(ILdm/audiostreamer/MediaMetaData;)V
    .locals 0

    return-void
.end method

.method public playSongComplete()V
    .locals 2

    .line 586
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_progress_slide:Landroid/widget/TextView;

    const-string v1, "00.00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 587
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->time_total_slide:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 588
    iget-object v0, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/app/orsozoxi/Others/SliderAudio;->setValue(I)V

    return-void
.end method

.method public shareImage()V
    .locals 7

    const-string v0, ""

    .line 283
    iget-boolean v1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->isWhite:Z

    const v2, 0x7f0903d3

    if-nez v1, :cond_0

    .line 284
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v3, 0x7f080091

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 285
    :cond_0
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 286
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 285
    invoke-static {v1, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 288
    invoke-virtual {p0, v2}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 292
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/app/orsozoxi/Others/CommonUtilities;->getStoragePath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/Orsozoxi"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 293
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 294
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 295
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 296
    :cond_1
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".png"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 298
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 300
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x55

    invoke-virtual {v1, v3, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 301
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 302
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 304
    invoke-static {p0}, Landroidx/core/app/ShareCompat$IntentBuilder;->from(Landroid/app/Activity;)Landroidx/core/app/ShareCompat$IntentBuilder;

    move-result-object v0

    const v1, 0x7f1201c4

    .line 305
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/ShareCompat$IntentBuilder;->setText(Ljava/lang/CharSequence;)Landroidx/core/app/ShareCompat$IntentBuilder;

    move-result-object v0

    const v1, 0x7f120416

    .line 306
    invoke-virtual {p0, v1}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/ShareCompat$IntentBuilder;->setSubject(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;

    move-result-object v0

    .line 307
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/ShareCompat$IntentBuilder;->setStream(Landroid/net/Uri;)Landroidx/core/app/ShareCompat$IntentBuilder;

    move-result-object v0

    const-string v1, "image/jpeg"

    invoke-virtual {v0, v1}, Landroidx/core/app/ShareCompat$IntentBuilder;->setType(Ljava/lang/String;)Landroidx/core/app/ShareCompat$IntentBuilder;

    move-result-object v0

    .line 308
    invoke-virtual {v0}, Landroidx/core/app/ShareCompat$IntentBuilder;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.facebook.katana"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 310
    invoke-virtual {p0, v0}, Lcom/app/orsozoxi/TipInWordDetailsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public updatePlaybackState(I)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    const/4 v2, 0x4

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v1, 0x6

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 575
    :cond_0
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pgPlayPauseLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 576
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    if-eqz p1, :cond_4

    .line 577
    invoke-virtual {p1, v0}, Ldm/audiostreamer/MediaMetaData;->setPlayState(I)V

    return-void

    .line 550
    :cond_1
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pgPlayPauseLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 551
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->Play()V

    .line 552
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    if-eqz p1, :cond_4

    .line 553
    invoke-virtual {p1, v1}, Ldm/audiostreamer/MediaMetaData;->setPlayState(I)V

    return-void

    .line 557
    :cond_2
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pgPlayPauseLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 558
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->Pause()V

    .line 559
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    if-eqz p1, :cond_4

    .line 560
    invoke-virtual {p1, v1}, Ldm/audiostreamer/MediaMetaData;->setPlayState(I)V

    return-void

    .line 567
    :cond_3
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->pgPlayPauseLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 568
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->btn_play:Lcom/app/orsozoxi/Others/PlayPauseView;

    invoke-virtual {p1}, Lcom/app/orsozoxi/Others/PlayPauseView;->Pause()V

    .line 569
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->audioPg:Lcom/app/orsozoxi/Others/SliderAudio;

    invoke-virtual {p1, v0}, Lcom/app/orsozoxi/Others/SliderAudio;->setValue(I)V

    .line 570
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    if-eqz p1, :cond_4

    .line 571
    invoke-virtual {p1, v0}, Ldm/audiostreamer/MediaMetaData;->setPlayState(I)V

    :cond_4
    :goto_0
    return-void

    .line 564
    :cond_5
    iget-object p1, p0, Lcom/app/orsozoxi/TipInWordDetailsActivity;->currentSong:Ldm/audiostreamer/MediaMetaData;

    invoke-virtual {p1, v0}, Ldm/audiostreamer/MediaMetaData;->setPlayState(I)V

    return-void
.end method
