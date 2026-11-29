package com.marshalchen.ultimaterecyclerview;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.marshalchen.ultimaterecyclerview.UltimateRecyclerviewViewHolder;
import com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter;
import java.util.List;

/* JADX INFO: loaded from: classes5.dex */
public abstract class UltimateGridLayoutAdapter<DATA, BINDER extends UltimateRecyclerviewViewHolder> extends easyRegularAdapter<DATA, BINDER> {
    private boolean mValid;
    private int span_columns;

    protected abstract void bindNormal(BINDER binder, DATA data, int i);

    @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter, com.marshalchen.ultimaterecyclerview.stickyheadersrecyclerview.StickyRecyclerHeadersAdapter
    public void onBindHeaderViewHolder(RecyclerView.ViewHolder viewHolder, int i) {
    }

    protected void onFooterCustomerization(RecyclerView.ViewHolder viewHolder, int i) {
    }

    public UltimateGridLayoutAdapter(List<DATA> list) {
        super(list);
        this.mValid = true;
        this.span_columns = 1;
    }

    public void setSpanColumns(int i) {
        this.span_columns = i;
    }

    private int normalDataConv(int i) {
        int adapterItemCount = getAdapterItemCount();
        if (hasHeaderView()) {
            i--;
        }
        int i2 = adapterItemCount - 1;
        return i >= i2 ? i2 : i;
    }

    protected View getViewById(int i, ViewGroup viewGroup) {
        return LayoutInflater.from(viewGroup.getContext()).inflate(i, viewGroup, false);
    }

    @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter, com.marshalchen.ultimaterecyclerview.stickyheadersrecyclerview.StickyRecyclerHeadersAdapter
    public UltimateRecyclerviewViewHolder onCreateHeaderViewHolder(ViewGroup viewGroup) {
        return new UltimateRecyclerviewViewHolder(viewGroup);
    }

    @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter, com.marshalchen.ultimaterecyclerview.UltimateViewAdapter
    public int getAdapterItemCount() {
        if (this.mValid) {
            return super.getAdapterItemCount();
        }
        return 0;
    }

    @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter, com.marshalchen.ultimaterecyclerview.UltimateViewAdapter
    public long generateHeaderId(int i) {
        return View.generateViewId();
    }

    @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter, androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i) {
        int itemViewType = getItemViewType(i);
        if (1 == itemViewType) {
            onBindHeaderViewHolder(viewHolder, i);
        } else if (itemViewType == 0) {
            bindNormal((UltimateRecyclerviewViewHolder) viewHolder, getItem(getItemDataPosFromInternalPos(i)), i);
        } else if (2 == itemViewType) {
            onFooterCustomerization(viewHolder, i);
        }
    }
}
