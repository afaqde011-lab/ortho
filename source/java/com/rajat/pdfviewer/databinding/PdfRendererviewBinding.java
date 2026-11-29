package com.rajat.pdfviewer.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.FrameLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.rajat.pdfviewer.PinchZoomRecyclerView;
import com.rajat.pdfviewer.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public final class PdfRendererviewBinding implements ViewBinding {
    public final PdfViewPageNoBinding pageNumber;
    public final PinchZoomRecyclerView recyclerView;
    private final FrameLayout rootView;
    public final WebView webView;

    private PdfRendererviewBinding(FrameLayout frameLayout, PdfViewPageNoBinding pdfViewPageNoBinding, PinchZoomRecyclerView pinchZoomRecyclerView, WebView webView) {
        this.rootView = frameLayout;
        this.pageNumber = pdfViewPageNoBinding;
        this.recyclerView = pinchZoomRecyclerView;
        this.webView = webView;
    }

    public static PdfRendererviewBinding bind(View view) {
        int i = R.id.pageNumber;
        View viewFindChildViewById = ViewBindings.findChildViewById(view, i);
        if (viewFindChildViewById != null) {
            PdfViewPageNoBinding pdfViewPageNoBindingBind = PdfViewPageNoBinding.bind(viewFindChildViewById);
            int i2 = R.id.recyclerView;
            PinchZoomRecyclerView pinchZoomRecyclerView = (PinchZoomRecyclerView) ViewBindings.findChildViewById(view, i2);
            if (pinchZoomRecyclerView != null) {
                i2 = R.id.webView;
                WebView webView = (WebView) ViewBindings.findChildViewById(view, i2);
                if (webView != null) {
                    return new PdfRendererviewBinding((FrameLayout) view, pdfViewPageNoBindingBind, pinchZoomRecyclerView, webView);
                }
            }
            i = i2;
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }

    public static PdfRendererviewBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static PdfRendererviewBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.pdf_rendererview, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public FrameLayout getRoot() {
        return this.rootView;
    }
}
