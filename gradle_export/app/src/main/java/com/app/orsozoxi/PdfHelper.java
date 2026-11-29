package com.app.orsozoxi;

import android.content.Context;
import com.facebook.places.model.PlaceFields;
import com.rajat.pdfviewer.PdfViewerActivity;
import com.rajat.pdfviewer.util.CacheStrategy;
import com.rajat.pdfviewer.util.ToolbarTitleBehavior;
import com.rajat.pdfviewer.util.saveTo;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: PdfHelper.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0007¨\u0006\u000b"}, d2 = {"Lcom/app/orsozoxi/PdfHelper;", "", "<init>", "()V", "openPdf", "", PlaceFields.CONTEXT, "Landroid/content/Context;", "filePath", "", "title", "app_playstore_versionRelease"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PdfHelper {
    public static final PdfHelper INSTANCE = new PdfHelper();

    private PdfHelper() {
    }

    @JvmStatic
    public static final void openPdf(Context context, String filePath, String title) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(filePath, "filePath");
        Intrinsics.checkNotNullParameter(title, "title");
        context.startActivity(PdfViewerActivity.INSTANCE.launchPdfFromPath(context, filePath, title, saveTo.ASK_EVERYTIME, (32 & 16) != 0 ? false : false, (32 & 32) != 0, (32 & 64) != 0 ? null : ToolbarTitleBehavior.SINGLE_LINE_SCROLLABLE, (32 & 128) != 0 ? CacheStrategy.MAXIMIZE_PERFORMANCE : CacheStrategy.MAXIMIZE_PERFORMANCE));
    }
}
