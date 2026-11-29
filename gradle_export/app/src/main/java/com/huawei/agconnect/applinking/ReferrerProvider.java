package com.huawei.agconnect.applinking;

import android.content.Context;
import com.huawei.hmf.tasks.Task;

/* JADX INFO: loaded from: classes4.dex */
public interface ReferrerProvider {
    Task<String> getCustomReferrer(Context context);
}
