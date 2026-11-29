package com.huawei.agconnect.applinking.a;

import com.huawei.agconnect.datastore.annotation.DefaultCrypto;
import com.huawei.agconnect.datastore.core.SharedPrefUtil;
import com.ibm.icu.impl.units.UnitsData;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class b {
    public boolean a() {
        return ((String) SharedPrefUtil.getInstance().get("com.huawei.agconnect.applinking", "isLaunched", String.class, UnitsData.Constants.DEFAULT_USAGE, DefaultCrypto.class)).equals(UnitsData.Constants.DEFAULT_USAGE);
    }

    public void b() {
        SharedPrefUtil.getInstance().put("com.huawei.agconnect.applinking", "isLaunched", String.class, "yes", DefaultCrypto.class);
    }
}
