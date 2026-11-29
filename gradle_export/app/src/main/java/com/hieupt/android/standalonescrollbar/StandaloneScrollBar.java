package com.hieupt.android.standalonescrollbar;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import com.facebook.places.model.PlaceFields;
import com.google.android.gms.common.ConnectionResult;
import com.hieupt.android.standalonescrollbar.visibilitymanager.FadeVisibilityManager;
import com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Unit;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: StandaloneScrollBar.kt */
/* JADX INFO: loaded from: classes4.dex */
@Metadata(d1 = {"\u0000\u0086\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0002\b/\n\u0002\u0010\u0002\n\u0002\b\u0018\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u0000 \u0093\u00012\u00020\u0001:\u0004\u0092\u0001\u0093\u0001B\u0011\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005B\u001b\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0004\b\u0004\u0010\bB#\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0004\b\u0004\u0010\u000bJ\u001e\u0010w\u001a\u00020x2\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\b\b\u0002\u0010\t\u001a\u00020\nH\u0002J\b\u0010y\u001a\u00020xH\u0002J\b\u0010z\u001a\u00020xH\u0002J\b\u0010{\u001a\u00020xH\u0002J\b\u0010|\u001a\u00020xH\u0002J\b\u0010}\u001a\u00020xH\u0002J\b\u0010~\u001a\u00020xH\u0002J\b\u0010\u007f\u001a\u00020xH\u0002J\u000f\u0010\u0080\u0001\u001a\u00020x2\u0006\u0010'\u001a\u00020(J\u0010\u0010\u0081\u0001\u001a\u00020x2\u0007\u0010\u0082\u0001\u001a\u00020\nJ\u0012\u0010\u0083\u0001\u001a\u00020x2\t\b\u0001\u0010\u0084\u0001\u001a\u00020\nJ\u0012\u0010\u0085\u0001\u001a\u00020x2\t\b\u0001\u0010\u0084\u0001\u001a\u00020\nJ\u0017\u0010\u0086\u0001\u001a\u00020x2\u0006\u0010.\u001a\u00020\nH\u0000¢\u0006\u0003\b\u0087\u0001J\t\u0010\u0088\u0001\u001a\u00020xH\u0002J\u0012\u0010\u0089\u0001\u001a\u00020x2\u0007\u0010\u008a\u0001\u001a\u00020(H\u0002J\u0012\u0010\u008b\u0001\u001a\u00020x2\u0007\u0010\u008a\u0001\u001a\u00020(H\u0002J\u001b\u0010\u008c\u0001\u001a\u00020x2\u0007\u0010\u008d\u0001\u001a\u00020\n2\u0007\u0010\u008e\u0001\u001a\u00020\nH\u0014J\u0013\u0010\u008f\u0001\u001a\u00020\u00182\b\u0010\u0090\u0001\u001a\u00030\u0091\u0001H\u0016R\u000e\u0010\f\u001a\u00020\rX\u0082.¢\u0006\u0002\n\u0000R\u001b\u0010\u000e\u001a\u00020\u000f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0012\u0010\u0013\u001a\u0004\b\u0010\u0010\u0011R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u00020\u00188BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u0019R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010'\u001a\u00020(X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b)\u0010*\"\u0004\b+\u0010,R\u001e\u0010.\u001a\u00020\n2\u0006\u0010-\u001a\u00020\n@BX\u0080\u000e¢\u0006\b\n\u0000\u001a\u0004\b/\u00100R\u001b\u00101\u001a\u0002028@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b5\u0010\u0013\u001a\u0004\b3\u00104R\u001b\u00106\u001a\u0002028@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b8\u0010\u0013\u001a\u0004\b7\u00104R\u001e\u00109\u001a\u00020\u00182\u0006\u0010-\u001a\u00020\u0018@BX\u0080\u000e¢\u0006\b\n\u0000\u001a\u0004\b:\u0010\u0019R$\u0010;\u001a\u00020\u00182\u0006\u0010-\u001a\u00020\u0018@@X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b<\u0010\u0019\"\u0004\b=\u0010>R\u0014\u0010?\u001a\u00020\u00188@X\u0080\u0004¢\u0006\u0006\u001a\u0004\b@\u0010\u0019R\u0014\u0010A\u001a\u00020\u00188@X\u0080\u0004¢\u0006\u0006\u001a\u0004\bB\u0010\u0019R$\u0010C\u001a\u00020!2\u0006\u0010-\u001a\u00020!8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bD\u0010E\"\u0004\bF\u0010GR$\u0010I\u001a\u00020H2\u0006\u0010-\u001a\u00020H@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bJ\u0010K\"\u0004\bL\u0010MR(\u0010N\u001a\u0004\u0018\u00010\u001b2\b\u0010-\u001a\u0004\u0018\u00010\u001b8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bO\u0010P\"\u0004\bQ\u0010RR(\u0010S\u001a\u0004\u0018\u00010\u001b2\b\u0010-\u001a\u0004\u0018\u00010\u001b8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bT\u0010P\"\u0004\bU\u0010RR(\u0010V\u001a\u0004\u0018\u00010\u001e2\b\u0010-\u001a\u0004\u0018\u00010\u001e8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bW\u0010X\"\u0004\bY\u0010ZR(\u0010[\u001a\u0004\u0018\u00010\u001e2\b\u0010-\u001a\u0004\u0018\u00010\u001e8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\b\\\u0010X\"\u0004\b]\u0010ZR\u001a\u0010^\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b_\u0010\u0019\"\u0004\b`\u0010>R\u0011\u0010a\u001a\u00020\u00188F¢\u0006\u0006\u001a\u0004\ba\u0010\u0019R\u0011\u0010b\u001a\u00020\u00188F¢\u0006\u0006\u001a\u0004\bb\u0010\u0019R$\u0010c\u001a\u00020\u00152\u0006\u0010-\u001a\u00020\u00158F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bd\u0010e\"\u0004\bf\u0010gR$\u0010h\u001a\u00020\n2\u0006\u0010-\u001a\u00020\n8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bi\u00100\"\u0004\bj\u0010kR$\u0010l\u001a\u00020\n2\u0006\u0010-\u001a\u00020\n8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bm\u00100\"\u0004\bn\u0010kR$\u0010o\u001a\u00020&2\u0006\u0010-\u001a\u00020&8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\bp\u0010q\"\u0004\br\u0010sR\u001a\u0010t\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bu\u0010\u0019\"\u0004\bv\u0010>¨\u0006\u0094\u0001"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;", "Landroid/widget/FrameLayout;", PlaceFields.CONTEXT, "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "attrs", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "defStyleAttr", "", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "orientationHelper", "Lcom/hieupt/android/standalonescrollbar/OrientationHelper;", "autoHideScrollbarRunnable", "Ljava/lang/Runnable;", "getAutoHideScrollbarRunnable", "()Ljava/lang/Runnable;", "autoHideScrollbarRunnable$delegate", "Lkotlin/Lazy;", "lastScrollRange", "", "lastScrollOffsetRange", "isLayoutDirty", "", "()Z", "_customTrackDrawable", "Landroid/graphics/drawable/Drawable;", "_customThumbDrawable", "_defaultTrackTint", "Landroid/content/res/ColorStateList;", "_defaultThumbTint", "_orientation", "Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar$Orientation;", "_delayBeforeAutoHide", "_minThumbLength", "_thumbLength", "_thumbLengthByTrackRatio", "", "scrollableView", "Lcom/hieupt/android/standalonescrollbar/ScrollableView;", "getScrollableView", "()Lcom/hieupt/android/standalonescrollbar/ScrollableView;", "setScrollableView", "(Lcom/hieupt/android/standalonescrollbar/ScrollableView;)V", "value", "thumbOffset", "getThumbOffset$android_standalone_scroll_bar_release", "()I", "trackView", "Landroid/view/View;", "getTrackView$android_standalone_scroll_bar_release", "()Landroid/view/View;", "trackView$delegate", "thumbView", "getThumbView$android_standalone_scroll_bar_release", "thumbView$delegate", "shouldShow", "getShouldShow$android_standalone_scroll_bar_release", "isDragging", "isDragging$android_standalone_scroll_bar_release", "setDragging$android_standalone_scroll_bar_release", "(Z)V", "isTrackViewShowing", "isTrackViewShowing$android_standalone_scroll_bar_release", "isThumbViewShowing", "isThumbViewShowing$android_standalone_scroll_bar_release", "orientation", "getOrientation", "()Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar$Orientation;", "setOrientation", "(Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar$Orientation;)V", "Lcom/hieupt/android/standalonescrollbar/visibilitymanager/VisibilityManager;", "visibilityManager", "getVisibilityManager", "()Lcom/hieupt/android/standalonescrollbar/visibilitymanager/VisibilityManager;", "setVisibilityManager", "(Lcom/hieupt/android/standalonescrollbar/visibilitymanager/VisibilityManager;)V", "customTrackDrawable", "getCustomTrackDrawable", "()Landroid/graphics/drawable/Drawable;", "setCustomTrackDrawable", "(Landroid/graphics/drawable/Drawable;)V", "customThumbDrawable", "getCustomThumbDrawable", "setCustomThumbDrawable", "defaultTrackTint", "getDefaultTrackTint", "()Landroid/content/res/ColorStateList;", "setDefaultTrackTint", "(Landroid/content/res/ColorStateList;)V", "defaultThumbTint", "getDefaultThumbTint", "setDefaultThumbTint", "draggable", "getDraggable", "setDraggable", "isAlwaysShown", "isAlwaysHidden", "delayBeforeAutoHide", "getDelayBeforeAutoHide", "()J", "setDelayBeforeAutoHide", "(J)V", "minThumbLength", "getMinThumbLength", "setMinThumbLength", "(I)V", "thumbLength", "getThumbLength", "setThumbLength", "thumbLengthByTrackRatio", "getThumbLengthByTrackRatio", "()F", "setThumbLengthByTrackRatio", "(F)V", "autoThumbLength", "getAutoThumbLength", "setAutoThumbLength", "init", "", "postAutoHideScrollbar", "cancelAutoHideScrollbar", "autoHideScrollbar", "showScrollbar", "hideScrollbar", "showScrollbarImmediately", "hideScrollbarImmediately", "attachTo", "scrollTo", TypedValues.CycleType.S_WAVE_OFFSET, "setCustomTrackDrawableResource", "resId", "setCustomThumbDrawableResource", "scrollToThumbOffset", "scrollToThumbOffset$android_standalone_scroll_bar_release", "updateScrollbarState", "onScrollChanged", "caller", "onPreDraw", "onMeasure", "widthMeasureSpec", "heightMeasureSpec", "onTouchEvent", "event", "Landroid/view/MotionEvent;", "Orientation", "Companion", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class StandaloneScrollBar extends FrameLayout {
    public static final long AUTO_HIDE_SCROLLBAR_DELAY_INFINITY_MILLIS = -1;
    public static final long AUTO_HIDE_SCROLLBAR_DELAY_ZERO_MILLIS = 0;
    public static final long DEFAULT_AUTO_HIDE_SCROLLBAR_DELAY_MILLIS = 1500;
    private Drawable _customThumbDrawable;
    private Drawable _customTrackDrawable;
    private ColorStateList _defaultThumbTint;
    private ColorStateList _defaultTrackTint;
    private long _delayBeforeAutoHide;
    private int _minThumbLength;
    private Orientation _orientation;
    private int _thumbLength;
    private float _thumbLengthByTrackRatio;

    /* JADX INFO: renamed from: autoHideScrollbarRunnable$delegate, reason: from kotlin metadata */
    private final Lazy autoHideScrollbarRunnable;
    private boolean autoThumbLength;
    private boolean draggable;
    private boolean isDragging;
    private long lastScrollOffsetRange;
    private long lastScrollRange;
    private OrientationHelper orientationHelper;
    public ScrollableView scrollableView;
    private boolean shouldShow;
    private int thumbOffset;

    /* JADX INFO: renamed from: thumbView$delegate, reason: from kotlin metadata */
    private final Lazy thumbView;

    /* JADX INFO: renamed from: trackView$delegate, reason: from kotlin metadata */
    private final Lazy trackView;
    private VisibilityManager visibilityManager;

    /* JADX INFO: compiled from: StandaloneScrollBar.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar$Orientation;", "", "<init>", "(Ljava/lang/String;I)V", "VERTICAL", "HORIZONTAL", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public enum Orientation {
        VERTICAL,
        HORIZONTAL;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        public static EnumEntries<Orientation> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: StandaloneScrollBar.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[Orientation.values().length];
            try {
                iArr[Orientation.VERTICAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Runnable autoHideScrollbarRunnable_delegate$lambda$1(final StandaloneScrollBar standaloneScrollBar) {
        return new Runnable() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.autoHideScrollbar();
            }
        };
    }

    private final Runnable getAutoHideScrollbarRunnable() {
        return (Runnable) this.autoHideScrollbarRunnable.getValue();
    }

    private final boolean isLayoutDirty() {
        return (this.lastScrollRange == getScrollableView().getScrollRange() && this.lastScrollOffsetRange == getScrollableView().getScrollOffsetRange()) ? false : true;
    }

    public final ScrollableView getScrollableView() {
        ScrollableView scrollableView = this.scrollableView;
        if (scrollableView != null) {
            return scrollableView;
        }
        Intrinsics.throwUninitializedPropertyAccessException("scrollableView");
        return null;
    }

    public final void setScrollableView(ScrollableView scrollableView) {
        Intrinsics.checkNotNullParameter(scrollableView, "<set-?>");
        this.scrollableView = scrollableView;
    }

    /* JADX INFO: renamed from: getThumbOffset$android_standalone_scroll_bar_release, reason: from getter */
    public final int getThumbOffset() {
        return this.thumbOffset;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final FrameLayout trackView_delegate$lambda$2(StandaloneScrollBar standaloneScrollBar) {
        return new FrameLayout(standaloneScrollBar.getContext());
    }

    public final View getTrackView$android_standalone_scroll_bar_release() {
        return (View) this.trackView.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final FrameLayout thumbView_delegate$lambda$3(StandaloneScrollBar standaloneScrollBar) {
        return new FrameLayout(standaloneScrollBar.getContext());
    }

    public final View getThumbView$android_standalone_scroll_bar_release() {
        return (View) this.thumbView.getValue();
    }

    /* JADX INFO: renamed from: getShouldShow$android_standalone_scroll_bar_release, reason: from getter */
    public final boolean getShouldShow() {
        return this.shouldShow;
    }

    /* JADX INFO: renamed from: isDragging$android_standalone_scroll_bar_release, reason: from getter */
    public final boolean getIsDragging() {
        return this.isDragging;
    }

    public final void setDragging$android_standalone_scroll_bar_release(boolean z) {
        if (this.isDragging != z) {
            this.isDragging = z;
            if (z) {
                getParent().requestDisallowInterceptTouchEvent(true);
            }
            getTrackView$android_standalone_scroll_bar_release().setPressed(z);
            getThumbView$android_standalone_scroll_bar_release().setPressed(z);
            if (z) {
                showScrollbar();
            } else {
                postAutoHideScrollbar();
            }
        }
    }

    public final boolean isTrackViewShowing$android_standalone_scroll_bar_release() {
        return this.visibilityManager.isTrackViewShowing(getTrackView$android_standalone_scroll_bar_release());
    }

    public final boolean isThumbViewShowing$android_standalone_scroll_bar_release() {
        return this.visibilityManager.isThumbViewShowing(getThumbView$android_standalone_scroll_bar_release());
    }

    /* JADX INFO: renamed from: getOrientation, reason: from getter */
    public final Orientation get_orientation() {
        return this._orientation;
    }

    public final void setOrientation(Orientation value) {
        OrientationHelper.Horizontal horizontal;
        OrientationHelper.Horizontal horizontal2;
        Intrinsics.checkNotNullParameter(value, "value");
        if (value != this._orientation) {
            this._orientation = value;
            if (WhenMappings.$EnumSwitchMapping$0[value.ordinal()] == 1) {
                horizontal2 = new OrientationHelper.Vertical(this);
            } else {
                horizontal2 = new OrientationHelper.Horizontal(this);
            }
            this.orientationHelper = horizontal2;
            requestLayout();
        }
        if (this.orientationHelper == null) {
            if (WhenMappings.$EnumSwitchMapping$0[value.ordinal()] == 1) {
                horizontal = new OrientationHelper.Vertical(this);
            } else {
                horizontal = new OrientationHelper.Horizontal(this);
            }
            this.orientationHelper = horizontal;
        }
    }

    public final VisibilityManager getVisibilityManager() {
        return this.visibilityManager;
    }

    public final void setVisibilityManager(VisibilityManager value) {
        Intrinsics.checkNotNullParameter(value, "value");
        if (this.scrollableView == null) {
            this.visibilityManager = value;
            return;
        }
        throw new IllegalArgumentException("VisibilityManager must be set before StandaloneScrollBar attach to a ScrollableView");
    }

    /* JADX INFO: renamed from: getCustomTrackDrawable, reason: from getter */
    public final Drawable get_customTrackDrawable() {
        return this._customTrackDrawable;
    }

    public final void setCustomTrackDrawable(Drawable drawable) {
        this._customTrackDrawable = drawable;
        getTrackView$android_standalone_scroll_bar_release().setBackground(drawable);
    }

    /* JADX INFO: renamed from: getCustomThumbDrawable, reason: from getter */
    public final Drawable get_customThumbDrawable() {
        return this._customThumbDrawable;
    }

    public final void setCustomThumbDrawable(Drawable drawable) {
        this._customThumbDrawable = drawable;
        getThumbView$android_standalone_scroll_bar_release().setBackground(drawable);
    }

    /* JADX INFO: renamed from: getDefaultTrackTint, reason: from getter */
    public final ColorStateList get_defaultTrackTint() {
        return this._defaultTrackTint;
    }

    public final void setDefaultTrackTint(ColorStateList colorStateList) {
        this._defaultTrackTint = colorStateList;
        if (this._customTrackDrawable == null) {
            ViewCompat.setBackgroundTintList(getTrackView$android_standalone_scroll_bar_release(), colorStateList);
        }
    }

    /* JADX INFO: renamed from: getDefaultThumbTint, reason: from getter */
    public final ColorStateList get_defaultThumbTint() {
        return this._defaultThumbTint;
    }

    public final void setDefaultThumbTint(ColorStateList colorStateList) {
        this._defaultThumbTint = colorStateList;
        if (this._customThumbDrawable == null) {
            ViewCompat.setBackgroundTintList(getThumbView$android_standalone_scroll_bar_release(), colorStateList);
        }
    }

    public final boolean getDraggable() {
        return this.draggable;
    }

    public final void setDraggable(boolean z) {
        this.draggable = z;
    }

    public final boolean isAlwaysShown() {
        return this._delayBeforeAutoHide < 0;
    }

    public final boolean isAlwaysHidden() {
        return this._delayBeforeAutoHide == 0;
    }

    /* JADX INFO: renamed from: getDelayBeforeAutoHide, reason: from getter */
    public final long get_delayBeforeAutoHide() {
        return this._delayBeforeAutoHide;
    }

    public final void setDelayBeforeAutoHide(long j) {
        long jCoerceAtLeast = RangesKt.coerceAtLeast(j, -1L);
        this._delayBeforeAutoHide = jCoerceAtLeast;
        if (jCoerceAtLeast < 0) {
            showScrollbar();
        } else if (jCoerceAtLeast == 0) {
            hideScrollbarImmediately();
        } else {
            postAutoHideScrollbar();
        }
    }

    /* JADX INFO: renamed from: getMinThumbLength, reason: from getter */
    public final int get_minThumbLength() {
        return this._minThumbLength;
    }

    public final void setMinThumbLength(int i) {
        int iMax = Math.max(i, 0);
        if (iMax != this._minThumbLength) {
            this._minThumbLength = iMax;
            requestLayout();
        }
    }

    /* JADX INFO: renamed from: getThumbLength, reason: from getter */
    public final int get_thumbLength() {
        return this._thumbLength;
    }

    public final void setThumbLength(int i) {
        if (i != this._thumbLength) {
            this._thumbLength = i;
            requestLayout();
        }
    }

    /* JADX INFO: renamed from: getThumbLengthByTrackRatio, reason: from getter */
    public final float get_thumbLengthByTrackRatio() {
        return this._thumbLengthByTrackRatio;
    }

    public final void setThumbLengthByTrackRatio(float f) {
        if (f == this._thumbLengthByTrackRatio) {
            return;
        }
        this._thumbLengthByTrackRatio = f;
        requestLayout();
    }

    public final boolean getAutoThumbLength() {
        return this.autoThumbLength;
    }

    public final void setAutoThumbLength(boolean z) {
        this.autoThumbLength = z;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StandaloneScrollBar(Context context) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        this.autoHideScrollbarRunnable = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.autoHideScrollbarRunnable_delegate$lambda$1(this.f$0);
            }
        });
        this.lastScrollRange = Long.MIN_VALUE;
        this.lastScrollOffsetRange = Long.MIN_VALUE;
        this._orientation = Orientation.VERTICAL;
        this._delayBeforeAutoHide = 1500L;
        this._thumbLength = Integer.MIN_VALUE;
        this._thumbLengthByTrackRatio = Float.NaN;
        this.trackView = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.trackView_delegate$lambda$2(this.f$0);
            }
        });
        this.thumbView = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.thumbView_delegate$lambda$3(this.f$0);
            }
        });
        this.visibilityManager = new FadeVisibilityManager(0L, 0L, 3, null);
        this.draggable = true;
        init$default(this, null, 0, 3, null);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StandaloneScrollBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Intrinsics.checkNotNullParameter(context, "context");
        this.autoHideScrollbarRunnable = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.autoHideScrollbarRunnable_delegate$lambda$1(this.f$0);
            }
        });
        this.lastScrollRange = Long.MIN_VALUE;
        this.lastScrollOffsetRange = Long.MIN_VALUE;
        this._orientation = Orientation.VERTICAL;
        this._delayBeforeAutoHide = 1500L;
        this._thumbLength = Integer.MIN_VALUE;
        this._thumbLengthByTrackRatio = Float.NaN;
        this.trackView = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.trackView_delegate$lambda$2(this.f$0);
            }
        });
        this.thumbView = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.thumbView_delegate$lambda$3(this.f$0);
            }
        });
        this.visibilityManager = new FadeVisibilityManager(0L, 0L, 3, null);
        this.draggable = true;
        init$default(this, attributeSet, 0, 2, null);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StandaloneScrollBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Intrinsics.checkNotNullParameter(context, "context");
        this.autoHideScrollbarRunnable = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.autoHideScrollbarRunnable_delegate$lambda$1(this.f$0);
            }
        });
        this.lastScrollRange = Long.MIN_VALUE;
        this.lastScrollOffsetRange = Long.MIN_VALUE;
        this._orientation = Orientation.VERTICAL;
        this._delayBeforeAutoHide = 1500L;
        this._thumbLength = Integer.MIN_VALUE;
        this._thumbLengthByTrackRatio = Float.NaN;
        this.trackView = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.trackView_delegate$lambda$2(this.f$0);
            }
        });
        this.thumbView = LazyKt.lazy(new Function0() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return StandaloneScrollBar.thumbView_delegate$lambda$3(this.f$0);
            }
        });
        this.visibilityManager = new FadeVisibilityManager(0L, 0L, 3, null);
        this.draggable = true;
        init(attributeSet, i);
    }

    static /* synthetic */ void init$default(StandaloneScrollBar standaloneScrollBar, AttributeSet attributeSet, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            attributeSet = null;
        }
        if ((i2 & 2) != 0) {
            i = 0;
        }
        standaloneScrollBar.init(attributeSet, i);
    }

    private final void init(AttributeSet attrs, int defStyleAttr) {
        Orientation orientation;
        TypedArray typedArrayObtainStyledAttributes = getContext().getTheme().obtainStyledAttributes(attrs, R.styleable.StandaloneScrollBar, defStyleAttr, 0);
        Intrinsics.checkNotNullExpressionValue(typedArrayObtainStyledAttributes, "obtainStyledAttributes(...)");
        this._customTrackDrawable = typedArrayObtainStyledAttributes.getDrawable(R.styleable.StandaloneScrollBar_scrollbarTrackDrawable);
        this._customThumbDrawable = typedArrayObtainStyledAttributes.getDrawable(R.styleable.StandaloneScrollBar_scrollbarThumbDrawable);
        this._defaultTrackTint = typedArrayObtainStyledAttributes.getColorStateList(R.styleable.StandaloneScrollBar_scrollbarDefaultTrackTint);
        this._defaultThumbTint = typedArrayObtainStyledAttributes.getColorStateList(R.styleable.StandaloneScrollBar_scrollbarDefaultThumbTint);
        if (typedArrayObtainStyledAttributes.getInt(R.styleable.StandaloneScrollBar_scrollbarOrientation, 0) == 0) {
            orientation = Orientation.VERTICAL;
        } else {
            orientation = Orientation.HORIZONTAL;
        }
        setOrientation(orientation);
        this._delayBeforeAutoHide = RangesKt.coerceAtLeast(typedArrayObtainStyledAttributes.getInt(R.styleable.StandaloneScrollBar_scrollbarDelayBeforeAutoHideDuration, ConnectionResult.DRIVE_EXTERNAL_STORAGE_REQUIRED), -1);
        this._minThumbLength = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.StandaloneScrollBar_scrollbarMinThumbLength, 0);
        this._thumbLength = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.StandaloneScrollBar_scrollbarThumbLength, Integer.MIN_VALUE);
        this._thumbLengthByTrackRatio = typedArrayObtainStyledAttributes.getFloat(R.styleable.StandaloneScrollBar_scrollbarThumbLengthByTrackRatio, Float.NaN);
        this.autoThumbLength = typedArrayObtainStyledAttributes.getBoolean(R.styleable.StandaloneScrollBar_scrollbarAutoThumbLength, false);
        this.draggable = typedArrayObtainStyledAttributes.getBoolean(R.styleable.StandaloneScrollBar_scrollbarDraggable, true);
        addView(getTrackView$android_standalone_scroll_bar_release());
        addView(getThumbView$android_standalone_scroll_bar_release());
        Unit unit = Unit.INSTANCE;
        typedArrayObtainStyledAttributes.recycle();
    }

    private final void postAutoHideScrollbar() {
        cancelAutoHideScrollbar();
        if (isAlwaysShown()) {
            return;
        }
        if (isAlwaysHidden()) {
            hideScrollbarImmediately();
        } else {
            postDelayed(getAutoHideScrollbarRunnable(), this._delayBeforeAutoHide);
        }
    }

    private final void cancelAutoHideScrollbar() {
        removeCallbacks(getAutoHideScrollbarRunnable());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void autoHideScrollbar() {
        if (this.isDragging || isAlwaysShown()) {
            return;
        }
        hideScrollbar();
    }

    private final void showScrollbar() {
        cancelAutoHideScrollbar();
        this.visibilityManager.showScrollbar(getTrackView$android_standalone_scroll_bar_release(), getThumbView$android_standalone_scroll_bar_release(), ViewExtensionsKt.isLayoutRtl(this));
    }

    private final void hideScrollbar() {
        this.visibilityManager.hideScrollbar(getTrackView$android_standalone_scroll_bar_release(), getThumbView$android_standalone_scroll_bar_release(), ViewExtensionsKt.isLayoutRtl(this));
    }

    private final void showScrollbarImmediately() {
        this.visibilityManager.showScrollbarImmediately(getTrackView$android_standalone_scroll_bar_release(), getThumbView$android_standalone_scroll_bar_release(), ViewExtensionsKt.isLayoutRtl(this));
    }

    private final void hideScrollbarImmediately() {
        cancelAutoHideScrollbar();
        this.visibilityManager.hideScrollbarImmediately(getTrackView$android_standalone_scroll_bar_release(), getThumbView$android_standalone_scroll_bar_release(), ViewExtensionsKt.isLayoutRtl(this));
    }

    public final void attachTo(ScrollableView scrollableView) {
        Intrinsics.checkNotNullParameter(scrollableView, "scrollableView");
        scrollableView.addOnScrollChangedListener(new StandaloneScrollBar$attachTo$1$1(this));
        scrollableView.addOnDraw(new StandaloneScrollBar$attachTo$1$2(this));
        setScrollableView(scrollableView);
    }

    public final void scrollTo(int offset) {
        getScrollableView().scrollTo(offset);
    }

    public final void setCustomTrackDrawableResource(int resId) {
        setCustomTrackDrawable(ContextCompat.getDrawable(getContext(), resId));
    }

    public final void setCustomThumbDrawableResource(int resId) {
        setCustomThumbDrawable(ContextCompat.getDrawable(getContext(), resId));
    }

    public final void scrollToThumbOffset$android_standalone_scroll_bar_release(int thumbOffset) {
        OrientationHelper orientationHelper = this.orientationHelper;
        if (orientationHelper == null) {
            Intrinsics.throwUninitializedPropertyAccessException("orientationHelper");
            orientationHelper = null;
        }
        int thumbOffsetRange$android_standalone_scroll_bar_release = orientationHelper.getThumbOffsetRange$android_standalone_scroll_bar_release();
        scrollTo((int) ((getScrollableView().getScrollOffsetRange() * ((long) RangesKt.coerceIn(thumbOffset, 0, thumbOffsetRange$android_standalone_scroll_bar_release))) / ((long) thumbOffsetRange$android_standalone_scroll_bar_release)));
    }

    private final void updateScrollbarState() {
        long scrollOffsetRange = getScrollableView().getScrollOffsetRange();
        long thumbOffsetRange$android_standalone_scroll_bar_release = 0;
        boolean z = scrollOffsetRange > 0;
        this.shouldShow = z;
        if (z) {
            OrientationHelper orientationHelper = this.orientationHelper;
            if (orientationHelper == null) {
                Intrinsics.throwUninitializedPropertyAccessException("orientationHelper");
                orientationHelper = null;
            }
            thumbOffsetRange$android_standalone_scroll_bar_release = (((long) orientationHelper.getThumbOffsetRange$android_standalone_scroll_bar_release()) * getScrollableView().getScrollOffset()) / scrollOffsetRange;
        }
        this.thumbOffset = (int) thumbOffsetRange$android_standalone_scroll_bar_release;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onScrollChanged(ScrollableView caller) {
        if (caller != getScrollableView() || isAlwaysHidden()) {
            return;
        }
        updateScrollbarState();
        if (this.shouldShow) {
            showScrollbar();
            postAutoHideScrollbar();
        } else {
            hideScrollbarImmediately();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onPreDraw(ScrollableView caller) {
        if (caller != getScrollableView() || isAlwaysHidden()) {
            return;
        }
        if (this.autoThumbLength && isLayoutDirty()) {
            requestLayout();
        }
        this.lastScrollRange = getScrollableView().getScrollRange();
        this.lastScrollOffsetRange = getScrollableView().getScrollOffsetRange();
        updateScrollbarState();
        if (this.shouldShow) {
            StandaloneScrollBar standaloneScrollBar = this;
            if (standaloneScrollBar.isLaidOut() && !standaloneScrollBar.isLayoutRequested()) {
                OrientationHelper orientationHelper = this.orientationHelper;
                if (orientationHelper == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("orientationHelper");
                    orientationHelper = null;
                }
                orientationHelper.updateThumbOffsetLayout$android_standalone_scroll_bar_release();
                return;
            }
            standaloneScrollBar.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.hieupt.android.standalonescrollbar.StandaloneScrollBar$onPreDraw$$inlined$doOnLayout$1
                @Override // android.view.View.OnLayoutChangeListener
                public void onLayoutChange(View view, int left, int top, int right, int bottom, int oldLeft, int oldTop, int oldRight, int oldBottom) {
                    view.removeOnLayoutChangeListener(this);
                    OrientationHelper orientationHelper2 = this.this$0.orientationHelper;
                    if (orientationHelper2 == null) {
                        Intrinsics.throwUninitializedPropertyAccessException("orientationHelper");
                        orientationHelper2 = null;
                    }
                    orientationHelper2.updateThumbOffsetLayout$android_standalone_scroll_bar_release();
                }
            });
            return;
        }
        hideScrollbarImmediately();
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        super.onMeasure(widthMeasureSpec, heightMeasureSpec);
        if (get_thumbLength() >= 0 || get_thumbLengthByTrackRatio() >= 0.0f || this.autoThumbLength || get_minThumbLength() > 0) {
            OrientationHelper orientationHelper = this.orientationHelper;
            if (orientationHelper == null) {
                Intrinsics.throwUninitializedPropertyAccessException("orientationHelper");
                orientationHelper = null;
            }
            Pair<Integer, Integer> thumbMeasureSpec$android_standalone_scroll_bar_release = orientationHelper.getThumbMeasureSpec$android_standalone_scroll_bar_release();
            getThumbView$android_standalone_scroll_bar_release().measure(thumbMeasureSpec$android_standalone_scroll_bar_release.component1().intValue(), thumbMeasureSpec$android_standalone_scroll_bar_release.component2().intValue());
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        if (!this.draggable) {
            return false;
        }
        OrientationHelper orientationHelper = this.orientationHelper;
        if (orientationHelper == null) {
            Intrinsics.throwUninitializedPropertyAccessException("orientationHelper");
            orientationHelper = null;
        }
        return orientationHelper.onTouchEvent$android_standalone_scroll_bar_release(event);
    }
}
