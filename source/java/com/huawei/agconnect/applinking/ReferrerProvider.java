package com.huawei.agconnect.applinking;

import android.content.Context;
import com.huawei.hmf.tasks.Task;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public interface ReferrerProvider {
    Task<String> getCustomReferrer(Context context);
}
