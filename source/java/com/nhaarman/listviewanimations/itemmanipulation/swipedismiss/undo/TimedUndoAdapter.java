package com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo;

import android.content.Context;
import android.os.Handler;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.OnDismissCallback;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class TimedUndoAdapter extends SimpleSwipeUndoAdapter {
    public static final long DEFAULT_TIMEOUT_MS = 3000;
    private final Handler mHandler;
    private final Map<Integer, TimeoutRunnable> mRunnables;
    private long mTimeoutMs;

    private class TimeoutRunnable implements Runnable {
        private int mPosition;

        TimeoutRunnable(int i) {
            this.mPosition = i;
        }

        public int getPosition() {
            return this.mPosition;
        }

        @Override // java.lang.Runnable
        public void run() {
            TimedUndoAdapter.this.dismiss(this.mPosition);
        }

        public void setPosition(int i) {
            this.mPosition = i;
        }
    }

    public <V extends BaseAdapter & UndoAdapter> TimedUndoAdapter(V v, Context context, OnDismissCallback onDismissCallback) {
        super(v, context, onDismissCallback);
        this.mTimeoutMs = DEFAULT_TIMEOUT_MS;
        this.mHandler = new Handler();
        this.mRunnables = new HashMap();
    }

    private void cancelCallback(int i) {
        TimeoutRunnable timeoutRunnable = this.mRunnables.get(Integer.valueOf(i));
        if (timeoutRunnable != null) {
            this.mHandler.removeCallbacks(timeoutRunnable);
            this.mRunnables.remove(Integer.valueOf(i));
        }
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.SwipeUndoAdapter
    public void dismiss(int i) {
        super.dismiss(i);
        cancelCallback(i);
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.SimpleSwipeUndoAdapter, com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.UndoCallback
    public void onDismiss(View view, int i) {
        super.onDismiss(view, i);
        cancelCallback(i);
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.SimpleSwipeUndoAdapter, com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.OnDismissCallback
    public void onDismiss(ViewGroup viewGroup, int[] iArr) {
        super.onDismiss(viewGroup, iArr);
        HashMap map = new HashMap();
        for (int i : iArr) {
            for (Integer num : this.mRunnables.keySet()) {
                int iIntValue = num.intValue();
                TimeoutRunnable timeoutRunnable = this.mRunnables.get(num);
                if (iIntValue > i) {
                    int i2 = iIntValue - 1;
                    timeoutRunnable.setPosition(i2);
                    map.put(Integer.valueOf(i2), timeoutRunnable);
                } else if (iIntValue != i) {
                    map.put(num, timeoutRunnable);
                }
            }
            this.mRunnables.clear();
            this.mRunnables.putAll(map);
            map.clear();
        }
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.SimpleSwipeUndoAdapter, com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.UndoCallback
    public void onUndo(View view, int i) {
        super.onUndo(view, i);
        cancelCallback(i);
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.SimpleSwipeUndoAdapter, com.nhaarman.listviewanimations.itemmanipulation.swipedismiss.undo.UndoCallback
    public void onUndoShown(View view, int i) {
        super.onUndoShown(view, i);
        TimeoutRunnable timeoutRunnable = new TimeoutRunnable(i);
        this.mRunnables.put(Integer.valueOf(i), timeoutRunnable);
        this.mHandler.postDelayed(timeoutRunnable, this.mTimeoutMs);
    }

    public void setTimeoutMs(long j) {
        this.mTimeoutMs = j;
    }
}
