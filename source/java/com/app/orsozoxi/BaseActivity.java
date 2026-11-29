package com.app.orsozoxi;

import android.os.Bundle;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class BaseActivity extends BaseEdgeToEdgeActivity {
    /* JADX WARN: Multi-variable type inference failed */
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(128);
        app.updateLanguage(this, "en");
    }
}
