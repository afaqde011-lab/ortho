package com.huawei.agconnect.applinking;

import android.net.Uri;

/* JADX INFO: loaded from: classes4.dex */
public abstract class ShortAppLinking {

    public enum LENGTH {
        SHORT,
        LONG
    }

    public abstract Uri getShortUrl();

    public abstract Uri getTestUrl();
}
