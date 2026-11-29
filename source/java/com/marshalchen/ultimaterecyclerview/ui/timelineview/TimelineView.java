package com.marshalchen.ultimaterecyclerview.ui.timelineview;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import androidx.core.content.ContextCompat;
import com.marshalchen.ultimaterecyclerview.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class TimelineView extends View {
    private Drawable mActionEndLine;
    private Drawable mActionStartLine;
    private Rect mBounds;
    private Context mContext;
    private Drawable mEndLine;
    private int mLineSize;
    private Drawable mMarker;
    private int mMarkerSize;
    private Drawable mStartLine;

    public TimelineView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mContext = context;
        init(attributeSet);
    }

    public static int getTimeLineViewType(int i, int i2) {
        if (i2 == 1) {
            return 3;
        }
        if (i == 0) {
            return 1;
        }
        return i == i2 - 1 ? 2 : 0;
    }

    private void init(AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, R.styleable.timeline_style);
        this.mMarker = typedArrayObtainStyledAttributes.getDrawable(R.styleable.timeline_style_tls_marker);
        this.mStartLine = typedArrayObtainStyledAttributes.getDrawable(R.styleable.timeline_style_tls_line);
        this.mEndLine = typedArrayObtainStyledAttributes.getDrawable(R.styleable.timeline_style_tls_line);
        this.mMarkerSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.timeline_style_tls_marker_size, 25);
        this.mLineSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(R.styleable.timeline_style_tls_line_size, 2);
        typedArrayObtainStyledAttributes.recycle();
        if (this.mMarker == null) {
            this.mMarker = ContextCompat.getDrawable(this.mContext, R.drawable.timelinedefaultmarker);
        }
    }

    private void initDrawable() {
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int width = getWidth();
        int height = getHeight();
        int iMin = Math.min(this.mMarkerSize, Math.min((width - paddingLeft) - paddingRight, (height - paddingTop) - paddingBottom));
        Drawable drawable = this.mMarker;
        if (drawable != null) {
            drawable.setBounds(paddingLeft, paddingTop, paddingLeft + iMin, iMin + paddingTop);
            this.mBounds = this.mMarker.getBounds();
        }
        int iCenterX = this.mBounds.centerX();
        int i = this.mLineSize;
        int i2 = iCenterX - (i >> 1);
        Drawable drawable2 = this.mActionStartLine;
        if (drawable2 != null) {
            drawable2.setBounds(i2, 0, i + i2, this.mBounds.top);
        }
        Drawable drawable3 = this.mActionEndLine;
        if (drawable3 != null) {
            drawable3.setBounds(i2, this.mBounds.bottom, this.mLineSize + i2, height);
        }
    }

    public void initLine(int i) {
        this.mActionStartLine = this.mStartLine;
        this.mActionEndLine = this.mEndLine;
        if (i == 1) {
            this.mActionStartLine = null;
        } else if (i == 2) {
            this.mActionEndLine = null;
        } else if (i == 3) {
            this.mActionStartLine = null;
            this.mActionEndLine = null;
        }
        initDrawable();
        requestLayout();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        Drawable drawable = this.mMarker;
        if (drawable != null) {
            drawable.draw(canvas);
        }
        Drawable drawable2 = this.mActionStartLine;
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        Drawable drawable3 = this.mActionEndLine;
        if (drawable3 != null) {
            drawable3.draw(canvas);
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        setMeasuredDimension(resolveSizeAndState(this.mMarkerSize + getPaddingLeft() + getPaddingRight(), i, 0), resolveSizeAndState(this.mMarkerSize + getPaddingTop() + getPaddingBottom(), i2, 0));
        initDrawable();
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        initDrawable();
    }

    public void setEndLine(Drawable drawable) {
        this.mEndLine = drawable;
        initDrawable();
    }

    public void setLineSize(int i) {
        this.mLineSize = i;
        initDrawable();
    }

    public void setMarker(Drawable drawable) {
        this.mMarker = drawable;
        initDrawable();
    }

    public void setMarkerSize(int i) {
        this.mMarkerSize = i;
        initDrawable();
    }

    public void setStartLine(Drawable drawable) {
        this.mStartLine = drawable;
        initDrawable();
    }
}
