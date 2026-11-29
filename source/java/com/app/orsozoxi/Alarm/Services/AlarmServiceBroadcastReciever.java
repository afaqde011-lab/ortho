package com.app.orsozoxi.Alarm.Services;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class AlarmServiceBroadcastReciever extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (Build.VERSION.SDK_INT >= 26) {
            AlarmJobService.enqueueWork(context, new Intent());
        } else {
            context.startService(new Intent(context, (Class<?>) AlarmService.class));
        }
    }
}
