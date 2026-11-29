package com.huawei.agconnect.credential.obs;

import android.content.Context;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class ak {
    private static final Map<String, aj> a = new HashMap();

    static synchronized ai a(Context context, al alVar) {
        String str;
        String str2;
        if (Looper.getMainLooper() != Looper.myLooper()) {
            str = "HAInstanceManager";
            str2 = "init must be called in the main thread";
        } else if (context == null) {
            str = "HAInstanceManager";
            str2 = "context cannot be null to init HiAnalyticsInstanceEx.";
        } else if (TextUtils.isEmpty(alVar.a) || alVar.a.length() > 256) {
            str = "HAInstanceManager";
            str2 = "serviceTag check failed";
        } else {
            if (!TextUtils.isEmpty(alVar.b) && alVar.b.length() <= 256) {
                Map<String, aj> map = a;
                aj ajVar = map.get(alVar.a);
                if (ajVar == null) {
                    aj ajVar2 = new aj(context, alVar);
                    map.put(alVar.a, ajVar2);
                    return ajVar2;
                }
                if (alVar.c.equals(ajVar.a.c)) {
                    return ajVar;
                }
                ajVar.a(context, alVar);
                return ajVar;
            }
            str = "HAInstanceManager";
            str2 = "httpheader check failed";
        }
        Log.e(str, str2);
        return null;
    }
}
