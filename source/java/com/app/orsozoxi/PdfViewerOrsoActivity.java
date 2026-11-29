package com.app.orsozoxi;

import android.os.Bundle;
import com.rajat.pdfviewer.PdfViewerActivity;
import com.rajat.pdfviewer.util.CacheStrategy;
import com.rajat.pdfviewer.util.ToolbarTitleBehavior;
import com.rajat.pdfviewer.util.saveTo;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class PdfViewerOrsoActivity extends BaseActivity {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        String stringExtra = getIntent().getStringExtra("filepath");
        if (stringExtra != null) {
            PdfViewerActivity.Companion.launchPdfFromPath(this, stringExtra, getString(R.string.app_name), saveTo.ASK_EVERYTIME, false, true, (ToolbarTitleBehavior) null, CacheStrategy.MAXIMIZE_PERFORMANCE);
        }
    }
}
