package com.app.orsozoxi.Radio;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.RemoteControlClient;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.telephony.PhoneStateListener;
import android.telephony.TelephonyManager;
import android.util.Log;
import android.widget.RemoteViews;
import androidx.core.app.NotificationCompat;
import androidx.core.internal.view.SupportMenu;
import com.app.orsozoxi.Alarm.Alarm$$ExternalSyntheticApiModelOutline0;
import com.app.orsozoxi.NewRadioActivity;
import com.app.orsozoxi.R;
import com.facebook.internal.AnalyticsEvents;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.ibm.icu.impl.locale.LanguageTag;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.HashMap;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.Callable;
import java.util.concurrent.TimeUnit;
import org.apache.http.HttpHeaders;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;

/* JADX INFO: loaded from: classes3.dex */
public class SongService extends Service implements AudioManager.OnAudioFocusChangeListener {
    public static final String NOTIFY_DELETE = "com.orsozoxi.audioplayer.delete";
    public static final String NOTIFY_OPEN_APP = "com.orsozoxi.audioplayer.openapp";
    public static final String NOTIFY_PAUSE = "com.orsozoxi.audioplayer.pause";
    public static final String NOTIFY_PLAY = "com.orsozoxi.audioplayer.play";
    private static boolean currentVersionSupportBigNotification = false;
    private static boolean currentVersionSupportLockScreenControls = false;
    private static Timer timer;
    AudioManager audioManager;
    Bitmap mDummyAlbumArt;
    private MediaPlayer mp;
    private ComponentName remoteComponentName;
    private RemoteControlClient remoteControlClient;
    String LOG_CLASS = "SongService";
    int NOTIFICATION_ID = 1111;
    private final Handler handler = new Handler() { // from class: com.app.orsozoxi.Radio.SongService.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
        }
    };

    @Override // android.media.AudioManager.OnAudioFocusChangeListener
    public void onAudioFocusChange(int i) {
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onCreate() {
        this.mp = new MediaPlayer();
        this.audioManager = (AudioManager) getSystemService("audio");
        currentVersionSupportBigNotification = UtilFunctions.currentVersionSupportBigNotification();
        currentVersionSupportLockScreenControls = UtilFunctions.currentVersionSupportLockScreenControls();
        timer = new Timer();
        this.mp.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: com.app.orsozoxi.Radio.SongService$$ExternalSyntheticLambda3
            @Override // android.media.MediaPlayer.OnCompletionListener
            public final void onCompletion(MediaPlayer mediaPlayer) {
                this.f$0.m7310lambda$onCreate$0$comapporsozoxiRadioSongService(mediaPlayer);
            }
        });
        super.onCreate();
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$com-app-orsozoxi-Radio-SongService, reason: not valid java name */
    /* synthetic */ void m7310lambda$onCreate$0$comapporsozoxiRadioSongService(MediaPlayer mediaPlayer) {
        Controls.nextControl(getApplicationContext());
    }

    private class MainTask extends TimerTask {
        private MainTask() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            SongService.this.handler.sendEmptyMessage(0);
        }
    }

    /* JADX WARN: Code duplicated, block: B:23:0x005c A[Catch: Exception -> 0x00a7, TryCatch #0 {Exception -> 0x00a7, blocks: (B:16:0x0033, B:18:0x0039, B:20:0x0043, B:22:0x004b, B:26:0x0070, B:28:0x007e, B:29:0x0081, B:23:0x005c, B:25:0x0064), top: B:34:0x0033 }] */
    /* JADX WARN: Code duplicated, block: B:25:0x0064 A[Catch: Exception -> 0x00a7, TryCatch #0 {Exception -> 0x00a7, blocks: (B:16:0x0033, B:18:0x0039, B:20:0x0043, B:22:0x004b, B:26:0x0070, B:28:0x007e, B:29:0x0081, B:23:0x005c, B:25:0x0064), top: B:34:0x0033 }] */
    /* JADX WARN: Code duplicated, block: B:28:0x007e A[Catch: Exception -> 0x00a7, TryCatch #0 {Exception -> 0x00a7, blocks: (B:16:0x0033, B:18:0x0039, B:20:0x0043, B:22:0x004b, B:26:0x0070, B:28:0x007e, B:29:0x0081, B:23:0x005c, B:25:0x0064), top: B:34:0x0033 }] */
    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (intent == null) {
            return 1;
        }
        if ("STOP_ACTION".equals(intent.getAction())) {
            stopForeground(true);
            stopSelf();
            return 2;
        }
        if (intent.getAction() != null && intent.getAction().equals("STOP_ACTION")) {
            stopForeground(true);
            stopSelf();
            return 2;
        }
        if (intent != null) {
            try {
                if (intent.getExtras() != null && intent.getExtras().containsKey("quality")) {
                    if (PlayerConstants.SONGS_LIST.size() <= 0) {
                        PlayerConstants.SONGS_LIST = UtilFunctions.listOfSongs(getApplicationContext(), intent.getIntExtra("quality", 64));
                    }
                } else if (PlayerConstants.SONGS_LIST.size() <= 0) {
                    PlayerConstants.SONGS_LIST = UtilFunctions.listOfSongs(getApplicationContext(), 24);
                }
                MediaItem mediaItem = PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER);
                if (currentVersionSupportLockScreenControls) {
                    RegisterRemoteClient();
                }
                playSong(mediaItem.getPath(), mediaItem);
                newNotification();
                getRadioDetails();
                PlayerConstants.SONG_CHANGE_HANDLER = new Handler(new Handler.Callback() { // from class: com.app.orsozoxi.Radio.SongService.2
                    @Override // android.os.Handler.Callback
                    public boolean handleMessage(Message message) {
                        MediaItem mediaItem2 = PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER);
                        String path = mediaItem2.getPath();
                        SongService.this.newNotification();
                        try {
                            SongService.this.playSong(path, mediaItem2);
                            return false;
                        } catch (Exception e) {
                            e.printStackTrace();
                            return false;
                        }
                    }
                });
                PlayerConstants.PLAY_PAUSE_HANDLER = new Handler(new Handler.Callback() { // from class: com.app.orsozoxi.Radio.SongService.3
                    @Override // android.os.Handler.Callback
                    public boolean handleMessage(Message message) {
                        String str = (String) message.obj;
                        if (SongService.this.mp == null) {
                            return false;
                        }
                        if (str.equalsIgnoreCase(SongService.this.getResources().getString(R.string.play))) {
                            PlayerConstants.SONG_PAUSED = false;
                            if (SongService.currentVersionSupportLockScreenControls) {
                                SongService.this.remoteControlClient.setPlaybackState(3);
                            }
                            SongService.this.mp.start();
                        } else if (str.equalsIgnoreCase(SongService.this.getResources().getString(R.string.pause))) {
                            PlayerConstants.SONG_PAUSED = true;
                            if (SongService.currentVersionSupportLockScreenControls) {
                                SongService.this.remoteControlClient.setPlaybackState(2);
                            }
                            SongService.this.mp.pause();
                        }
                        SongService.this.newNotification();
                        try {
                            new NewRadioActivity().changeButton();
                            AudioPlayerActivity.changeButton();
                            AudioPlayerActivity.changeButton();
                        } catch (Exception unused) {
                        }
                        Log.d("TAG", "TAG Pressed: " + str);
                        return false;
                    }
                });
            } catch (Exception e) {
                e.printStackTrace();
            }
        } else {
            if (PlayerConstants.SONGS_LIST.size() <= 0) {
                PlayerConstants.SONGS_LIST = UtilFunctions.listOfSongs(getApplicationContext(), 24);
            }
            MediaItem mediaItem2 = PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER);
            if (currentVersionSupportLockScreenControls) {
                RegisterRemoteClient();
            }
            playSong(mediaItem2.getPath(), mediaItem2);
            newNotification();
            getRadioDetails();
            PlayerConstants.SONG_CHANGE_HANDLER = new Handler(new Handler.Callback() { // from class: com.app.orsozoxi.Radio.SongService.2
                @Override // android.os.Handler.Callback
                public boolean handleMessage(Message message) {
                    MediaItem mediaItem3 = PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER);
                    String path = mediaItem3.getPath();
                    SongService.this.newNotification();
                    try {
                        SongService.this.playSong(path, mediaItem3);
                        return false;
                    } catch (Exception e2) {
                        e2.printStackTrace();
                        return false;
                    }
                }
            });
            PlayerConstants.PLAY_PAUSE_HANDLER = new Handler(new Handler.Callback() { // from class: com.app.orsozoxi.Radio.SongService.3
                @Override // android.os.Handler.Callback
                public boolean handleMessage(Message message) {
                    String str = (String) message.obj;
                    if (SongService.this.mp == null) {
                        return false;
                    }
                    if (str.equalsIgnoreCase(SongService.this.getResources().getString(R.string.play))) {
                        PlayerConstants.SONG_PAUSED = false;
                        if (SongService.currentVersionSupportLockScreenControls) {
                            SongService.this.remoteControlClient.setPlaybackState(3);
                        }
                        SongService.this.mp.start();
                    } else if (str.equalsIgnoreCase(SongService.this.getResources().getString(R.string.pause))) {
                        PlayerConstants.SONG_PAUSED = true;
                        if (SongService.currentVersionSupportLockScreenControls) {
                            SongService.this.remoteControlClient.setPlaybackState(2);
                        }
                        SongService.this.mp.pause();
                    }
                    SongService.this.newNotification();
                    try {
                        new NewRadioActivity().changeButton();
                        AudioPlayerActivity.changeButton();
                        AudioPlayerActivity.changeButton();
                    } catch (Exception unused) {
                    }
                    Log.d("TAG", "TAG Pressed: " + str);
                    return false;
                }
            });
        }
        return 1;
    }

    private String getRadioDetails() {
        Observable.fromCallable(new Callable() { // from class: com.app.orsozoxi.Radio.SongService$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return SongService.lambda$getRadioDetails$1();
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.app.orsozoxi.Radio.SongService$$ExternalSyntheticLambda1
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) throws Exception {
                this.f$0.m7309lambda$getRadioDetails$3$comapporsozoxiRadioSongService((String) obj);
            }
        });
        return "";
    }

    static /* synthetic */ String lambda$getRadioDetails$1() throws Exception {
        try {
            Document document = Jsoup.parse(new URL(PlayerConstants.radioUrlGetInfo).openStream(), "UTF-8", PlayerConstants.radioUrlGetInfo);
            for (int i = 0; i < document.getAllElements().size(); i++) {
                System.out.println("Song Title: " + document.getElementsByIndexEquals(i).text());
                if (document.getElementsByIndexEquals(i).text().toString().startsWith("Currently playing:")) {
                    return document.getElementsByIndexEquals(i).text().toString().replace("Currently playing:", "").replace(AnalyticsEvents.PARAMETER_DIALOG_OUTCOME_VALUE_UNKNOWN, "").replaceAll(LanguageTag.SEP, "");
                }
            }
            return "";
        } catch (MalformedURLException e) {
            e.printStackTrace();
            return "Executed";
        } catch (IOException e2) {
            e2.printStackTrace();
            return "Executed";
        }
    }

    /* JADX INFO: renamed from: lambda$getRadioDetails$3$com-app-orsozoxi-Radio-SongService, reason: not valid java name */
    /* synthetic */ void m7309lambda$getRadioDetails$3$comapporsozoxiRadioSongService(String str) throws Exception {
        System.out.println("Song Current: " + str);
        PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER).setAlbum(str);
        if (PlayerConstants.SONG_PAUSED) {
            return;
        }
        newNotification();
        if (currentVersionSupportLockScreenControls) {
            UpdateMetadata(PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER));
            this.remoteControlClient.setPlaybackState(3);
        }
        Observable.timer(45L, TimeUnit.SECONDS).map(new Function() { // from class: com.app.orsozoxi.Radio.SongService$$ExternalSyntheticLambda2
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                return this.f$0.m7308lambda$getRadioDetails$2$comapporsozoxiRadioSongService((Long) obj);
            }
        }).observeOn(AndroidSchedulers.mainThread()).subscribe();
    }

    /* JADX INFO: renamed from: lambda$getRadioDetails$2$com-app-orsozoxi-Radio-SongService, reason: not valid java name */
    /* synthetic */ String m7308lambda$getRadioDetails$2$comapporsozoxiRadioSongService(Long l) throws Exception {
        return getRadioDetails();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void newNotification() {
        String title = PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER).getTitle();
        String album = PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER).getAlbum();
        RemoteViews remoteViews = new RemoteViews(getApplicationContext().getPackageName(), R.layout.custom_notification);
        RemoteViews remoteViews2 = new RemoteViews(getApplicationContext().getPackageName(), R.layout.big_notification);
        NotificationManager notificationManager = (NotificationManager) getSystemService(RemoteMessageConst.NOTIFICATION);
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel notificationChannelM = Alarm$$ExternalSyntheticApiModelOutline0.m("orso_id_01", "My Notifications", 2);
            notificationChannelM.setDescription("Channel");
            notificationChannelM.enableLights(true);
            notificationChannelM.setLightColor(SupportMenu.CATEGORY_MASK);
            notificationChannelM.setVibrationPattern(new long[]{0});
            notificationChannelM.enableVibration(false);
            notificationChannelM.setSound(null, null);
            notificationManager.createNotificationChannel(notificationChannelM);
        }
        NotificationCompat.Builder builder = new NotificationCompat.Builder(this, "orso_id_01");
        builder.setVibrate(new long[]{0});
        builder.setSmallIcon(R.drawable.radioooo).setContentTitle(title).build();
        setListeners(remoteViews);
        setListeners(remoteViews2);
        Notification notificationBuild = builder.build();
        notificationBuild.contentView = remoteViews;
        if (currentVersionSupportBigNotification) {
            notificationBuild.bigContentView = remoteViews2;
        }
        try {
            PlayerConstants.SONGS_LIST.get(PlayerConstants.SONG_NUMBER).getAlbumId();
            notificationBuild.contentView.setImageViewResource(R.id.imageViewAlbumArt, R.drawable.radioooo);
            if (currentVersionSupportBigNotification) {
                notificationBuild.bigContentView.setImageViewResource(R.id.imageViewAlbumArt, R.drawable.radioooo);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        if (PlayerConstants.SONG_PAUSED) {
            notificationBuild.contentView.setViewVisibility(R.id.btnPause, 8);
            notificationBuild.contentView.setViewVisibility(R.id.btnPlay, 0);
            if (currentVersionSupportBigNotification) {
                notificationBuild.bigContentView.setViewVisibility(R.id.btnPause, 8);
                notificationBuild.bigContentView.setViewVisibility(R.id.btnPlay, 0);
            }
        } else {
            notificationBuild.contentView.setViewVisibility(R.id.btnPause, 0);
            notificationBuild.contentView.setViewVisibility(R.id.btnPlay, 8);
            if (currentVersionSupportBigNotification) {
                notificationBuild.bigContentView.setViewVisibility(R.id.btnPause, 0);
                notificationBuild.bigContentView.setViewVisibility(R.id.btnPlay, 8);
            }
        }
        notificationBuild.contentView.setTextViewText(R.id.textSongName, title);
        notificationBuild.contentView.setTextViewText(R.id.textAlbumName, album);
        if (currentVersionSupportBigNotification) {
            notificationBuild.bigContentView.setTextViewText(R.id.textSongName, title);
            notificationBuild.bigContentView.setTextViewText(R.id.textAlbumName, album);
        }
        notificationManager.notify(this.NOTIFICATION_ID, notificationBuild);
        startForeground(this.NOTIFICATION_ID, notificationBuild);
    }

    public void setListeners(RemoteViews remoteViews) {
        Intent intent = new Intent(NOTIFY_DELETE);
        intent.setClass(this, NotificationBroadcast.class);
        Intent intent2 = new Intent(NOTIFY_PAUSE);
        intent2.setClass(this, NotificationBroadcast.class);
        Intent intent3 = new Intent(NOTIFY_PLAY);
        intent3.setClass(this, NotificationBroadcast.class);
        Intent intent4 = new Intent(NOTIFY_OPEN_APP);
        intent4.setClass(this, NotificationBroadcast.class);
        remoteViews.setOnClickPendingIntent(R.id.btnDelete, PendingIntent.getBroadcast(getApplicationContext(), 0, intent, 201326592));
        remoteViews.setOnClickPendingIntent(R.id.btnPause, PendingIntent.getBroadcast(getApplicationContext(), 0, intent2, 201326592));
        remoteViews.setOnClickPendingIntent(R.id.btnPlay, PendingIntent.getBroadcast(getApplicationContext(), 0, intent3, 201326592));
        remoteViews.setOnClickPendingIntent(R.id.imageViewAlbumArt, PendingIntent.getBroadcast(getApplicationContext(), 0, intent4, 201326592));
    }

    @Override // android.app.Service
    public void onDestroy() {
        MediaPlayer mediaPlayer = this.mp;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
            this.mp = null;
        }
        stopForeground(true);
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playSong(final String str, final MediaItem mediaItem) {
        try {
            if (currentVersionSupportLockScreenControls) {
                UpdateMetadata(mediaItem);
                this.remoteControlClient.setPlaybackState(3);
            }
            MediaPlayer mediaPlayer = this.mp;
            if (mediaPlayer == null) {
                this.mp = new MediaPlayer();
            } else {
                mediaPlayer.reset();
            }
            this.mp.setAudioStreamType(3);
            HashMap map = new HashMap();
            map.put("Content-Type", "audio/mp3");
            map.put(HttpHeaders.ACCEPT_RANGES, "bytes");
            map.put("Status", "206");
            map.put("Cache-control", "no-cache");
            this.mp.setDataSource(getApplicationContext(), Uri.parse(str), map);
            NewRadioActivity.startProgress();
            this.mp.prepareAsync();
            this.mp.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.app.orsozoxi.Radio.SongService.4
                @Override // android.media.MediaPlayer.OnPreparedListener
                public void onPrepared(MediaPlayer mediaPlayer2) {
                    mediaPlayer2.start();
                    NewRadioActivity.dismissProgress();
                }
            });
            this.mp.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: com.app.orsozoxi.Radio.SongService.5
                @Override // android.media.MediaPlayer.OnErrorListener
                public boolean onError(MediaPlayer mediaPlayer2, int i, int i2) {
                    if (i == 100 || i == 1) {
                        mediaPlayer2.reset();
                    }
                    SongService.this.playSong(str, mediaItem);
                    return true;
                }
            });
        } catch (IOException e) {
            e.printStackTrace();
        }
        TelephonyManager telephonyManager = (TelephonyManager) getSystemService("phone");
        if (Build.VERSION.SDK_INT >= 31) {
            return;
        }
        telephonyManager.listen(new PhoneStateListener() { // from class: com.app.orsozoxi.Radio.SongService.6
            @Override // android.telephony.PhoneStateListener
            public void onCallStateChanged(int i, String str2) {
                if (i == 1) {
                    SongService.this.stopSelf();
                }
            }
        }, 32);
    }

    private void RegisterRemoteClient() {
        ComponentName componentName = new ComponentName(getApplicationContext(), new NotificationBroadcast().ComponentName());
        this.remoteComponentName = componentName;
        try {
            if (this.remoteControlClient == null) {
                this.audioManager.registerMediaButtonEventReceiver(componentName);
                Intent intent = new Intent("android.intent.action.MEDIA_BUTTON");
                intent.setComponent(this.remoteComponentName);
                RemoteControlClient remoteControlClient = new RemoteControlClient(PendingIntent.getBroadcast(this, 0, intent, 67108864));
                this.remoteControlClient = remoteControlClient;
                this.audioManager.registerRemoteControlClient(remoteControlClient);
            }
            this.remoteControlClient.setTransportControlFlags(60);
        } catch (Exception unused) {
        }
    }

    private void UpdateMetadata(MediaItem mediaItem) {
        RemoteControlClient remoteControlClient = this.remoteControlClient;
        if (remoteControlClient == null) {
            return;
        }
        RemoteControlClient.MetadataEditor metadataEditorEditMetadata = remoteControlClient.editMetadata(true);
        metadataEditorEditMetadata.putString(1, mediaItem.getAlbum());
        metadataEditorEditMetadata.putString(2, mediaItem.getArtist());
        metadataEditorEditMetadata.putString(7, mediaItem.getTitle());
        this.mDummyAlbumArt = null;
        this.mDummyAlbumArt = BitmapFactory.decodeResource(getResources(), R.drawable.default_album_art);
        metadataEditorEditMetadata.putBitmap(100, this.mDummyAlbumArt);
        metadataEditorEditMetadata.apply();
        this.audioManager.requestAudioFocus(this, 3, 1);
    }
}
