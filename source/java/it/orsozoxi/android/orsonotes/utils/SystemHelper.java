package it.orsozoxi.android.orsonotes.utils;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import it.orsozoxi.android.orsonotes.db.DbHelper;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class SystemHelper {
    public static void restartApp(Context context, Class cls) {
        try {
            ((AlarmManager) context.getSystemService(DbHelper.KEY_REMINDER)).set(1, System.currentTimeMillis() + 100, PendingIntent.getActivity(context, 123456, new Intent(context, Class.forName("com.app.orsozoxi.SplashScreen")), 268435456));
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        System.exit(0);
    }
}
