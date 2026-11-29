package com.marshalchen.ultimaterecyclerview.quickAdapter;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.marshalchen.ultimaterecyclerview.UltimateRecyclerView;
import com.marshalchen.ultimaterecyclerview.quickAdapter.AdItemHolder;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class AdmobAdapter<Adv extends ViewGroup, T, BINDHOLDER extends AdItemHolder> extends easyRegularAdapter<T, BINDHOLDER> {
    public static final int POSITION_ON_AD = -1;
    protected int adfrequency;
    protected final Adv advertise_view;
    protected AdviewListener adviewlistener;
    protected boolean once;

    public interface AdviewListener<Adv extends ViewGroup> {
        Adv onGenerateAdview();
    }

    public AdmobAdapter(Adv adv, boolean z, int i, List<T> list) {
        this(adv, z, i, list, null);
    }

    public AdmobAdapter(final Adv adv, boolean z, int i, List<T> list, AdviewListener adviewListener) {
        super(list);
        for (int i2 = 0; i2 < adv.getChildCount(); i2++) {
            adv.getChildAt(i2).setFocusable(false);
        }
        adv.setFocusable(false);
        this.once = z;
        this.adfrequency = i + 1;
        this.advertise_view = adv;
        if (adviewListener == null) {
            this.adviewlistener = new AdviewListener() { // from class: com.marshalchen.ultimaterecyclerview.quickAdapter.AdmobAdapter.1
                @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.AdmobAdapter.AdviewListener
                public ViewGroup onGenerateAdview() {
                    return adv;
                }
            };
        } else {
            this.adviewlistener = adviewListener;
        }
    }

    public final int atAdPos(int i) {
        int iFloor = (int) Math.floor((i + 1) / this.adfrequency);
        Log.d("atAdPosE2", iFloor + "");
        return iFloor;
    }

    @Override // com.marshalchen.ultimaterecyclerview.UltimateViewAdapter
    public RecyclerView.ViewHolder getAdViewHolder(View view) {
        return new AdItemHolder(this.adviewlistener.onGenerateAdview(), 4) { // from class: com.marshalchen.ultimaterecyclerview.quickAdapter.AdmobAdapter.2
            @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.AdItemHolder
            protected void bindAd(View view2) {
            }

            @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.AdItemHolder
            protected void bindNormal(View view2) {
            }
        };
    }

    public final int getFinalShiftPosition(int i) {
        return getItemDataPosFromInternalPos(i);
    }

    @Override // com.marshalchen.ultimaterecyclerview.quickAdapter.easyRegularAdapter
    protected int getItemDataPosFromInternalPos(int i) {
        int iAtAdPos = hasHeaderView() ? -1 : 0;
        int i2 = this.adfrequency;
        if (i2 > 0) {
            if (!this.once) {
                iAtAdPos -= atAdPos(i);
            } else if (i >= i2) {
                iAtAdPos--;
            }
        }
        return i + iAtAdPos;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [boolean, int] */
    protected int getReverseDataArrayPosition(int i) {
        ?? HasHeaderView = hasHeaderView();
        int i2 = this.adfrequency;
        int iAtAdPos = HasHeaderView;
        if (i2 > 0) {
            iAtAdPos = HasHeaderView;
            if (!this.once) {
                iAtAdPos = HasHeaderView + atAdPos(i);
            } else if (i >= i2) {
                iAtAdPos = HasHeaderView + 1;
            }
        }
        return i + iAtAdPos;
    }

    @Override // com.marshalchen.ultimaterecyclerview.UltimateViewAdapter
    protected boolean isOnAdView(int i) {
        return (i + 1) % this.adfrequency == 0;
    }

    public final boolean isPosOnAdView(int i) {
        return isOnAdView(i);
    }

    @Override // com.marshalchen.ultimaterecyclerview.UltimateViewAdapter
    protected void notifyAfterRemoveAllData(int i, int i2) {
        try {
            boolean zHasHeaderView = hasHeaderView();
            int i3 = hasHeaderView() ? i2 - 1 : i2;
            if (detectDispatchLoadMoreDisplay(i, i2) || i == 0) {
                return;
            }
            if (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER_AND_LOARMORE) {
                notifyItemRangeRemoved(zHasHeaderView ? 1 : 0, i3);
                return;
            }
            if (this.mEmptyViewPolicy == UltimateRecyclerView.EMPTY_KEEP_HEADER) {
                notifyItemRangeRemoved(zHasHeaderView ? 1 : 0, i3);
                removeDispatchLoadMoreView();
            } else if (this.mEmptyViewPolicy != UltimateRecyclerView.EMPTY_CLEAR_ALL) {
                notifyItemRangeRemoved(0, i2);
            } else {
                notifyItemRangeRemoved(0, i2);
                removeDispatchLoadMoreView();
            }
        } catch (Exception e) {
            Log.d("fillInStackTrace", e.fillInStackTrace().getCause().getMessage().toString() + " : ");
        }
    }

    @Override // com.marshalchen.ultimaterecyclerview.UltimateViewAdapter
    public int totalAdditionalItems() {
        int i = super.totalAdditionalItems();
        if (this.once) {
            return this.adfrequency > 0 ? i + 1 : i;
        }
        int iAtAdPos = (this.adfrequency > 0 ? atAdPos(i) : 0) + i;
        Log.d("getItemCountE2", iAtAdPos + "");
        return iAtAdPos;
    }
}
