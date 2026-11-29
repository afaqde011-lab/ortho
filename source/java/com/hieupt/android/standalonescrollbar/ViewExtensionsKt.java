package com.hieupt.android.standalonescrollbar;

import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.hieupt.android.standalonescrollbar.view.HorizontalScrollView2;
import com.hieupt.android.standalonescrollbar.view.NestedScrollView2;
import com.hieupt.android.standalonescrollbar.view.ScrollView2;
import com.hieupt.android.standalonescrollbar.view.WebView2;
import com.hieupt.android.standalonescrollbar.viewhelper.HorizontalRecyclerViewHelper;
import com.hieupt.android.standalonescrollbar.viewhelper.HorizontalScrollViewHelper;
import com.hieupt.android.standalonescrollbar.viewhelper.HorizontalWebViewViewHelper;
import com.hieupt.android.standalonescrollbar.viewhelper.VerticalNestedScrollViewHelper;
import com.hieupt.android.standalonescrollbar.viewhelper.VerticalRecyclerViewHelper;
import com.hieupt.android.standalonescrollbar.viewhelper.VerticalScrollViewHelper;
import com.hieupt.android.standalonescrollbar.viewhelper.VerticalWebViewViewHelper;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ViewExtensions.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
@Metadata(d1 = {"\u0000B\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a2\u0010\u0004\u001a\u00020\u0005*\u00020\u00022\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\b\b\u0002\u0010\t\u001a\u00020\u00072\b\b\u0002\u0010\n\u001a\u00020\u0007\u001a\u0015\u0010\u000b\u001a\u00020\u0005*\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0086\u0004\u001a\u0015\u0010\u000b\u001a\u00020\u0005*\u00020\f2\u0006\u0010\u000f\u001a\u00020\u0010H\u0086\u0004\u001a\u0015\u0010\u000b\u001a\u00020\u0005*\u00020\f2\u0006\u0010\u000f\u001a\u00020\u0011H\u0086\u0004\u001a\u0015\u0010\u000b\u001a\u00020\u0005*\u00020\f2\u0006\u0010\u000f\u001a\u00020\u0012H\u0086\u0004\u001a\u001a\u0010\u000b\u001a\u00020\u0005*\u00020\f2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016\"\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0000\u0010\u0003¨\u0006\u0017"}, d2 = {"isLayoutRtl", "", "Landroid/view/View;", "(Landroid/view/View;)Z", "updateLayout", "", "left", "", "top", "right", "bottom", "attachTo", "Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar;", "recyclerView", "Landroidx/recyclerview/widget/RecyclerView;", "scrollView", "Lcom/hieupt/android/standalonescrollbar/view/NestedScrollView2;", "Lcom/hieupt/android/standalonescrollbar/view/ScrollView2;", "Lcom/hieupt/android/standalonescrollbar/view/HorizontalScrollView2;", "webView", "Lcom/hieupt/android/standalonescrollbar/view/WebView2;", "orientation", "Lcom/hieupt/android/standalonescrollbar/StandaloneScrollBar$Orientation;", "android-standalone-scroll-bar_release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ViewExtensionsKt {

    /* JADX INFO: compiled from: ViewExtensions.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[StandaloneScrollBar.Orientation.values().length];
            try {
                iArr[StandaloneScrollBar.Orientation.VERTICAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[StandaloneScrollBar.Orientation.HORIZONTAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public static final void attachTo(StandaloneScrollBar standaloneScrollBar, RecyclerView recyclerView) {
        Intrinsics.checkNotNullParameter(standaloneScrollBar, "<this>");
        Intrinsics.checkNotNullParameter(recyclerView, "recyclerView");
        LinearLayoutManager layoutManager = recyclerView.getLayoutManager();
        if (!(layoutManager instanceof LinearLayoutManager)) {
            throw new IllegalArgumentException("LayoutManager must be instance of LinearLayoutManager and have to be set before attach with StandaloneScrollBar");
        }
        int orientation = layoutManager.getOrientation();
        if (orientation == 0) {
            standaloneScrollBar.attachTo(new HorizontalRecyclerViewHelper(recyclerView));
        } else {
            if (orientation != 1) {
                return;
            }
            standaloneScrollBar.attachTo(new VerticalRecyclerViewHelper(recyclerView));
        }
    }

    public static final void attachTo(StandaloneScrollBar standaloneScrollBar, HorizontalScrollView2 horizontalScrollView2) {
        Intrinsics.checkNotNullParameter(standaloneScrollBar, "<this>");
        Intrinsics.checkNotNullParameter(horizontalScrollView2, "scrollView");
        standaloneScrollBar.attachTo(new HorizontalScrollViewHelper(horizontalScrollView2));
    }

    public static final void attachTo(StandaloneScrollBar standaloneScrollBar, NestedScrollView2 nestedScrollView2) {
        Intrinsics.checkNotNullParameter(standaloneScrollBar, "<this>");
        Intrinsics.checkNotNullParameter(nestedScrollView2, "scrollView");
        standaloneScrollBar.attachTo(new VerticalNestedScrollViewHelper(nestedScrollView2));
    }

    public static final void attachTo(StandaloneScrollBar standaloneScrollBar, ScrollView2 scrollView2) {
        Intrinsics.checkNotNullParameter(standaloneScrollBar, "<this>");
        Intrinsics.checkNotNullParameter(scrollView2, "scrollView");
        standaloneScrollBar.attachTo(new VerticalScrollViewHelper(scrollView2));
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    public static final void attachTo(StandaloneScrollBar standaloneScrollBar, WebView2 webView2, StandaloneScrollBar.Orientation orientation) throws NoWhenBranchMatchedException {
        Intrinsics.checkNotNullParameter(standaloneScrollBar, "<this>");
        Intrinsics.checkNotNullParameter(webView2, "webView");
        Intrinsics.checkNotNullParameter(orientation, "orientation");
        int i = WhenMappings.$EnumSwitchMapping$0[orientation.ordinal()];
        if (i == 1) {
            standaloneScrollBar.attachTo(new VerticalWebViewViewHelper(webView2));
        } else {
            if (i != 2) {
                throw new NoWhenBranchMatchedException();
            }
            standaloneScrollBar.attachTo(new HorizontalWebViewViewHelper(webView2));
        }
    }

    public static final boolean isLayoutRtl(View view) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        return view.getLayoutDirection() == 1;
    }

    public static final void updateLayout(View view, int i, int i2, int i3, int i4) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        view.layout(i, i2, i3, i4);
    }

    public static /* synthetic */ void updateLayout$default(View view, int i, int i2, int i3, int i4, int i5, Object obj) {
        if ((i5 & 1) != 0) {
            i = view.getLeft();
        }
        if ((i5 & 2) != 0) {
            i2 = view.getTop();
        }
        if ((i5 & 4) != 0) {
            i3 = view.getRight();
        }
        if ((i5 & 8) != 0) {
            i4 = view.getBottom();
        }
        updateLayout(view, i, i2, i3, i4);
    }
}
