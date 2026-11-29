package com.huawei.agconnect.applinking;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import com.huawei.agconnect.AGConnectInstance;
import com.huawei.agconnect.applinking.a.a;
import com.huawei.agconnect.common.api.Logger;
import com.huawei.hmf.tasks.Task;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class AGConnectAppLinking {
    private static final Map<String, AGConnectAppLinking> SERVICES_MAP = new HashMap();

    public static AGConnectAppLinking getInstance() {
        AGConnectInstance aGConnectInstance = AGConnectInstance.getInstance();
        if (aGConnectInstance != null) {
            return getInstance(aGConnectInstance);
        }
        throw new NullPointerException("The AGConnect SDK is not initialized. Please call the 'AGConnectInstance.initialize()' method first.");
    }

    public static AGConnectAppLinking getInstance(AGConnectInstance aGConnectInstance) {
        AGConnectAppLinking aVar;
        if (aGConnectInstance == null) {
            throw new NullPointerException("AGConnectInstance can not be null.");
        }
        AGConnectAppLinking aGConnectAppLinking = (AGConnectAppLinking) aGConnectInstance.getService(a.class);
        if (aGConnectAppLinking != null) {
            return aGConnectAppLinking;
        }
        synchronized (AGConnectAppLinking.class) {
            Map<String, AGConnectAppLinking> map = SERVICES_MAP;
            aVar = map.get(aGConnectInstance.getIdentifier());
            if (aVar == null) {
                Logger.i("AGConnectAppLinking", "init appLinking with constructor.");
                aVar = new a(aGConnectInstance.getContext(), aGConnectInstance);
                map.put(aGConnectInstance.getIdentifier(), aVar);
            }
        }
        return aVar;
    }

    public abstract Task<ResolvedLinkData> getAppLinking(Activity activity);

    @Deprecated
    public abstract Task<ResolvedLinkData> getAppLinking(Activity activity, Intent intent);

    @Deprecated
    public abstract Task<ResolvedLinkData> getAppLinking(Activity activity, Uri uri);

    @Deprecated
    public abstract void setCustomReferrer(ReferrerProvider referrerProvider);
}
