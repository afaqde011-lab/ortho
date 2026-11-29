package com.hieupt.android.standalonescrollbar;

import android.view.View;
import com.google.android.gms.analytics.ecommerce.Promotion;
import com.ibm.icu.impl.locale.LanguageTag;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MotionHelper.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0007\bÆ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J.\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\rJ8\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\r2\u0006\u0010\f\u001a\u00020\rH\u0002¨\u0006\u0014"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/MotionHelper;", "", "<init>", "()V", "isInViewTouchTarget", "", "parentView", "Landroid/view/View;", Promotion.ACTION_VIEW, LanguageTag.PRIVATEUSE, "", "y", "minTouchTargetSize", "", "isInTouchTarget", "position", "viewStart", "viewEnd", "parentStart", "parentEnd", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class MotionHelper {
    public static final MotionHelper INSTANCE = new MotionHelper();

    private MotionHelper() {
    }

    private final boolean isInTouchTarget(float position, int viewStart, int viewEnd, int parentStart, int parentEnd, int minTouchTargetSize) {
        int i = viewEnd - viewStart;
        if (i >= minTouchTargetSize) {
            return position >= ((float) viewStart) && position < ((float) viewEnd);
        }
        int i2 = viewStart - ((minTouchTargetSize - i) / 2);
        if (i2 < parentStart) {
            i2 = parentStart;
        }
        int i3 = i2 + minTouchTargetSize;
        if (i3 > parentEnd) {
            int i4 = parentEnd - minTouchTargetSize;
            if (i4 >= parentStart) {
                parentStart = i4;
            }
        } else {
            parentStart = i2;
            parentEnd = i3;
        }
        return position >= ((float) parentStart) && position < ((float) parentEnd);
    }

    public final boolean isInViewTouchTarget(View parentView, View view, float x, float y, int minTouchTargetSize) {
        Intrinsics.checkNotNullParameter(parentView, "parentView");
        Intrinsics.checkNotNullParameter(view, Promotion.ACTION_VIEW);
        int scrollX = parentView.getScrollX();
        int scrollY = parentView.getScrollY();
        return isInTouchTarget(x, view.getLeft() - scrollX, view.getRight() - scrollX, 0, parentView.getWidth(), minTouchTargetSize) && isInTouchTarget(y, view.getTop() - scrollY, view.getBottom() - scrollY, 0, parentView.getHeight(), minTouchTargetSize);
    }
}
