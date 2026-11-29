package it.orsozoxi.android.orsonotes.utils.notifications;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import com.app.orsozoxi.Alarm.Alarm$;
import com.sun.mail.imap.IMAPStore;
import it.orsozoxi.android.orsonotes.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class NotificationsHelper {
    private NotificationCompat.Builder mBuilder;
    private Context mContext;
    private NotificationManager mNotificationManager;

    public NotificationsHelper(Context context) {
        this.mContext = context.getApplicationContext();
        if (this.mNotificationManager == null) {
            this.mNotificationManager = (NotificationManager) context.getSystemService("notification");
        }
    }

    public void cancel() {
        this.mNotificationManager.cancel(0);
    }

    public NotificationsHelper createNotification(NotificationChannels$NotificationChannelNames notificationChannels$NotificationChannelNames, int i, String str, PendingIntent pendingIntent) {
        if (Build.VERSION.SDK_INT >= 26) {
            Alarm$.ExternalSyntheticApiModelOutline0.m();
            NotificationChannel notificationChannelM = Alarm$.ExternalSyntheticApiModelOutline0.m(notificationChannels$NotificationChannelNames.name(), "My Notifications", 3);
            Alarm$.ExternalSyntheticApiModelOutline0.m(notificationChannelM, "Channel");
            Alarm$.ExternalSyntheticApiModelOutline0.m(notificationChannelM, true);
            Alarm$.ExternalSyntheticApiModelOutline0.m(notificationChannelM, -65536);
            Alarm$.ExternalSyntheticApiModelOutline0.m(notificationChannelM, new long[]{0, 1000, 500, 1000});
            Alarm$.ExternalSyntheticApiModelOutline0.m$1(notificationChannelM, true);
            Alarm$.ExternalSyntheticApiModelOutline0.m(this.mNotificationManager, notificationChannelM);
        }
        NotificationCompat.Builder builder = new NotificationCompat.Builder(this.mContext, notificationChannels$NotificationChannelNames.name());
        this.mBuilder = builder;
        builder.setCategory("promo").setContentTitle(str).setSmallIcon(i).setAutoCancel(true).setColor(this.mContext.getResources().getColor(R.color.colorAccent)).setContentIntent(pendingIntent).setPriority(1).setDefaults(-1).build();
        setLargeIcon(R.drawable.logo_notification_lollipop);
        return this;
    }

    public void finish(int i, String str, String str2) {
        this.mBuilder.setContentTitle(str).setContentText(str2).setProgress(0, 0, false).setOngoing(false);
        this.mNotificationManager.notify(i, this.mBuilder.build());
    }

    public void finish(String str, String str2) {
        finish(0, str, str2);
    }

    public NotificationsHelper setIndeterminate() {
        this.mBuilder.setProgress(0, 0, true);
        return this;
    }

    public NotificationsHelper setLargeIcon(int i) {
        return setLargeIcon(BitmapFactory.decodeResource(this.mContext.getResources(), i));
    }

    public NotificationsHelper setLargeIcon(Bitmap bitmap) {
        this.mBuilder.setLargeIcon(bitmap);
        return this;
    }

    public NotificationsHelper setLedActive() {
        this.mBuilder.setLights(-16776961, IMAPStore.RESPONSE, IMAPStore.RESPONSE);
        return this;
    }

    public NotificationsHelper setMessage(String str) {
        this.mBuilder.setContentText(str);
        return this;
    }

    public NotificationsHelper setOngoing() {
        this.mBuilder.setOngoing(true);
        return this;
    }

    public NotificationsHelper setRingtone(String str) {
        if (str != null) {
            this.mBuilder.setSound(Uri.parse(str));
        }
        return this;
    }

    public NotificationsHelper setVibration() {
        return setVibration(null);
    }

    public NotificationsHelper setVibration(long[] jArr) {
        if (jArr == null || jArr.length == 0) {
            jArr = new long[]{500, 500};
        }
        this.mBuilder.setVibrate(jArr);
        return this;
    }

    public NotificationsHelper show() {
        show(0L);
        return this;
    }

    public NotificationsHelper show(long j) {
        Notification notificationBuild = this.mBuilder.build();
        if (notificationBuild.contentIntent == null) {
            this.mBuilder.setContentIntent(PendingIntent.getActivity(this.mContext, 0, new Intent(), 134217728));
        }
        this.mNotificationManager.notify(String.valueOf(j), 0, notificationBuild);
        return this;
    }

    public NotificationsHelper start(NotificationChannels$NotificationChannelNames notificationChannels$NotificationChannelNames, int i, String str) {
        createNotification(notificationChannels$NotificationChannelNames, i, str, null).setIndeterminate().setOngoing();
        this.mNotificationManager.notify(0, this.mBuilder.setOnlyAlertOnce(true).build());
        return this;
    }

    public void updateMessage(int i, String str) {
        this.mNotificationManager.notify(i, this.mBuilder.setContentText(str).build());
    }

    public void updateMessage(String str) {
        updateMessage(0, str);
    }
}
