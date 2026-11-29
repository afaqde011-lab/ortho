package com.hieupt.android.standalonescrollbar.visibilitymanager;

import android.view.View;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SimpleVisibilityManager.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0005\bÆ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\b\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0007H\u0016J \u0010\n\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\u0005H\u0016J \u0010\r\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\u0005H\u0016J \u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\u0005H\u0016J \u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\u0005H\u0016¨\u0006\u0010"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/visibilitymanager/SimpleVisibilityManager;", "Lcom/hieupt/android/standalonescrollbar/visibilitymanager/VisibilityManager;", "<init>", "()V", "isTrackViewShowing", "", "trackView", "Landroid/view/View;", "isThumbViewShowing", "thumbView", "showScrollbar", "", "isLayoutRtl", "hideScrollbar", "showScrollbarImmediately", "hideScrollbarImmediately", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class SimpleVisibilityManager implements VisibilityManager {
    public static final SimpleVisibilityManager INSTANCE = new SimpleVisibilityManager();

    private SimpleVisibilityManager() {
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void hideScrollbar(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        hideScrollbarImmediately(trackView, thumbView, isLayoutRtl);
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void hideScrollbarImmediately(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        trackView.setVisibility(4);
        thumbView.setVisibility(4);
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public boolean isThumbViewShowing(View thumbView) {
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        return thumbView.getVisibility() == 0;
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public boolean isTrackViewShowing(View trackView) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        return trackView.getVisibility() == 0;
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void showScrollbar(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        showScrollbarImmediately(trackView, thumbView, isLayoutRtl);
    }

    @Override // com.hieupt.android.standalonescrollbar.visibilitymanager.VisibilityManager
    public void showScrollbarImmediately(View trackView, View thumbView, boolean isLayoutRtl) {
        Intrinsics.checkNotNullParameter(trackView, "trackView");
        Intrinsics.checkNotNullParameter(thumbView, "thumbView");
        trackView.setVisibility(0);
        thumbView.setVisibility(0);
    }
}
