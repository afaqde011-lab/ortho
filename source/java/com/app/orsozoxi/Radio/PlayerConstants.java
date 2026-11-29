package com.app.orsozoxi.Radio;

import android.os.Handler;
import java.util.ArrayList;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class PlayerConstants {
    public static Handler PLAY_PAUSE_HANDLER = null;
    public static Handler PROGRESSBAR_HANDLER = null;
    public static Handler SONG_CHANGE_HANDLER = null;
    public static final String radioUrl = "https://radio.orsozoxi.net:5024/stream";
    public static final String radioUrlGetInfo = "https://radio.orsozoxi.net:5024";
    public static ArrayList<MediaItem> SONGS_LIST = new ArrayList<>();
    public static int SONG_NUMBER = 0;
    public static boolean SONG_PAUSED = true;
    public static boolean SONG_CHANGED = false;
}
