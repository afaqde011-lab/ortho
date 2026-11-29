package com.marshalchen.ultimaterecyclerview.quickAdapter;

import android.app.Activity;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.swiperefreshlayout.widget.SwipeRefreshLayout;
import com.marshalchen.ultimaterecyclerview.UltimateRecyclerView;
import com.marshalchen.ultimaterecyclerview.layoutmanagers.ScrollSmoothLineaerLayoutManager;
import com.marshalchen.ultimaterecyclerview.quickAdapter.AdItemHolder;
import com.marshalchen.ultimaterecyclerview.quickAdapter.AdmobAdapter;
import com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class BiAdAdapterSwitcher<T, B extends AdItemHolder, EASY extends easyRegularAdapter<T, B>, V extends ViewGroup, ADMOB extends AdmobAdapter<V, T, B>> {
    protected int container_data_items;
    protected UltimateRecyclerView listview;
    protected onLoadMore loading_more;
    protected RecyclerView.LayoutManager mManager;
    protected EASY noad;
    protected boolean with_the_ad;
    protected ADMOB withad;
    protected boolean auto_disable_loadmore = false;
    protected int page_now = 1;
    protected int max_pages = 3;
    protected int layoutLoadMoreResId = 0;
    protected Runnable refresh_default = new Runnable() { // from class: com.marshalchen.ultimaterecyclerview.quickAdapter.BiAdAdapterSwitcher.1
        @Override // java.lang.Runnable
        public void run() {
            BiAdAdapterSwitcher.this.reset();
            if (BiAdAdapterSwitcher.this.loading_more != null) {
                if (BiAdAdapterSwitcher.this.loading_more.request_start(1, 0, 0, BiAdAdapterSwitcher.this, true)) {
                    BiAdAdapterSwitcher.this.page_now = 2;
                    BiAdAdapterSwitcher.this.max_pages = 3;
                } else if (BiAdAdapterSwitcher.this.auto_disable_loadmore) {
                    BiAdAdapterSwitcher.this.listview.disableLoadmore();
                }
            }
            BiAdAdapterSwitcher.this.listview.setRefreshing(false);
        }
    };

    public interface onLoadMore {
        boolean request_start(int i, int i2, int i3, BiAdAdapterSwitcher biAdAdapterSwitcher, boolean z);
    }

    public BiAdAdapterSwitcher(UltimateRecyclerView ultimateRecyclerView, EASY easy, ADMOB admob) {
        this.listview = ultimateRecyclerView;
        this.noad = easy;
        this.withad = admob;
        this.mManager = ultimateRecyclerView.getLayoutManager();
    }

    private View getV(int i) {
        return LayoutInflater.from(this.listview.getContext()).inflate(i, (ViewGroup) null);
    }

    private void insert_default(ADMOB admob, List<T> list) {
        admob.insert(list);
    }

    private void insert_default(EASY easy, List<T> list) {
        easy.insert(list);
    }

    public static <V extends ViewGroup> void maximum_size(LinearLayout linearLayout, V v, Activity activity) {
        v.setLayoutParams(new FrameLayout.LayoutParams(-1, (int) ((((double) activity.getWindowManager().getDefaultDisplay().getWidth()) / 300.0d) * 50.0d)));
        linearLayout.addView(v);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reset() {
        if (this.with_the_ad) {
            this.withad.removeAll();
        } else {
            this.noad.removeAll();
        }
    }

    public BiAdAdapterSwitcher EnableAutoDisableLoadMoreByMaxPages() {
        this.auto_disable_loadmore = true;
        return this;
    }

    protected void emptyViewControl() {
        int itemCount = this.with_the_ad ? this.withad.getItemCount() : this.noad.getItemCount();
        this.container_data_items = itemCount;
        if (itemCount > 0) {
            this.listview.hideEmptyView();
        } else {
            this.listview.showEmptyView();
        }
    }

    public void init(boolean z) {
        this.with_the_ad = z;
        this.listview.setAdapter(z ? this.withad : this.noad);
        emptyViewControl();
    }

    public void load_more_data(List<T> list) {
        if (this.with_the_ad) {
            insert_default((AdmobAdapter) this.withad, (List) list);
        } else {
            insert_default(this.noad, list);
        }
    }

    public void load_more_data_at_zero(List<T> list) {
        if (this.with_the_ad) {
            insert_default((AdmobAdapter) this.withad, (List) list);
        } else {
            insert_default(this.noad, list);
        }
    }

    public void notifyDataSetChanged() {
        if (this.with_the_ad) {
            this.withad.notifyDataSetChanged();
        } else {
            this.noad.notifyDataSetChanged();
        }
    }

    public BiAdAdapterSwitcher onEnableLoadmore(int i, int i2, onLoadMore onloadmore) {
        this.loading_more = onloadmore;
        this.layoutLoadMoreResId = i;
        return this;
    }

    public BiAdAdapterSwitcher onEnableRefresh(final int i) {
        this.listview.setDefaultOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.marshalchen.ultimaterecyclerview.quickAdapter.BiAdAdapterSwitcher.2
            public void onRefresh() {
                new Handler().postDelayed(BiAdAdapterSwitcher.this.refresh_default, i);
            }
        });
        return this;
    }

    public void removeALL() {
        reset();
    }

    public void scrollToTop() {
        if (this.mManager == null) {
            this.mManager = this.listview.getLayoutManager();
        }
        ScrollSmoothLineaerLayoutManager scrollSmoothLineaerLayoutManager = this.mManager;
        if (scrollSmoothLineaerLayoutManager == null) {
            return;
        }
        if (scrollSmoothLineaerLayoutManager instanceof LinearLayoutManager) {
            ScrollSmoothLineaerLayoutManager scrollSmoothLineaerLayoutManager2 = scrollSmoothLineaerLayoutManager;
            if (scrollSmoothLineaerLayoutManager2.getStackFromEnd() && scrollSmoothLineaerLayoutManager2.canScrollVertically()) {
                scrollSmoothLineaerLayoutManager2.scrollToPosition(1);
                return;
            }
            return;
        }
        if (scrollSmoothLineaerLayoutManager instanceof ScrollSmoothLineaerLayoutManager) {
            ScrollSmoothLineaerLayoutManager scrollSmoothLineaerLayoutManager3 = scrollSmoothLineaerLayoutManager;
            if (scrollSmoothLineaerLayoutManager3.getStackFromEnd() && scrollSmoothLineaerLayoutManager3.canScrollVertically()) {
                scrollSmoothLineaerLayoutManager3.scrollToPosition(1);
            }
        }
    }

    protected BiAdAdapterSwitcher setCustomOnFresh(Runnable runnable) {
        this.refresh_default = runnable;
        return this;
    }

    public void setMaxPages(int i) {
        this.max_pages = i;
    }
}
