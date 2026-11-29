package com.huawei.agconnect.applinking;

import android.net.Uri;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public abstract class ShortAppLinking {

    public enum LENGTH {
        SHORT,
        LONG
    }

    public abstract Uri getShortUrl();

    public abstract Uri getTestUrl();
}
