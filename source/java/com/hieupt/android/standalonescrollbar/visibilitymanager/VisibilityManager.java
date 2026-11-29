package com.hieupt.android.standalonescrollbar.visibilitymanager;

import android.view.View;
import kotlin.Metadata;

/* JADX INFO: compiled from: VisibilityManager.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0005\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0005H&J \u0010\b\u001a\u00020\t2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0003H&J \u0010\u000b\u001a\u00020\t2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0003H&J \u0010\f\u001a\u00020\t2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0003H&J \u0010\r\u001a\u00020\t2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0003H&¨\u0006\u000e"}, d2 = {"Lcom/hieupt/android/standalonescrollbar/visibilitymanager/VisibilityManager;", "", "isTrackViewShowing", "", "trackView", "Landroid/view/View;", "isThumbViewShowing", "thumbView", "showScrollbar", "", "isLayoutRtl", "showScrollbarImmediately", "hideScrollbar", "hideScrollbarImmediately", "android-standalone-scroll-bar_release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public interface VisibilityManager {
    void hideScrollbar(View trackView, View thumbView, boolean isLayoutRtl);

    void hideScrollbarImmediately(View trackView, View thumbView, boolean isLayoutRtl);

    boolean isThumbViewShowing(View thumbView);

    boolean isTrackViewShowing(View trackView);

    void showScrollbar(View trackView, View thumbView, boolean isLayoutRtl);

    void showScrollbarImmediately(View trackView, View thumbView, boolean isLayoutRtl);
}
