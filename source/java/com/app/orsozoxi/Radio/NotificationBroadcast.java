package com.app.orsozoxi.Radio;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.view.KeyEvent;
import com.app.orsozoxi.NewRadioActivity;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class NotificationBroadcast extends BroadcastReceiver {
    public String ComponentName() {
        return getClass().getName();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        String action;
        if (intent == null || (action = intent.getAction()) == null) {
            return;
        }
        if ("android.intent.action.MEDIA_BUTTON".equals(action)) {
            KeyEvent keyEvent = (KeyEvent) intent.getParcelableExtra("android.intent.extra.KEY_EVENT");
            if (keyEvent == null || keyEvent.getAction() != 0) {
                return;
            }
            int keyCode = keyEvent.getKeyCode();
            if (keyCode == 79 || keyCode == 85) {
                if (PlayerConstants.SONG_PAUSED) {
                    Controls.playControl(context);
                    return;
                } else {
                    Controls.pauseControl(context);
                    return;
                }
            }
            return;
        }
        if (SongService.NOTIFY_PLAY.equals(action)) {
            Controls.playControl(context);
            return;
        }
        if (SongService.NOTIFY_PAUSE.equals(action)) {
            Controls.pauseControl(context);
            return;
        }
        if (SongService.NOTIFY_DELETE.equals(action)) {
            context.startService(new Intent(context, (Class<?>) SongService.class).setAction("STOP_ACTION"));
        } else if (SongService.NOTIFY_OPEN_APP.equals(action)) {
            Intent intent2 = new Intent(context, (Class<?>) NewRadioActivity.class);
            intent2.setFlags(335544320);
            context.startActivity(intent2);
        }
    }
}
