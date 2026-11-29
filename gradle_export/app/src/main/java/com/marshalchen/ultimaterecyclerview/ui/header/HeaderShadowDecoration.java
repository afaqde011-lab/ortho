package com.marshalchen.ultimaterecyclerview.ui.header;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes5.dex */
public class HeaderShadowDecoration extends RecyclerView.ItemDecoration {
    private final int mColumns;
    private final boolean mHorizontal;
    private final float mParallax;
    private final Paint mShadowPaint;
    private final float mShadowSize;
    private final View mView;

    public HeaderShadowDecoration(View view, boolean z, float f, float f2, int i) {
        LinearGradient linearGradient;
        this.mView = view;
        this.mHorizontal = z;
        this.mParallax = f;
        this.mShadowSize = f2;
        this.mColumns = i;
        if (f2 > 0.0f) {
            Paint paint = new Paint();
            this.mShadowPaint = paint;
            if (z) {
                linearGradient = new LinearGradient(f2, 0.0f, 0.0f, 0.0f, new int[]{Color.argb(55, 0, 0, 0), Color.argb(55, 0, 0, 0), Color.argb(3, 0, 0, 0)}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP);
            } else {
                linearGradient = new LinearGradient(0.0f, f2, 0.0f, 0.0f, new int[]{Color.argb(55, 0, 0, 0), Color.argb(55, 0, 0, 0), Color.argb(3, 0, 0, 0)}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP);
            }
            paint.setShader(linearGradient);
            return;
        }
        this.mShadowPaint = null;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
    public void onDraw(Canvas canvas, RecyclerView recyclerView, RecyclerView.State state) {
        Canvas canvas2;
        super.onDraw(canvas, recyclerView, state);
        this.mView.layout(recyclerView.getLeft(), 0, recyclerView.getRight(), this.mView.getMeasuredHeight());
        for (int i = 0; i < recyclerView.getChildCount(); i++) {
            View childAt = recyclerView.getChildAt(i);
            if (recyclerView.getChildAdapterPosition(childAt) == 0) {
                canvas.save();
                if (this.mHorizontal) {
                    canvas.clipRect(recyclerView.getLeft(), recyclerView.getTop(), childAt.getLeft(), recyclerView.getBottom());
                    float left = (childAt.getLeft() - this.mView.getMeasuredWidth()) * this.mParallax;
                    canvas.translate(left, 0.0f);
                    this.mView.draw(canvas);
                    if (this.mShadowSize > 0.0f) {
                        canvas.translate((childAt.getLeft() - left) - this.mShadowSize, 0.0f);
                        canvas2 = canvas;
                        canvas2.drawRect(recyclerView.getLeft(), recyclerView.getTop(), this.mShadowSize, recyclerView.getBottom(), this.mShadowPaint);
                    } else {
                        canvas2 = canvas;
                    }
                } else {
                    canvas2 = canvas;
                    canvas2.clipRect(recyclerView.getLeft(), recyclerView.getTop(), recyclerView.getRight(), childAt.getTop());
                    float top = (childAt.getTop() - this.mView.getMeasuredHeight()) * this.mParallax;
                    canvas2.translate(0.0f, top);
                    this.mView.draw(canvas2);
                    if (this.mShadowSize > 0.0f) {
                        canvas2.translate(0.0f, (childAt.getTop() - top) - this.mShadowSize);
                        canvas2.drawRect(recyclerView.getLeft(), recyclerView.getTop(), recyclerView.getRight(), this.mShadowSize, this.mShadowPaint);
                    }
                }
                canvas2.restore();
                return;
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        if (recyclerView.getChildAdapterPosition(view) < this.mColumns) {
            if (this.mHorizontal) {
                if (this.mView.getMeasuredWidth() <= 0) {
                    this.mView.measure(View.MeasureSpec.makeMeasureSpec(recyclerView.getMeasuredWidth(), Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(recyclerView.getMeasuredHeight(), Integer.MIN_VALUE));
                }
                rect.set(this.mView.getMeasuredWidth(), 0, 0, 0);
                return;
            } else {
                if (this.mView.getMeasuredHeight() <= 0) {
                    this.mView.measure(View.MeasureSpec.makeMeasureSpec(recyclerView.getMeasuredWidth(), Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(recyclerView.getMeasuredHeight(), Integer.MIN_VALUE));
                }
                rect.set(0, this.mView.getMeasuredHeight(), 0, 0);
                return;
            }
        }
        rect.setEmpty();
    }
}
