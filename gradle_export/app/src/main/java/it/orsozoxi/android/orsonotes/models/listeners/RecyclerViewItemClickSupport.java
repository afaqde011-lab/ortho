package it.orsozoxi.android.orsonotes.models.listeners;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import it.orsozoxi.android.orsonotes.R;

/* JADX INFO: loaded from: classes5.dex */
public class RecyclerViewItemClickSupport {
    private OnItemClickListener mOnItemClickListener;
    private final RecyclerView mRecyclerView;
    private View.OnClickListener mOnClickListener = new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.models.listeners.RecyclerViewItemClickSupport.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (RecyclerViewItemClickSupport.this.mOnItemClickListener != null) {
                RecyclerViewItemClickSupport.this.mOnItemClickListener.onItemClicked(RecyclerViewItemClickSupport.this.mRecyclerView, RecyclerViewItemClickSupport.this.mRecyclerView.getChildViewHolder(view).getAdapterPosition(), view);
            }
        }
    };
    private View.OnLongClickListener mOnLongClickListener = new View.OnLongClickListener() { // from class: it.orsozoxi.android.orsonotes.models.listeners.RecyclerViewItemClickSupport.2
        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            RecyclerViewItemClickSupport.access$200(RecyclerViewItemClickSupport.this);
            return false;
        }
    };
    private RecyclerView.OnChildAttachStateChangeListener mAttachListener = new RecyclerView.OnChildAttachStateChangeListener() { // from class: it.orsozoxi.android.orsonotes.models.listeners.RecyclerViewItemClickSupport.3
        @Override // androidx.recyclerview.widget.RecyclerView.OnChildAttachStateChangeListener
        public void onChildViewDetachedFromWindow(View view) {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.OnChildAttachStateChangeListener
        public void onChildViewAttachedToWindow(View view) {
            if (RecyclerViewItemClickSupport.this.mOnItemClickListener != null) {
                view.setOnClickListener(RecyclerViewItemClickSupport.this.mOnClickListener);
            }
            RecyclerViewItemClickSupport.access$200(RecyclerViewItemClickSupport.this);
        }
    };

    public interface OnItemClickListener {
        void onItemClicked(RecyclerView recyclerView, int i, View view);
    }

    public interface OnItemLongClickListener {
    }

    static /* synthetic */ OnItemLongClickListener access$200(RecyclerViewItemClickSupport recyclerViewItemClickSupport) {
        recyclerViewItemClickSupport.getClass();
        return null;
    }

    private RecyclerViewItemClickSupport(RecyclerView recyclerView) {
        this.mRecyclerView = recyclerView;
        recyclerView.setTag(R.id.item_click_support, this);
        recyclerView.addOnChildAttachStateChangeListener(this.mAttachListener);
    }

    public static RecyclerViewItemClickSupport addTo(RecyclerView recyclerView) {
        RecyclerViewItemClickSupport recyclerViewItemClickSupport = (RecyclerViewItemClickSupport) recyclerView.getTag(R.id.item_click_support);
        return recyclerViewItemClickSupport == null ? new RecyclerViewItemClickSupport(recyclerView) : recyclerViewItemClickSupport;
    }

    public RecyclerViewItemClickSupport setOnItemClickListener(OnItemClickListener onItemClickListener) {
        this.mOnItemClickListener = onItemClickListener;
        return this;
    }
}
