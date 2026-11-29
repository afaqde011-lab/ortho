package com.rajat.pdfviewer.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.rajat.pdfviewer.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public final class ListItemPdfPageBinding implements ViewBinding {
    public final FrameLayout containerView;
    public final PdfViewPageLoadingLayoutBinding pageLoadingLayout;
    public final ImageView pageView;
    private final FrameLayout rootView;

    private ListItemPdfPageBinding(FrameLayout frameLayout, FrameLayout frameLayout2, PdfViewPageLoadingLayoutBinding pdfViewPageLoadingLayoutBinding, ImageView imageView) {
        this.rootView = frameLayout;
        this.containerView = frameLayout2;
        this.pageLoadingLayout = pdfViewPageLoadingLayoutBinding;
        this.pageView = imageView;
    }

    public static ListItemPdfPageBinding bind(View view) {
        FrameLayout frameLayout = (FrameLayout) view;
        int i = R.id.pageLoadingLayout;
        View viewFindChildViewById = ViewBindings.findChildViewById(view, i);
        if (viewFindChildViewById != null) {
            PdfViewPageLoadingLayoutBinding pdfViewPageLoadingLayoutBindingBind = PdfViewPageLoadingLayoutBinding.bind(viewFindChildViewById);
            int i2 = R.id.pageView;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, i2);
            if (imageView != null) {
                return new ListItemPdfPageBinding(frameLayout, frameLayout, pdfViewPageLoadingLayoutBindingBind, imageView);
            }
            i = i2;
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }

    public static ListItemPdfPageBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ListItemPdfPageBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.list_item_pdf_page, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public FrameLayout getRoot() {
        return this.rootView;
    }
}
