package com.hieupt.android.standalonescrollbar;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;
import androidx.constraintlayout.core.widgets.analyzer.BasicMeasure;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import com.facebook.places.model.PlaceFields;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: OrientationHelper.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(d1 = {"\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b0\u0018\u00002\u00020\u0001:\u0002/0B\u0011\b\u0004\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\u0015\u001a\u00020\u0016H\u0002J\u0018\u0010\u0017\u001a\u00020\u00162\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0019H\u0002J\u001d\u0010!\u001a\u00020\u00162\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0019H ¢\u0006\u0002\b\"J\r\u0010#\u001a\u00020\tH ¢\u0006\u0002\b$J\r\u0010%\u001a\u00020\u0016H ¢\u0006\u0002\b&J\u0019\u0010'\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0(H ¢\u0006\u0002\b)J\u0015\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020-H ¢\u0006\u0002\b.R\u0014\u0010\u0002\u001a\u00020\u0003X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u001b\u0010\b\u001a\u00020\t8@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b\f\u0010\r\u001a\u0004\b\n\u0010\u000bR\u001b\u0010\u000e\u001a\u00020\t8@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b\u0010\u0010\r\u001a\u0004\b\u000f\u0010\u000bR\u0014\u0010\u0011\u001a\u00020\u00128@X\u0080\u0004¢\u0006\u0006\u001a\u0004\b\u0013\u0010\u0014R\u0014\u0010\u001b\u001a\u0004\u0018\u00010\u001cX \u0004¢\u0006\u0006\u001a\u0004\b\u001d\u0010\u001eR\u0014\u0010\u001f\u001a\u0004\u0018\u00010\u001cX \u0004¢\u0006\u0006\u001a\u0004\b \u0010\u001e\u0082\u0001\u000212¨\u00063"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/OrientationHelper;", "", "scrollBar", "Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;", "<init>", "(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;)V", "getScrollBar$android_standalone_scroll_bar_release", "()Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;", "minTouchTargetSize", "", "getMinTouchTargetSize$android_standalone_scroll_bar_release", "()I", "minTouchTargetSize$delegate", "Lkotlin/Lazy;", "touchSlop", "getTouchSlop$android_standalone_scroll_bar_release", "touchSlop$delegate", PlaceFields.CONTEXT, "Landroid/content/Context;", "getContext$android_standalone_scroll_bar_release", "()Landroid/content/Context;", "updateViews", "", "updateBackground", "trackView", "Landroid/view/View;", "thumbView", "defaultTrackDrawable", "Landroid/graphics/drawable/Drawable;", "getDefaultTrackDrawable$android_standalone_scroll_bar_release", "()Landroid/graphics/drawable/Drawable;", "defaultThumbDrawable", "getDefaultThumbDrawable$android_standalone_scroll_bar_release", "updateLayoutParams", "updateLayoutParams$android_standalone_scroll_bar_release", "getThumbOffsetRange", "getThumbOffsetRange$android_standalone_scroll_bar_release", "updateThumbOffsetLayout", "updateThumbOffsetLayout$android_standalone_scroll_bar_release", "getThumbMeasureSpec", "Lkotlin/Pair;", "getThumbMeasureSpec$android_standalone_scroll_bar_release", "onTouchEvent", "", "event", "Landroid/view/MotionEvent;", "onTouchEvent$android_standalone_scroll_bar_release", "Vertical", "Horizontal", "Lcom/hieupt/android/standalonescrollbar/OrientationHelper$Horizontal;", "Lcom/hieupt/android/standalonescrollbar/OrientationHelper$Vertical;", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public abstract class OrientationHelper {

    /* JADX INFO: renamed from: minTouchTargetSize$delegate, reason: from kotlin metadata */
    private final Lazy minTouchTargetSize;
    private final StandaloneScrollBar scrollBar;

    /* JADX INFO: renamed from: touchSlop$delegate, reason: from kotlin metadata */
    private final Lazy touchSlop;

    public /* synthetic */ OrientationHelper(StandaloneScrollBar standaloneScrollBar, DefaultConstructorMarker defaultConstructorMarker) {
        this(standaloneScrollBar);
    }

    public abstract Drawable getDefaultThumbDrawable$android_standalone_scroll_bar_release();

    public abstract Drawable getDefaultTrackDrawable$android_standalone_scroll_bar_release();

    public abstract Pair<Integer, Integer> getThumbMeasureSpec$android_standalone_scroll_bar_release();

    public abstract int getThumbOffsetRange$android_standalone_scroll_bar_release();

    public abstract boolean onTouchEvent$android_standalone_scroll_bar_release(MotionEvent event);

    public abstract void updateLayoutParams$android_standalone_scroll_bar_release(View trackView, View thumbView);

    public abstract void updateThumbOffsetLayout$android_standalone_scroll_bar_release();

    private OrientationHelper(StandaloneScrollBar standaloneScrollBar) {
        this.scrollBar = standaloneScrollBar;
        this.minTouchTargetSize = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.OrientationHelper$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Integer.valueOf(OrientationHelper.minTouchTargetSize_delegate$lambda$0(this.f$0));
            }
        });
        this.touchSlop = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.OrientationHelper$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Integer.valueOf(OrientationHelper.touchSlop_delegate$lambda$1(this.f$0));
            }
        });
        updateViews();
    }

    /* JADX INFO: renamed from: getScrollBar$android_standalone_scroll_bar_release, reason: from getter */
    public final StandaloneScrollBar getScrollBar() {
        return this.scrollBar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int minTouchTargetSize_delegate$lambda$0(OrientationHelper orientationHelper) {
        return orientationHelper.getContext$android_standalone_scroll_bar_release().getResources().getDimensionPixelSize(R.dimen.min_touch_target_size);
    }

    public final int getMinTouchTargetSize$android_standalone_scroll_bar_release() {
        return ((Number) this.minTouchTargetSize.getValue()).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int touchSlop_delegate$lambda$1(OrientationHelper orientationHelper) {
        return ViewConfiguration.get(orientationHelper.getContext$android_standalone_scroll_bar_release()).getScaledTouchSlop();
    }

    public final int getTouchSlop$android_standalone_scroll_bar_release() {
        return ((Number) this.touchSlop.getValue()).intValue();
    }

    public final Context getContext$android_standalone_scroll_bar_release() {
        Context context = this.scrollBar.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        return context;
    }

    private final void updateViews() {
        updateLayoutParams$android_standalone_scroll_bar_release(this.scrollBar.getTrackView$android_standalone_scroll_bar_release(), this.scrollBar.getThumbView$android_standalone_scroll_bar_release());
        updateBackground(this.scrollBar.getTrackView$android_standalone_scroll_bar_release(), this.scrollBar.getThumbView$android_standalone_scroll_bar_release());
    }

    private final void updateBackground(View trackView, View thumbView) {
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        Drawable defaultTrackDrawable$android_standalone_scroll_bar_release = this.scrollBar.get_customTrackDrawable();
        if (defaultTrackDrawable$android_standalone_scroll_bar_release == null) {
            defaultTrackDrawable$android_standalone_scroll_bar_release = getDefaultTrackDrawable$android_standalone_scroll_bar_release();
        }
        trackView.setBackground(defaultTrackDrawable$android_standalone_scroll_bar_release);
        if (this.scrollBar.get_customTrackDrawable() == null && (colorStateList2 = this.scrollBar.get_defaultTrackTint()) != null) {
            ViewCompat.setBackgroundTintList(trackView, colorStateList2);
        }
        Drawable defaultThumbDrawable$android_standalone_scroll_bar_release = this.scrollBar.get_customThumbDrawable();
        if (defaultThumbDrawable$android_standalone_scroll_bar_release == null) {
            defaultThumbDrawable$android_standalone_scroll_bar_release = getDefaultThumbDrawable$android_standalone_scroll_bar_release();
        }
        thumbView.setBackground(defaultThumbDrawable$android_standalone_scroll_bar_release);
        if (this.scrollBar.get_customThumbDrawable() != null || (colorStateList = this.scrollBar.get_defaultThumbTint()) == null) {
            return;
        }
        ViewCompat.setBackgroundTintList(thumbView, colorStateList);
    }

    /* JADX INFO: compiled from: OrientationHelper.kt */
    @Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u001d\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0016H\u0010¢\u0006\u0002\b\u0018J\r\u0010\u0019\u001a\u00020\fH\u0010¢\u0006\u0002\b\u001aJ\r\u0010\u001b\u001a\u00020\u0014H\u0010¢\u0006\u0002\b\u001cJ\u0019\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u001eH\u0010¢\u0006\u0002\b\u001fJ\u0015\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0010¢\u0006\u0002\b$R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\u0004\u0018\u00010\u000e8PX\u0090\u0004¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0010R\u0016\u0010\u0011\u001a\u0004\u0018\u00010\u000e8PX\u0090\u0004¢\u0006\u0006\u001a\u0004\b\u0012\u0010\u0010¨\u0006%"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/OrientationHelper$Vertical;", "Lcom/hieupt/android/standalonescrollbar/OrientationHelper;", "scrollBarView", "Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;", "<init>", "(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;)V", "downX", "", "downY", "lastY", "dragStartY", "dragStartThumbOffset", "", "defaultTrackDrawable", "Landroid/graphics/drawable/Drawable;", "getDefaultTrackDrawable$android_standalone_scroll_bar_release", "()Landroid/graphics/drawable/Drawable;", "defaultThumbDrawable", "getDefaultThumbDrawable$android_standalone_scroll_bar_release", "updateLayoutParams", "", "trackView", "Landroid/view/View;", "thumbView", "updateLayoutParams$android_standalone_scroll_bar_release", "getThumbOffsetRange", "getThumbOffsetRange$android_standalone_scroll_bar_release", "updateThumbOffsetLayout", "updateThumbOffsetLayout$android_standalone_scroll_bar_release", "getThumbMeasureSpec", "Lkotlin/Pair;", "getThumbMeasureSpec$android_standalone_scroll_bar_release", "onTouchEvent", "", "event", "Landroid/view/MotionEvent;", "onTouchEvent$android_standalone_scroll_bar_release", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Vertical extends OrientationHelper {
        private float downX;
        private float downY;
        private int dragStartThumbOffset;
        private float dragStartY;
        private float lastY;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Vertical(StandaloneScrollBar scrollBarView) {
            super(scrollBarView, null);
            Intrinsics.checkNotNullParameter(scrollBarView, "scrollBarView");
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public Drawable getDefaultTrackDrawable$android_standalone_scroll_bar_release() {
            return ContextCompat.getDrawable(getContext$android_standalone_scroll_bar_release(), R.drawable.default_vertical_track);
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public Drawable getDefaultThumbDrawable$android_standalone_scroll_bar_release() {
            return ContextCompat.getDrawable(getContext$android_standalone_scroll_bar_release(), R.drawable.default_vertical_thumb);
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public void updateLayoutParams$android_standalone_scroll_bar_release(View trackView, View thumbView) {
            Intrinsics.checkNotNullParameter(trackView, "trackView");
            Intrinsics.checkNotNullParameter(thumbView, "thumbView");
            trackView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
            layoutParams.gravity = 1;
            thumbView.setLayoutParams(layoutParams);
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public int getThumbOffsetRange$android_standalone_scroll_bar_release() {
            int intrinsicHeight;
            if (getScrollBar().getThumbView$android_standalone_scroll_bar_release().getHeight() != 0) {
                intrinsicHeight = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getHeight();
            } else {
                intrinsicHeight = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getBackground().getIntrinsicHeight();
            }
            return ((getScrollBar().getHeight() - getScrollBar().getPaddingTop()) - getScrollBar().getPaddingBottom()) - intrinsicHeight;
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public void updateThumbOffsetLayout$android_standalone_scroll_bar_release() {
            int thumbOffset = getScrollBar().getThumbOffset();
            ViewExtensionsKt.updateLayout$default(getScrollBar().getThumbView$android_standalone_scroll_bar_release(), 0, thumbOffset, 0, thumbOffset + getScrollBar().getThumbView$android_standalone_scroll_bar_release().getHeight(), 5, null);
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public Pair<Integer, Integer> getThumbMeasureSpec$android_standalone_scroll_bar_release() {
            int iMakeMeasureSpec;
            int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(getScrollBar().getThumbView$android_standalone_scroll_bar_release().getMeasuredWidth(), BasicMeasure.EXACTLY);
            if (getScrollBar().get_thumbLength() >= 0) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn(getScrollBar().get_thumbLength(), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredHeight()), BasicMeasure.EXACTLY);
            } else if (getScrollBar().get_thumbLengthByTrackRatio() >= 0.0f) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn((int) (getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredHeight() * getScrollBar().get_thumbLengthByTrackRatio()), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredHeight()), BasicMeasure.EXACTLY);
            } else if (getScrollBar().getAutoThumbLength()) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn((int) ((getScrollBar().getScrollableView().getViewHeight() / getScrollBar().getScrollableView().getScrollRange()) * getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredHeight()), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredHeight()), BasicMeasure.EXACTLY);
            } else {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn(getScrollBar().getThumbView$android_standalone_scroll_bar_release().getMeasuredHeight(), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredHeight()), BasicMeasure.EXACTLY);
            }
            return new Pair<>(Integer.valueOf(iMakeMeasureSpec2), Integer.valueOf(iMakeMeasureSpec));
        }

        /* JADX WARN: Code duplicated, block: B:26:0x00dd  */
        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public boolean onTouchEvent$android_standalone_scroll_bar_release(MotionEvent event) {
            Intrinsics.checkNotNullParameter(event, "event");
            if (!getScrollBar().getShouldShow()) {
                return false;
            }
            float x = event.getX();
            float y = event.getY();
            int action = event.getAction();
            if (action == 0) {
                this.downX = x;
                this.downY = y;
                if (getScrollBar().isTrackViewShowing$android_standalone_scroll_bar_release()) {
                    this.dragStartY = y;
                    if (MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getThumbView$android_standalone_scroll_bar_release(), x, y, getMinTouchTargetSize$android_standalone_scroll_bar_release())) {
                        this.dragStartThumbOffset = getScrollBar().getThumbOffset();
                    } else {
                        this.dragStartThumbOffset = (((int) y) - getScrollBar().getPaddingTop()) - (getScrollBar().getThumbView$android_standalone_scroll_bar_release().getHeight() / 2);
                        getScrollBar().scrollToThumbOffset$android_standalone_scroll_bar_release(this.dragStartThumbOffset);
                    }
                    getScrollBar().setDragging$android_standalone_scroll_bar_release(true);
                } else if (getScrollBar().isThumbViewShowing$android_standalone_scroll_bar_release() && MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getThumbView$android_standalone_scroll_bar_release(), x, y, getMinTouchTargetSize$android_standalone_scroll_bar_release())) {
                    this.dragStartY = y;
                    this.dragStartThumbOffset = getScrollBar().getThumbOffset();
                    getScrollBar().setDragging$android_standalone_scroll_bar_release(true);
                }
            } else if (action == 1) {
                getScrollBar().setDragging$android_standalone_scroll_bar_release(false);
            } else if (action == 2) {
                if (!getScrollBar().getIsDragging() && MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getTrackView$android_standalone_scroll_bar_release(), this.downX, this.downY, getMinTouchTargetSize$android_standalone_scroll_bar_release()) && Math.abs(y - this.downY) > getTouchSlop$android_standalone_scroll_bar_release()) {
                    if (MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getThumbView$android_standalone_scroll_bar_release(), this.downX, this.downY, getMinTouchTargetSize$android_standalone_scroll_bar_release())) {
                        this.dragStartY = this.lastY;
                        this.dragStartThumbOffset = getScrollBar().getThumbOffset();
                    } else {
                        this.dragStartY = y;
                        this.dragStartThumbOffset = (((int) y) - getScrollBar().getPaddingTop()) - (getScrollBar().getThumbView$android_standalone_scroll_bar_release().getHeight() / 2);
                        getScrollBar().scrollToThumbOffset$android_standalone_scroll_bar_release(this.dragStartThumbOffset);
                    }
                    getScrollBar().setDragging$android_standalone_scroll_bar_release(true);
                }
                if (getScrollBar().getIsDragging()) {
                    getScrollBar().scrollToThumbOffset$android_standalone_scroll_bar_release(this.dragStartThumbOffset + ((int) (y - this.dragStartY)));
                }
            } else if (action == 3) {
                getScrollBar().setDragging$android_standalone_scroll_bar_release(false);
            }
            this.lastY = y;
            return getScrollBar().getIsDragging();
        }
    }

    /* JADX INFO: compiled from: OrientationHelper.kt */
    @Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u001d\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0016H\u0010¢\u0006\u0002\b\u0018J\r\u0010\u0019\u001a\u00020\fH\u0010¢\u0006\u0002\b\u001aJ\r\u0010\u001b\u001a\u00020\u0014H\u0010¢\u0006\u0002\b\u001cJ\u0019\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u001eH\u0010¢\u0006\u0002\b\u001fJ\u0015\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0010¢\u0006\u0002\b$R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\u0004\u0018\u00010\u000e8PX\u0090\u0004¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0010R\u0016\u0010\u0011\u001a\u0004\u0018\u00010\u000e8PX\u0090\u0004¢\u0006\u0006\u001a\u0004\b\u0012\u0010\u0010¨\u0006%"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/OrientationHelper$Horizontal;", "Lcom/hieupt/android/standalonescrollbar/OrientationHelper;", "scrollBarView", "Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;", "<init>", "(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;)V", "downX", "", "downY", "lastX", "dragStartX", "dragStartThumbOffset", "", "defaultTrackDrawable", "Landroid/graphics/drawable/Drawable;", "getDefaultTrackDrawable$android_standalone_scroll_bar_release", "()Landroid/graphics/drawable/Drawable;", "defaultThumbDrawable", "getDefaultThumbDrawable$android_standalone_scroll_bar_release", "updateLayoutParams", "", "trackView", "Landroid/view/View;", "thumbView", "updateLayoutParams$android_standalone_scroll_bar_release", "getThumbOffsetRange", "getThumbOffsetRange$android_standalone_scroll_bar_release", "updateThumbOffsetLayout", "updateThumbOffsetLayout$android_standalone_scroll_bar_release", "getThumbMeasureSpec", "Lkotlin/Pair;", "getThumbMeasureSpec$android_standalone_scroll_bar_release", "onTouchEvent", "", "event", "Landroid/view/MotionEvent;", "onTouchEvent$android_standalone_scroll_bar_release", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Horizontal extends OrientationHelper {
        private float downX;
        private float downY;
        private int dragStartThumbOffset;
        private float dragStartX;
        private float lastX;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Horizontal(StandaloneScrollBar scrollBarView) {
            super(scrollBarView, null);
            Intrinsics.checkNotNullParameter(scrollBarView, "scrollBarView");
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public Drawable getDefaultTrackDrawable$android_standalone_scroll_bar_release() {
            return ContextCompat.getDrawable(getContext$android_standalone_scroll_bar_release(), R.drawable.default_horizontal_track);
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public Drawable getDefaultThumbDrawable$android_standalone_scroll_bar_release() {
            return ContextCompat.getDrawable(getContext$android_standalone_scroll_bar_release(), R.drawable.default_horizontal_thumb);
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public void updateLayoutParams$android_standalone_scroll_bar_release(View trackView, View thumbView) {
            Intrinsics.checkNotNullParameter(trackView, "trackView");
            Intrinsics.checkNotNullParameter(thumbView, "thumbView");
            trackView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
            layoutParams.gravity = 16;
            thumbView.setLayoutParams(layoutParams);
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public int getThumbOffsetRange$android_standalone_scroll_bar_release() {
            int intrinsicWidth;
            if (getScrollBar().getThumbView$android_standalone_scroll_bar_release().getWidth() != 0) {
                intrinsicWidth = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getWidth();
            } else {
                intrinsicWidth = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getBackground().getIntrinsicWidth();
            }
            return ((getScrollBar().getWidth() - getScrollBar().getPaddingStart()) - getScrollBar().getPaddingEnd()) - intrinsicWidth;
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public void updateThumbOffsetLayout$android_standalone_scroll_bar_release() {
            int thumbOffset = getScrollBar().getThumbOffset();
            int width = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getWidth();
            if (ViewExtensionsKt.isLayoutRtl(getScrollBar())) {
                ViewExtensionsKt.updateLayout$default(getScrollBar().getThumbView$android_standalone_scroll_bar_release(), (((getScrollBar().getWidth() - getScrollBar().getPaddingStart()) - getScrollBar().getPaddingEnd()) - thumbOffset) - width, 0, ((getScrollBar().getWidth() - getScrollBar().getPaddingStart()) - getScrollBar().getPaddingEnd()) - thumbOffset, 0, 10, null);
            } else {
                ViewExtensionsKt.updateLayout$default(getScrollBar().getThumbView$android_standalone_scroll_bar_release(), thumbOffset, 0, thumbOffset + width, 0, 10, null);
            }
        }

        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public Pair<Integer, Integer> getThumbMeasureSpec$android_standalone_scroll_bar_release() {
            int iMakeMeasureSpec;
            if (getScrollBar().get_thumbLength() >= 0) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn(getScrollBar().get_thumbLength(), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredWidth()), BasicMeasure.EXACTLY);
            } else if (getScrollBar().get_thumbLengthByTrackRatio() >= 0.0f) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn((int) (getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredWidth() * getScrollBar().get_thumbLengthByTrackRatio()), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredWidth()), BasicMeasure.EXACTLY);
            } else if (getScrollBar().getAutoThumbLength()) {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn((int) ((getScrollBar().getScrollableView().getViewWidth() / getScrollBar().getScrollableView().getScrollRange()) * getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredWidth()), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredWidth()), BasicMeasure.EXACTLY);
            } else {
                iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(RangesKt.coerceIn(getScrollBar().getThumbView$android_standalone_scroll_bar_release().getMeasuredWidth(), getScrollBar().get_minThumbLength(), getScrollBar().getTrackView$android_standalone_scroll_bar_release().getMeasuredWidth()), BasicMeasure.EXACTLY);
            }
            return new Pair<>(Integer.valueOf(iMakeMeasureSpec), Integer.valueOf(View.MeasureSpec.makeMeasureSpec(getScrollBar().getThumbView$android_standalone_scroll_bar_release().getMeasuredHeight(), BasicMeasure.EXACTLY)));
        }

        /* JADX WARN: Code duplicated, block: B:34:0x011c  */
        @Override // com.hieupt.android.standalonescrollbar.OrientationHelper
        public boolean onTouchEvent$android_standalone_scroll_bar_release(MotionEvent event) {
            int paddingStart;
            int width;
            int i;
            float f;
            int paddingStart2;
            int width2;
            Intrinsics.checkNotNullParameter(event, "event");
            if (!getScrollBar().getShouldShow()) {
                return false;
            }
            float x = event.getX();
            float y = event.getY();
            int action = event.getAction();
            if (action == 0) {
                this.downX = x;
                this.downY = y;
                if (getScrollBar().isTrackViewShowing$android_standalone_scroll_bar_release()) {
                    this.dragStartX = x;
                    if (MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getThumbView$android_standalone_scroll_bar_release(), x, y, getMinTouchTargetSize$android_standalone_scroll_bar_release())) {
                        this.dragStartThumbOffset = getScrollBar().getThumbOffset();
                    } else {
                        if (ViewExtensionsKt.isLayoutRtl(getScrollBar())) {
                            paddingStart = (getScrollBar().getWidth() - ((int) x)) - getScrollBar().getPaddingStart();
                            width = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getWidth() / 2;
                        } else {
                            paddingStart = ((int) x) - getScrollBar().getPaddingStart();
                            width = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getWidth() / 2;
                        }
                        this.dragStartThumbOffset = paddingStart - width;
                        getScrollBar().scrollToThumbOffset$android_standalone_scroll_bar_release(this.dragStartThumbOffset);
                    }
                    getScrollBar().setDragging$android_standalone_scroll_bar_release(true);
                } else if (getScrollBar().isThumbViewShowing$android_standalone_scroll_bar_release() && MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getThumbView$android_standalone_scroll_bar_release(), x, y, getMinTouchTargetSize$android_standalone_scroll_bar_release())) {
                    this.dragStartX = x;
                    this.dragStartThumbOffset = getScrollBar().getThumbOffset();
                    getScrollBar().setDragging$android_standalone_scroll_bar_release(true);
                }
            } else if (action == 1) {
                getScrollBar().setDragging$android_standalone_scroll_bar_release(false);
            } else if (action == 2) {
                if (!getScrollBar().getIsDragging() && MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getTrackView$android_standalone_scroll_bar_release(), this.downX, this.downY, getMinTouchTargetSize$android_standalone_scroll_bar_release()) && Math.abs(x - this.downX) > getTouchSlop$android_standalone_scroll_bar_release()) {
                    if (MotionHelper.INSTANCE.isInViewTouchTarget(getScrollBar(), getScrollBar().getThumbView$android_standalone_scroll_bar_release(), this.downX, this.downY, getMinTouchTargetSize$android_standalone_scroll_bar_release())) {
                        this.dragStartX = this.lastX;
                        this.dragStartThumbOffset = getScrollBar().getThumbOffset();
                    } else {
                        this.dragStartX = x;
                        if (ViewExtensionsKt.isLayoutRtl(getScrollBar())) {
                            paddingStart2 = (getScrollBar().getWidth() - ((int) x)) - getScrollBar().getPaddingStart();
                            width2 = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getWidth() / 2;
                        } else {
                            paddingStart2 = ((int) x) - getScrollBar().getPaddingStart();
                            width2 = getScrollBar().getThumbView$android_standalone_scroll_bar_release().getWidth() / 2;
                        }
                        this.dragStartThumbOffset = paddingStart2 - width2;
                        getScrollBar().scrollToThumbOffset$android_standalone_scroll_bar_release(this.dragStartThumbOffset);
                    }
                    getScrollBar().setDragging$android_standalone_scroll_bar_release(true);
                }
                if (getScrollBar().getIsDragging()) {
                    if (ViewExtensionsKt.isLayoutRtl(getScrollBar())) {
                        i = this.dragStartThumbOffset;
                        f = this.dragStartX - x;
                    } else {
                        i = this.dragStartThumbOffset;
                        f = x - this.dragStartX;
                    }
                    getScrollBar().scrollToThumbOffset$android_standalone_scroll_bar_release(i + ((int) f));
                }
            } else if (action == 3) {
                getScrollBar().setDragging$android_standalone_scroll_bar_release(false);
            }
            this.lastX = x;
            return getScrollBar().getIsDragging();
        }
    }
}
