package com.app.orsozoxi.Radio;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Log;
import com.app.orsozoxi.R;
import com.facebook.appevents.AppEventsConstants;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class UtilFunctions {
    static String LOG_CLASS = "UtilFunctions";

    public static boolean currentVersionSupportBigNotification() {
        return true;
    }

    public static boolean currentVersionSupportLockScreenControls() {
        return true;
    }

    public static Bitmap getDefaultAlbumArt(Context context) {
        try {
            return BitmapFactory.decodeResource(context.getResources(), R.drawable.radioooo, new BitmapFactory.Options());
        } catch (Error | Exception unused) {
            return null;
        }
    }

    public static String getDuration(long j) {
        long j2 = (j / 1000) % 60;
        long j3 = (j / 60000) % 60;
        long j4 = j / 3600000;
        StringBuilder sb = j2 < 10 ? new StringBuilder(AppEventsConstants.EVENT_PARAM_VALUE_NO) : new StringBuilder("");
        sb.append(j2);
        String string = sb.toString();
        StringBuilder sb2 = j3 < 10 ? new StringBuilder(AppEventsConstants.EVENT_PARAM_VALUE_NO) : new StringBuilder("");
        sb2.append(j3);
        String string2 = sb2.toString();
        String str = "" + j4;
        if (j4 <= 0) {
            return string2 + ":" + string;
        }
        return str + ":" + string2 + ":" + string;
    }

    public static boolean isServiceRunning(String str, Context context) {
        Iterator<ActivityManager.RunningServiceInfo> it = ((ActivityManager) context.getSystemService("activity")).getRunningServices(Integer.MAX_VALUE).iterator();
        while (it.hasNext()) {
            if (str.equals(it.next().service.getClassName())) {
                return true;
            }
        }
        return false;
    }

    public static ArrayList<MediaItem> listOfSongs(Context context, int i) {
        ArrayList<MediaItem> arrayList = new ArrayList<>();
        MediaItem mediaItem = new MediaItem();
        mediaItem.setTitle("نستمع الأن إلى");
        mediaItem.setAlbum("راديو أرثوذكسى");
        mediaItem.setArtist("");
        mediaItem.setDuration(0L);
        mediaItem.setPath(PlayerConstants.radioUrl);
        mediaItem.setAlbumId(0L);
        mediaItem.setComposer("");
        arrayList.add(mediaItem);
        Log.d("SIZE", "SIZE: " + arrayList.size());
        return arrayList;
    }
}
