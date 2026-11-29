package com.hieupt.android.standalonescrollbar.visibilitymanager;

import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.Interpolator;
import androidx.interpolator.view.animation.FastOutLinearInInterpolator;
import androidx.interpolator.view.animation.LinearOutSlowInInterpolator;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FadeVisibilityManager.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0006\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u001b\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0010\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0010\u0010\f\u001a\u00020\b2\u0006\u0010\r\u001a\u00020\u000bH\u0016J \u0010\u000e\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\bH\u0016J \u0010\u0011\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\bH\u0016J \u0010\u0012\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\bH\u0016J \u0010\u0013\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\bH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/visibilitymanager/FadeVisibilityManager;", "Lcom/hieupt/android/standalonescrollbar/visibilitymanager/VisibilityManager;", "showDuration", "", "hideDuration", "<init>", "(JJ)V", "isShowingScrollbar", "", "isTrackViewShowing", "trackView", "Landroid/view/View;", "isThumbViewShowing", "thumbView", "showScrollbar", "", "isLayoutRtl", "hideScrollbar", "showScrollbarImmediately", "hideScrollbarImmediately", "Companion", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class FadeVisibilityManager implements VisibilityManager {
    private static final long HIDE_DURATION_MILLIS = 200;
    private static final long SHOW_DURATION_MILLIS = 150;
    private final long hideDuration;
    private boolean isShowingScrollbar;
    private final long showDuration;
    private static final Interpolator SHOW_SCROLLBAR_INTERPOLATOR = new LinearOutSlowInInterpolator();
    private static final Interpolator HIDE_SCROLLBAR_INTERPOLATOR = new FastOutLinearInInterpolator();

    public FadeVisibilityManager() {
        this(0L, 0L, 3, null);
    }

    public FadeVisibilityManager(long j, long j2) {
        this.showDuration = j;
        this.hideDuration = j2;
        this.isShowingScrollbar = true;
    }

    public /* synthetic */ FadeVisibilityManager(long j, long j2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? 150L : j, (i & 2) != 0 ? HIDE_DURATION_MILLIS : j2);
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void hideScrollbar(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        if (this.isShowingScrollbar) {
            this.isShowingScrollbar = false;
            ViewPropertyAnimator duration = trackView.animate().alpha(0.0f).setDuration(this.hideDuration);
            Interpolator interpolator = HIDE_SCROLLBAR_INTERPOLATOR;
            duration.setInterpolator(interpolator).start();
            thumbView.animate().alpha(0.0f).setDuration(this.hideDuration).setInterpolator(interpolator).start();
        }
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void hideScrollbarImmediately(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        this.isShowingScrollbar = false;
        trackView.animate().cancel();
        trackView.setAlpha(0.0f);
        thumbView.animate().cancel();
        thumbView.setAlpha(0.0f);
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public boolean isThumbViewShowing(View thumbView) {
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        return thumbView.getAlpha() > 0.0f;
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public boolean isTrackViewShowing(View trackView) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        return trackView.getAlpha() > 0.0f;
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void showScrollbar(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        if (this.isShowingScrollbar) {
            return;
        }
        this.isShowingScrollbar = true;
        ViewPropertyAnimator duration = trackView.animate().alpha(1.0f).setDuration(this.showDuration);
        Interpolator interpolator = SHOW_SCROLLBAR_INTERPOLATOR;
        duration.setInterpolator(interpolator).start();
        thumbView.animate().alpha(1.0f).setDuration(this.showDuration).setInterpolator(interpolator).start();
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void showScrollbarImmediately(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        this.isShowingScrollbar = true;
        trackView.animate().cancel();
        trackView.setAlpha(1.0f);
        thumbView.animate().cancel();
        thumbView.setAlpha(1.0f);
    }
}
