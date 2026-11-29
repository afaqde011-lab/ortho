package com.huawei.hms.audiokit;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class c {
    public static boolean a(Context context, Intent intent) {
        if (context == null || intent == null) {
            Log.w("ActivityUtils", "Start activity, context is null or intent is null");
            return false;
        }
        if (!(context instanceof Activity)) {
            intent.addFlags(268435456);
        }
        try {
            context.startActivity(intent);
            return true;
        } catch (Exception unused) {
            Log.e("ActivityUtils", "startActivity Exception.");
            return false;
        }
    }
}
