package it.feio.android.simplegallery.models.ui;

import android.view.View;
import androidx.viewpager.widget.ViewPager;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class CoverFlowPageTransformer implements ViewPager.PageTransformer {
    public void transformPage(View view, float f) {
        view.setRotationY(f * (-30.0f));
    }
}
