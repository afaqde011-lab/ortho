package com.nhaarman.listviewanimations.itemmanipulation;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.util.Pair;
import android.view.MotionEvent;
import android.view.View;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.mediarouter.media.SystemMediaRouteProvider;
import com.nhaarman.listviewanimations.BaseAdapterDecorator;
import com.nhaarman.listviewanimations.itemmanipulation.animateaddition.AnimateAdditionAdapter;
import com.nhaarman.listviewanimations.itemmanipulation.dragdrop.DragAndDropHandler;
import com.nhaarman.listviewanimations.itemmanipulation.dragdrop.DraggableManager;
import com.nhaarman.listviewanimations.itemmanipulation.dragdrop.DynamicListViewWrapper;
import com.nhaarman.listviewanimations.itemmanipulation.dragdrop.OnItemMovedListener;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.DismissableManager;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.OnDismissCallback;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.SwipeDismissTouchListener;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.SwipeTouchListener;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.SwipeUndoAdapter;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.SwipeUndoTouchListener;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.UndoCallback;
import com.nhaarman.listviewanimations.util.Insertable;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes5.dex */
public class DynamicListView extends ListView {
    private AnimateAdditionAdapter<Object> mAnimateAdditionAdapter;
    private TouchEventHandler mCurrentHandlingTouchEventHandler;
    private DragAndDropHandler mDragAndDropHandler;
    private final MyOnScrollListener mMyOnScrollListener;
    private SwipeTouchListener mSwipeTouchListener;
    private SwipeUndoAdapter mSwipeUndoAdapter;

    public DynamicListView(Context context) {
        this(context, null);
    }

    public DynamicListView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, Resources.getSystem().getIdentifier("listViewStyle", "attr", SystemMediaRouteProvider.PACKAGE_NAME));
    }

    public DynamicListView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        MyOnScrollListener myOnScrollListener = new MyOnScrollListener();
        this.mMyOnScrollListener = myOnScrollListener;
        super.setOnScrollListener(myOnScrollListener);
    }

    @Override // android.view.View
    public void setOnTouchListener(View.OnTouchListener onTouchListener) {
        if (onTouchListener instanceof SwipeTouchListener) {
            return;
        }
        super.setOnTouchListener(onTouchListener);
    }

    @Override // android.widget.AbsListView
    public void setOnScrollListener(AbsListView.OnScrollListener onScrollListener) {
        this.mMyOnScrollListener.addOnScrollListener(onScrollListener);
    }

    public void enableDragAndDrop() {
        this.mDragAndDropHandler = new DragAndDropHandler(this);
    }

    public void disableDragAndDrop() {
        this.mDragAndDropHandler = null;
    }

    public void enableSwipeToDismiss(OnDismissCallback onDismissCallback) {
        this.mSwipeTouchListener = new SwipeDismissTouchListener(new DynamicListViewWrapper(this), onDismissCallback);
    }

    public void enableSwipeUndo(UndoCallback undoCallback) {
        this.mSwipeTouchListener = new SwipeUndoTouchListener(new DynamicListViewWrapper(this), undoCallback);
    }

    public void enableSimpleSwipeUndo() {
        if (this.mSwipeUndoAdapter == null) {
            throw new IllegalStateException("enableSimpleSwipeUndo requires a SwipeUndoAdapter to be set as an adapter");
        }
        SwipeUndoTouchListener swipeUndoTouchListener = new SwipeUndoTouchListener(new DynamicListViewWrapper(this), this.mSwipeUndoAdapter.getUndoCallback());
        this.mSwipeTouchListener = swipeUndoTouchListener;
        this.mSwipeUndoAdapter.setSwipeUndoTouchListener(swipeUndoTouchListener);
    }

    public void disableSwipeToDismiss() {
        this.mSwipeTouchListener = null;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0030  */
    @Override // android.widget.AdapterView
    public void setAdapter(ListAdapter listAdapter) {
        ListAdapter listAdapter2;
        this.mSwipeUndoAdapter = null;
        if (listAdapter instanceof BaseAdapter) {
            BaseAdapter baseAdapter = (BaseAdapter) listAdapter;
            BaseAdapter decoratedBaseAdapter = baseAdapter;
            while (decoratedBaseAdapter instanceof BaseAdapterDecorator) {
                if (decoratedBaseAdapter instanceof SwipeUndoAdapter) {
                    this.mSwipeUndoAdapter = (SwipeUndoAdapter) decoratedBaseAdapter;
                }
                decoratedBaseAdapter = ((BaseAdapterDecorator) decoratedBaseAdapter).getDecoratedBaseAdapter();
            }
            if (decoratedBaseAdapter instanceof Insertable) {
                AnimateAdditionAdapter<Object> animateAdditionAdapter = new AnimateAdditionAdapter<>(baseAdapter);
                this.mAnimateAdditionAdapter = animateAdditionAdapter;
                animateAdditionAdapter.setListView(this);
                listAdapter2 = this.mAnimateAdditionAdapter;
            } else {
                listAdapter2 = listAdapter;
            }
        } else {
            listAdapter2 = listAdapter;
        }
        super.setAdapter(listAdapter2);
        DragAndDropHandler dragAndDropHandler = this.mDragAndDropHandler;
        if (dragAndDropHandler != null) {
            dragAndDropHandler.setAdapter(listAdapter);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        DragAndDropHandler dragAndDropHandler;
        boolean zIsInteracting;
        SwipeTouchListener swipeTouchListener;
        if (this.mCurrentHandlingTouchEventHandler == null) {
            SwipeTouchListener swipeTouchListener2 = this.mSwipeTouchListener;
            if (((swipeTouchListener2 instanceof SwipeUndoTouchListener) && ((SwipeUndoTouchListener) swipeTouchListener2).hasPendingItems()) || (dragAndDropHandler = this.mDragAndDropHandler) == null) {
                zIsInteracting = false;
            } else {
                dragAndDropHandler.onTouchEvent(motionEvent);
                zIsInteracting = this.mDragAndDropHandler.isInteracting();
                if (zIsInteracting) {
                    this.mCurrentHandlingTouchEventHandler = this.mDragAndDropHandler;
                    sendCancelEvent(this.mSwipeTouchListener, motionEvent);
                }
            }
            if (this.mCurrentHandlingTouchEventHandler == null && (swipeTouchListener = this.mSwipeTouchListener) != null) {
                swipeTouchListener.onTouchEvent(motionEvent);
                zIsInteracting = this.mSwipeTouchListener.isInteracting();
                if (zIsInteracting) {
                    this.mCurrentHandlingTouchEventHandler = this.mSwipeTouchListener;
                    sendCancelEvent(this.mDragAndDropHandler, motionEvent);
                }
            }
            if (zIsInteracting) {
                MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
                motionEventObtain.setAction(3);
                super.onTouchEvent(motionEventObtain);
            }
            return zIsInteracting || super.dispatchTouchEvent(motionEvent);
        }
        return onTouchEvent(motionEvent);
    }

    @Override // android.widget.AbsListView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        TouchEventHandler touchEventHandler = this.mCurrentHandlingTouchEventHandler;
        if (touchEventHandler != null) {
            touchEventHandler.onTouchEvent(motionEvent);
        }
        if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
            this.mCurrentHandlingTouchEventHandler = null;
        }
        return this.mCurrentHandlingTouchEventHandler != null || super.onTouchEvent(motionEvent);
    }

    private void sendCancelEvent(TouchEventHandler touchEventHandler, MotionEvent motionEvent) {
        if (touchEventHandler != null) {
            MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
            motionEventObtain.setAction(3);
            touchEventHandler.onTouchEvent(motionEventObtain);
        }
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        DragAndDropHandler dragAndDropHandler = this.mDragAndDropHandler;
        if (dragAndDropHandler != null) {
            dragAndDropHandler.dispatchDraw(canvas);
        }
    }

    @Override // android.widget.AbsListView, android.view.View
    public int computeVerticalScrollOffset() {
        return super.computeVerticalScrollOffset();
    }

    @Override // android.widget.AbsListView, android.view.View
    public int computeVerticalScrollExtent() {
        return super.computeVerticalScrollExtent();
    }

    @Override // android.widget.AbsListView, android.view.View
    public int computeVerticalScrollRange() {
        return super.computeVerticalScrollRange();
    }

    public void insert(int i, Object obj) {
        AnimateAdditionAdapter<Object> animateAdditionAdapter = this.mAnimateAdditionAdapter;
        if (animateAdditionAdapter == null) {
            throw new IllegalStateException("Adapter should implement Insertable!");
        }
        animateAdditionAdapter.insert(i, obj);
    }

    public void insert(int i, Object... objArr) {
        AnimateAdditionAdapter<Object> animateAdditionAdapter = this.mAnimateAdditionAdapter;
        if (animateAdditionAdapter == null) {
            throw new IllegalStateException("Adapter should implement Insertable!");
        }
        animateAdditionAdapter.insert(i, objArr);
    }

    public <T> void insert(Pair<Integer, T>... pairArr) {
        AnimateAdditionAdapter<Object> animateAdditionAdapter = this.mAnimateAdditionAdapter;
        if (animateAdditionAdapter == null) {
            throw new IllegalStateException("Adapter should implement Insertable!");
        }
        animateAdditionAdapter.insert(pairArr);
    }

    public <T> void insert(Iterable<Pair<Integer, T>> iterable) {
        AnimateAdditionAdapter<Object> animateAdditionAdapter = this.mAnimateAdditionAdapter;
        if (animateAdditionAdapter == null) {
            throw new IllegalStateException("Adapter should implement Insertable!");
        }
        animateAdditionAdapter.insert(iterable);
    }

    public void setDraggableManager(DraggableManager draggableManager) {
        DragAndDropHandler dragAndDropHandler = this.mDragAndDropHandler;
        if (dragAndDropHandler != null) {
            dragAndDropHandler.setDraggableManager(draggableManager);
        }
    }

    public void setOnItemMovedListener(OnItemMovedListener onItemMovedListener) {
        DragAndDropHandler dragAndDropHandler = this.mDragAndDropHandler;
        if (dragAndDropHandler != null) {
            dragAndDropHandler.setOnItemMovedListener(onItemMovedListener);
        }
    }

    public void startDragging(int i) {
        DragAndDropHandler dragAndDropHandler;
        SwipeTouchListener swipeTouchListener = this.mSwipeTouchListener;
        if (((swipeTouchListener instanceof SwipeUndoTouchListener) && ((SwipeUndoTouchListener) swipeTouchListener).hasPendingItems()) || (dragAndDropHandler = this.mDragAndDropHandler) == null) {
            return;
        }
        dragAndDropHandler.startDragging(i);
    }

    public void setScrollSpeed(float f) {
        DragAndDropHandler dragAndDropHandler = this.mDragAndDropHandler;
        if (dragAndDropHandler != null) {
            dragAndDropHandler.setScrollSpeed(f);
        }
    }

    public void setDismissableManager(DismissableManager dismissableManager) {
        SwipeTouchListener swipeTouchListener = this.mSwipeTouchListener;
        if (swipeTouchListener != null) {
            swipeTouchListener.setDismissableManager(dismissableManager);
        }
    }

    @Override // android.widget.AbsListView
    public void fling(int i) {
        SwipeTouchListener swipeTouchListener = this.mSwipeTouchListener;
        if (swipeTouchListener != null) {
            swipeTouchListener.fling(i);
        }
    }

    public void setSwipeTouchChild(int i) {
        SwipeTouchListener swipeTouchListener = this.mSwipeTouchListener;
        if (swipeTouchListener != null) {
            swipeTouchListener.setTouchChild(i);
        }
    }

    public void setMinimumAlpha(float f) {
        SwipeTouchListener swipeTouchListener = this.mSwipeTouchListener;
        if (swipeTouchListener != null) {
            swipeTouchListener.setMinimumAlpha(f);
        }
    }

    public void dismiss(int i) {
        SwipeTouchListener swipeTouchListener = this.mSwipeTouchListener;
        if (swipeTouchListener != null) {
            if (swipeTouchListener instanceof SwipeDismissTouchListener) {
                ((SwipeDismissTouchListener) swipeTouchListener).dismiss(i);
                return;
            }
            throw new IllegalStateException("Enabled swipe functionality does not support dismiss");
        }
    }

    public void undo(View view) {
        SwipeTouchListener swipeTouchListener = this.mSwipeTouchListener;
        if (swipeTouchListener != null) {
            if (swipeTouchListener instanceof SwipeUndoTouchListener) {
                ((SwipeUndoTouchListener) swipeTouchListener).undo(view);
                return;
            }
            throw new IllegalStateException("Enabled swipe functionality does not support undo");
        }
    }

    private class MyOnScrollListener implements AbsListView.OnScrollListener {
        private final Collection<AbsListView.OnScrollListener> mOnScrollListeners;

        private MyOnScrollListener() {
            this.mOnScrollListeners = new HashSet();
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScrollStateChanged(AbsListView absListView, int i) {
            Iterator<AbsListView.OnScrollListener> it2 = this.mOnScrollListeners.iterator();
            while (it2.hasNext()) {
                it2.next().onScrollStateChanged(absListView, i);
            }
            if (i == 1 && (DynamicListView.this.mSwipeTouchListener instanceof SwipeUndoTouchListener)) {
                ((SwipeUndoTouchListener) DynamicListView.this.mSwipeTouchListener).dimissPending();
            }
        }

        @Override // android.widget.AbsListView.OnScrollListener
        public void onScroll(AbsListView absListView, int i, int i2, int i3) {
            Iterator<AbsListView.OnScrollListener> it2 = this.mOnScrollListeners.iterator();
            while (it2.hasNext()) {
                it2.next().onScroll(absListView, i, i2, i3);
            }
        }

        public void addOnScrollListener(AbsListView.OnScrollListener onScrollListener) {
            this.mOnScrollListeners.add(onScrollListener);
        }
    }
}
