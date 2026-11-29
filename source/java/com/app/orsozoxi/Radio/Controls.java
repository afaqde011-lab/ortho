package com.app.orsozoxi.Radio;

import android.content.Context;
import android.os.Build;
import com.app.orsozoxi.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class Controls {
    static String LOG_CLASS = "Controls";

    public static void nextControl(Context context) {
        if (Build.VERSION.SDK_INT >= 26 ? UtilFunctions.isServiceRunning(SongService.class.getName(), context) : UtilFunctions.isServiceRunning(SongService.class.getName(), context)) {
            if (PlayerConstants.SONGS_LIST.size() > 0) {
                if (PlayerConstants.SONG_NUMBER < PlayerConstants.SONGS_LIST.size() - 1) {
                    PlayerConstants.SONG_NUMBER++;
                    PlayerConstants.SONG_CHANGE_HANDLER.sendMessage(PlayerConstants.SONG_CHANGE_HANDLER.obtainMessage());
                } else {
                    PlayerConstants.SONG_NUMBER = 0;
                    PlayerConstants.SONG_CHANGE_HANDLER.sendMessage(PlayerConstants.SONG_CHANGE_HANDLER.obtainMessage());
                }
            }
            PlayerConstants.SONG_PAUSED = false;
        }
    }

    public static void pauseControl(Context context) {
        sendMessage(context.getResources().getString(R.string.pause));
    }

    public static void playControl(Context context) {
        sendMessage(context.getResources().getString(R.string.play));
    }

    public static void previousControl(Context context) {
        if (Build.VERSION.SDK_INT >= 26 ? UtilFunctions.isServiceRunning(SongService.class.getName(), context) : UtilFunctions.isServiceRunning(SongService.class.getName(), context)) {
            if (PlayerConstants.SONGS_LIST.size() > 0) {
                if (PlayerConstants.SONG_NUMBER > 0) {
                    PlayerConstants.SONG_NUMBER--;
                    PlayerConstants.SONG_CHANGE_HANDLER.sendMessage(PlayerConstants.SONG_CHANGE_HANDLER.obtainMessage());
                } else {
                    PlayerConstants.SONG_NUMBER = PlayerConstants.SONGS_LIST.size() - 1;
                    PlayerConstants.SONG_CHANGE_HANDLER.sendMessage(PlayerConstants.SONG_CHANGE_HANDLER.obtainMessage());
                }
            }
            PlayerConstants.SONG_PAUSED = false;
        }
    }

    private static void sendMessage(String str) {
        try {
            PlayerConstants.PLAY_PAUSE_HANDLER.sendMessage(PlayerConstants.PLAY_PAUSE_HANDLER.obtainMessage(0, str));
        } catch (Exception unused) {
        }
    }
}
