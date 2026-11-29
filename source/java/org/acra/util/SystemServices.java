package org.acra.util;

import android.app.ActivityManager;
import android.app.NotificationManager;
import android.content.Context;
import android.os.DropBoxManager;
import android.telephony.TelephonyManager;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public final class SystemServices {

    static class ServiceNotReachedException extends Exception {
        ServiceNotReachedException(String str) {
            super(str);
        }
    }

    private SystemServices() {
    }

    public static ActivityManager getActivityManager(Context context) throws ServiceNotReachedException {
        return (ActivityManager) getService(context, "activity");
    }

    public static DropBoxManager getDropBoxManager(Context context) throws ServiceNotReachedException {
        return (DropBoxManager) getService(context, "dropbox");
    }

    public static NotificationManager getNotificationManager(Context context) throws ServiceNotReachedException {
        return (NotificationManager) getService(context, "notification");
    }

    private static Object getService(Context context, String str) throws ServiceNotReachedException {
        Object systemService = context.getSystemService(str);
        if (systemService != null) {
            return systemService;
        }
        throw new ServiceNotReachedException("Unable to load SystemService " + str);
    }

    public static TelephonyManager getTelephonyManager(Context context) throws ServiceNotReachedException {
        return (TelephonyManager) getService(context, "phone");
    }
}
