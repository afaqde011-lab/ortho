package com.app.orsozoxi.saints;

import android.view.View;
import android.widget.HorizontalScrollView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class ScrollSyncManager {
    private int currentScrollX = 0;
    private final List<HorizontalScrollView> scrollViews = new ArrayList();
    private boolean isSyncing = false;

    private void syncScroll(int i) {
        this.currentScrollX = i;
        this.isSyncing = true;
        Iterator<HorizontalScrollView> it = this.scrollViews.iterator();
        while (it.hasNext()) {
            it.next().scrollTo(i, 0);
        }
        this.isSyncing = false;
    }

    /* JADX INFO: renamed from: lambda$registerScrollView$0$com-app-orsozoxi-saints-ScrollSyncManager, reason: not valid java name */
    /* synthetic */ void m1649x75ebdcf4(HorizontalScrollView horizontalScrollView) {
        horizontalScrollView.scrollTo(this.currentScrollX, 0);
    }

    /* JADX INFO: renamed from: lambda$registerScrollView$1$com-app-orsozoxi-saints-ScrollSyncManager, reason: not valid java name */
    /* synthetic */ void m1650x5b2d4bb5(View view, int i, int i2, int i3, int i4) {
        if (this.isSyncing) {
            return;
        }
        syncScroll(i);
    }

    public void registerScrollView(final HorizontalScrollView horizontalScrollView) {
        if (this.scrollViews.contains(horizontalScrollView)) {
            return;
        }
        this.scrollViews.add(horizontalScrollView);
        horizontalScrollView.post(new Runnable() { // from class: com.app.orsozoxi.saints.ScrollSyncManager$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m1649x75ebdcf4(horizontalScrollView);
            }
        });
        horizontalScrollView.setOnScrollChangeListener(new View.OnScrollChangeListener() { // from class: com.app.orsozoxi.saints.ScrollSyncManager$$ExternalSyntheticLambda1
            @Override // android.view.View.OnScrollChangeListener
            public final void onScrollChange(View view, int i, int i2, int i3, int i4) {
                this.f$0.m1650x5b2d4bb5(view, i, i2, i3, i4);
            }
        });
    }
}
