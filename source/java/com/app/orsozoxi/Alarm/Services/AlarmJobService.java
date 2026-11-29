package com.app.orsozoxi.Alarm.Services;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.util.Log;
import androidx.core.app.JobIntentService;
import com.app.orsozoxi.Alarm.Alarm;
import com.app.orsozoxi.Alarm.Alert.AlarmAlertBroadcastReciever;
import com.app.orsozoxi.Alarm.Database.Database;
import java.util.Comparator;
import java.util.TreeSet;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class AlarmJobService extends JobIntentService {
    static final int JOB_ID = 1004;

    static void enqueueWork(Context context, Intent intent) {
        enqueueWork(context, (Class<?>) AlarmJobService.class, 1004, intent);
    }

    private Alarm getNext() {
        TreeSet treeSet = new TreeSet(new Comparator<Alarm>() { // from class: com.app.orsozoxi.Alarm.Services.AlarmJobService.1
            @Override // java.util.Comparator
            public int compare(Alarm alarm, Alarm alarm2) {
                long timeInMillis = alarm.getAlarmTime().getTimeInMillis() - alarm2.getAlarmTime().getTimeInMillis();
                if (timeInMillis > 0) {
                    return 1;
                }
                return timeInMillis < 0 ? -1 : 0;
            }
        });
        Database.init(getApplicationContext());
        for (Alarm alarm : Database.getAll()) {
            if (alarm.getAlarmActive().booleanValue()) {
                treeSet.add(alarm);
            }
        }
        if (treeSet.iterator().hasNext()) {
            return (Alarm) treeSet.iterator().next();
        }
        return null;
    }

    @Override // androidx.core.app.JobIntentService, android.app.Service
    public void onCreate() {
        super.onCreate();
    }

    @Override // androidx.core.app.JobIntentService, android.app.Service
    public void onDestroy() {
        Database.deactivate();
        super.onDestroy();
    }

    @Override // androidx.core.app.JobIntentService
    protected void onHandleWork(Intent intent) {
        Alarm next = getNext();
        if (next != null) {
            next.schedule(getApplicationContext());
            Log.d(getClass().getSimpleName(), next.getTimeUntilNextAlarmMessage(getApplicationContext()));
        } else {
            Intent intent2 = new Intent(getApplicationContext(), (Class<?>) AlarmAlertBroadcastReciever.class);
            intent2.putExtra("alarm", new Alarm());
            ((AlarmManager) getApplicationContext().getSystemService("alarm")).cancel(PendingIntent.getBroadcast(getApplicationContext(), 0, intent2, 335544320));
        }
    }

    @Override // androidx.core.app.JobIntentService, android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        return super.onStartCommand(intent, i, i2);
    }
}
