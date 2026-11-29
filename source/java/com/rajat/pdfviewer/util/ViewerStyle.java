package com.rajat.pdfviewer.util;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.Log;
import androidx.core.content.ContextCompat;
import com.ibm.icu.text.PluralRules;
import com.rajat.pdfviewer.R;
import com.rajat.pdfviewer.databinding.ActivityPdfViewerBinding;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ViewerStyle.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0087\b\u0018\u0000 \u00172\u00020\u0001:\u0001\u0017B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u0010\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0018"}, d2 = {"Lcom/rajat/pdfviewer/util/ViewerStyle;", "", "backgroundColor", "", "progressBarDrawableResId", "<init>", "(II)V", "getBackgroundColor", "()I", "getProgressBarDrawableResId", "applyTo", "", "binding", "Lcom/rajat/pdfviewer/databinding/ActivityPdfViewerBinding;", "component1", "component2", "copy", "equals", "", PluralRules.KEYWORD_OTHER, "hashCode", "toString", "", "Companion", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final /* data */ class ViewerStyle {
    public static final int $stable = 0;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final int backgroundColor;
    private final int progressBarDrawableResId;

    /* JADX INFO: compiled from: ViewerStyle.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007¨\u0006\b"}, d2 = {"Lcom/rajat/pdfviewer/util/ViewerStyle$Companion;", "", "<init>", "()V", "from", "Lcom/rajat/pdfviewer/util/ViewerStyle;", "context", "Landroid/content/Context;", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final ViewerStyle from(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(R.styleable.PdfRendererView);
            Intrinsics.checkNotNullExpressionValue(typedArrayObtainStyledAttributes, "obtainStyledAttributes(...)");
            int colorFromTypedArray = ThemeUtils.INSTANCE.getColorFromTypedArray(typedArrayObtainStyledAttributes, R.styleable.PdfRendererView_pdfView_backgroundColor, ContextCompat.getColor(context, R.color.pdf_viewer_surface));
            int resIdFromTypedArray = ThemeUtils.INSTANCE.getResIdFromTypedArray(typedArrayObtainStyledAttributes, R.styleable.PdfRendererView_pdfView_progressBar, R.drawable.pdf_viewer_progress_circle);
            typedArrayObtainStyledAttributes.recycle();
            return new ViewerStyle(colorFromTypedArray, resIdFromTypedArray);
        }
    }

    public ViewerStyle(int i, int i2) {
        this.backgroundColor = i;
        this.progressBarDrawableResId = i2;
    }

    public static /* synthetic */ ViewerStyle copy$default(ViewerStyle viewerStyle, int i, int i2, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            i = viewerStyle.backgroundColor;
        }
        if ((i3 & 2) != 0) {
            i2 = viewerStyle.progressBarDrawableResId;
        }
        return viewerStyle.copy(i, i2);
    }

    public final void applyTo(ActivityPdfViewerBinding binding) {
        Intrinsics.checkNotNullParameter(binding, "binding");
        try {
            binding.parentLayout.setBackgroundColor(this.backgroundColor);
            binding.progressBar.setIndeterminateDrawable(ContextCompat.getDrawable(binding.getRoot().getContext(), this.progressBarDrawableResId));
        } catch (Exception e) {
            Log.w("ViewerStyle", "Failed to apply style: " + e.getLocalizedMessage());
        }
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getBackgroundColor() {
        return this.backgroundColor;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getProgressBarDrawableResId() {
        return this.progressBarDrawableResId;
    }

    public final ViewerStyle copy(int backgroundColor, int progressBarDrawableResId) {
        return new ViewerStyle(backgroundColor, progressBarDrawableResId);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ViewerStyle)) {
            return false;
        }
        ViewerStyle viewerStyle = (ViewerStyle) other;
        return this.backgroundColor == viewerStyle.backgroundColor && this.progressBarDrawableResId == viewerStyle.progressBarDrawableResId;
    }

    public final int getBackgroundColor() {
        return this.backgroundColor;
    }

    public final int getProgressBarDrawableResId() {
        return this.progressBarDrawableResId;
    }

    public int hashCode() {
        return (this.backgroundColor * 31) + this.progressBarDrawableResId;
    }

    public String toString() {
        return "ViewerStyle(backgroundColor=" + this.backgroundColor + ", progressBarDrawableResId=" + this.progressBarDrawableResId + ')';
    }
}
