package com.app.orsozoxi.Others;

import android.app.Application;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import com.app.orsozoxi.Alarm.Alarm$$ExternalSyntheticApiModelOutline0;
import com.huawei.hms.push.constant.RemoteMessageConst;

/* JADX INFO: compiled from: SubINotificationFactory.java */
/* JADX INFO: loaded from: classes3.dex */
class NotificationUtils {
    public static final String NOTIFY_CHANNEL_ID_PLAY = "music_notify_channel_id_play";

    NotificationUtils() {
    }

    public static void addChannel(Application application, String str, NotificationCompat.Builder builder) {
        if (Build.VERSION.SDK_INT < 26) {
            return;
        }
        createNotificationChannel(application, str, builder);
    }

    private static void createNotificationChannel(Application application, String str, NotificationCompat.Builder builder) {
        NotificationChannel notificationChannelM = Alarm$$ExternalSyntheticApiModelOutline0.m(str, "Play", 3);
        notificationChannelM.enableVibration(false);
        notificationChannelM.setSound(null, null);
        NotificationManager notificationManager = (NotificationManager) application.getSystemService(RemoteMessageConst.NOTIFICATION);
        if (notificationManager != null) {
            notificationManager.createNotificationChannel(notificationChannelM);
        }
        builder.setGroup(str);
        builder.setChannelId(str);
    }
}
