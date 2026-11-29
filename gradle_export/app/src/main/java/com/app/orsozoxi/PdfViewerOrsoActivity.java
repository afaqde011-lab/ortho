package com.app.orsozoxi;

import android.os.Bundle;
import com.rajat.pdfviewer.PdfViewerActivity;
import com.rajat.pdfviewer.util.CacheStrategy;
import com.rajat.pdfviewer.util.saveTo;

/* JADX INFO: loaded from: classes3.dex */
public class PdfViewerOrsoActivity extends BaseActivity {
    @Override // com.app.orsozoxi.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        String stringExtra = getIntent().getStringExtra("filepath");
        if (stringExtra != null) {
            PdfViewerActivity.INSTANCE.launchPdfFromPath(this, stringExtra, getString(R.string.app_name), saveTo.ASK_EVERYTIME, false, true, null, CacheStrategy.MAXIMIZE_PERFORMANCE);
        }
    }
}
