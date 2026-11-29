package com.app.orsozoxi;

import android.os.Bundle;

/* JADX INFO: loaded from: classes3.dex */
public class BaseActivity extends BaseEdgeToEdgeActivity {
    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(128);
        app.updateLanguage(this, "en");
    }
}
