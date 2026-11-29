package it.orsozoxi.android.orsonotes.utils;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class IntentChecker {
    public static boolean checkAction(Intent intent, String str) {
        return str.equals(intent.getAction());
    }

    public static boolean checkAction(Intent intent, String... strArr) {
        for (String str : strArr) {
            if (checkAction(intent, str)) {
                return true;
            }
        }
        return false;
    }

    private static List<ResolveInfo> getCompatiblePackages(Context context, Intent intent) {
        return context.getPackageManager().queryIntentActivities(intent, 65536);
    }

    public static boolean isAvailable(Context context, Intent intent, String[] strArr) {
        boolean z = !getCompatiblePackages(context, intent).isEmpty();
        if (strArr != null) {
            for (String str : strArr) {
                z = z && context.getPackageManager().hasSystemFeature(str);
            }
        }
        return z;
    }
}
