package com.app.orsozoxi.GamesBeans;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Vibrator;
import android.view.MotionEvent;
import android.view.View;
import com.app.orsozoxi.PuzzleActivity;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class PuzzleView extends View {
    private static final int COLOR_ACTIVE = -13619152;
    private static final int COLOR_SOLVED = -16777216;
    private static final int FRAME_SHRINK = 1;
    private static final long VIBRATE_DRAG = 5;
    private static final long VIBRATE_MATCH = 50;
    private static final long VIBRATE_SOLVED = 250;
    private Bitmap bitmap;
    private int canvasHeight;
    private int canvasWidth;
    private int dragDirection;
    private boolean dragInTarget;
    private int dragOffsetX;
    private int dragOffsetY;
    private int dragStartX;
    private int dragStartY;
    private Set<Integer> dragging;
    private Paint framePaint;
    private Puzzle puzzle;
    private int puzzleHeight;
    private int puzzleWidth;
    private ShowNumbers showNumbers;
    private int sourceColumnWidth;
    private int sourceHeight;
    private Rect sourceRect;
    private int sourceRowHeight;
    private int sourceWidth;
    private int targetColumnWidth;
    private int targetHeight;
    private int targetOffsetX;
    private int targetOffsetY;
    private RectF targetRect;
    private int targetRowHeight;
    private int targetWidth;
    private Paint textPaint;
    private Paint tilePaint;
    private int[] tiles;

    public enum ShowNumbers {
        NONE,
        SOME,
        ALL
    }

    public PuzzleView(Context context, Puzzle puzzle) {
        super(context);
        this.dragging = null;
        this.showNumbers = ShowNumbers.SOME;
        this.dragInTarget = false;
        this.sourceRect = new Rect();
        this.targetRect = new RectF();
        this.puzzle = puzzle;
        Paint paint = new Paint();
        this.tilePaint = paint;
        paint.setAntiAlias(true);
        this.tilePaint.setDither(true);
        this.tilePaint.setFilterBitmap(true);
        Paint paint2 = new Paint();
        this.textPaint = paint2;
        paint2.setARGB(255, 255, 255, 255);
        this.textPaint.setAntiAlias(true);
        this.textPaint.setTextAlign(Paint.Align.CENTER);
        this.textPaint.setTextSize(20.0f);
        this.textPaint.setTypeface(Typeface.DEFAULT_BOLD);
        this.textPaint.setShadowLayer(1.0f, 2.0f, 2.0f, -16777216);
        Paint paint3 = new Paint();
        this.framePaint = paint3;
        paint3.setARGB(255, 128, 128, 128);
        this.framePaint.setStyle(Paint.Style.STROKE);
    }

    private void doMove(int i, int i2) {
        if (this.puzzle.move(i, i2)) {
            vibrate(this.puzzle.isSolved() ? VIBRATE_SOLVED : VIBRATE_MATCH);
        } else {
            vibrate(VIBRATE_DRAG);
        }
        invalidate();
        if (this.puzzle.isSolved()) {
            onFinish();
        }
    }

    private boolean finishDrag(MotionEvent motionEvent) {
        if (this.dragging == null) {
            return false;
        }
        updateDrag(motionEvent);
        if (this.dragInTarget) {
            doMove(this.dragDirection, this.dragging.size());
        } else {
            vibrate(VIBRATE_DRAG);
        }
        this.dragInTarget = false;
        this.dragging = null;
        invalidate();
        return true;
    }

    private void onFinish() {
        ((PuzzleActivity) getContext()).onFinish();
    }

    private void refreshDimensions(Canvas canvas) {
        this.targetWidth = this.canvasWidth;
        this.targetHeight = this.canvasHeight;
        this.sourceWidth = this.bitmap.getWidth();
        int height = this.bitmap.getHeight();
        this.sourceHeight = height;
        int i = this.targetWidth;
        int i2 = this.targetHeight;
        double d = ((double) i) / ((double) i2);
        double d2 = ((double) this.sourceWidth) / ((double) height);
        this.targetOffsetX = 0;
        this.targetOffsetY = 0;
        if (d2 > d) {
            int i3 = (int) (((double) i) / d2);
            this.targetOffsetY = (i2 - i3) / 2;
            this.targetHeight = i3;
        } else if (d2 < d) {
            int i4 = (int) (((double) i2) * d2);
            this.targetOffsetX = (i - i4) / 2;
            this.targetWidth = i4;
        }
        this.puzzleWidth = this.puzzle.getWidth();
        int height2 = this.puzzle.getHeight();
        this.puzzleHeight = height2;
        int i5 = this.targetWidth;
        int i6 = this.puzzleWidth;
        this.targetColumnWidth = i5 / i6;
        this.targetRowHeight = this.targetHeight / height2;
        this.sourceColumnWidth = this.sourceWidth / i6;
        this.sourceRowHeight = this.sourceHeight / height2;
    }

    private boolean startDrag(MotionEvent motionEvent) {
        int i;
        if (this.dragging != null) {
            return false;
        }
        int x = (((int) motionEvent.getX()) - this.targetOffsetX) / this.targetColumnWidth;
        int y = (((int) motionEvent.getY()) - this.targetOffsetY) / this.targetRowHeight;
        if (x < 0 || x >= (i = this.puzzleWidth) || y < 0 || y >= this.puzzleHeight) {
            return false;
        }
        int direction = this.puzzle.getDirection((i * y) + x);
        if (direction >= 0) {
            this.dragging = new HashSet();
            while ((this.puzzleWidth * y) + x != this.puzzle.getHandleLocation()) {
                this.dragging.add(Integer.valueOf((this.puzzleWidth * y) + x));
                this.dragStartX = (int) motionEvent.getX();
                this.dragStartY = (int) motionEvent.getY();
                this.dragOffsetX = 0;
                this.dragOffsetY = 0;
                this.dragDirection = direction;
                x -= Puzzle.DIRECTION_X[direction];
                y -= Puzzle.DIRECTION_Y[direction];
            }
        }
        this.dragInTarget = false;
        vibrate(VIBRATE_DRAG);
        return true;
    }

    private boolean updateDrag(MotionEvent motionEvent) {
        if (this.dragging == null) {
            return false;
        }
        int i = Puzzle.DIRECTION_X[this.dragDirection] * (-1);
        int i2 = Puzzle.DIRECTION_Y[this.dragDirection] * (-1);
        if (i != 0) {
            int x = ((int) motionEvent.getX()) - this.dragStartX;
            this.dragOffsetX = x;
            if (Math.signum(x) != i) {
                this.dragOffsetX = 0;
            } else {
                int iAbs = Math.abs(this.dragOffsetX);
                int i3 = this.targetColumnWidth;
                if (iAbs > i3) {
                    this.dragOffsetX = i * i3;
                }
            }
        }
        if (i2 != 0) {
            int y = ((int) motionEvent.getY()) - this.dragStartY;
            this.dragOffsetY = y;
            if (Math.signum(y) != i2) {
                this.dragOffsetY = 0;
            } else {
                int iAbs2 = Math.abs(this.dragOffsetY);
                int i4 = this.targetRowHeight;
                if (iAbs2 > i4) {
                    this.dragOffsetY = i2 * i4;
                }
            }
        }
        this.dragInTarget = Math.abs(this.dragOffsetX) > this.targetColumnWidth / 2 || Math.abs(this.dragOffsetY) > this.targetRowHeight / 2;
        invalidate();
        return true;
    }

    private void vibrate(long j) {
        Vibrator vibrator = (Vibrator) getContext().getSystemService("vibrator");
        if (vibrator != null) {
            vibrator.vibrate(j);
        }
    }

    public Bitmap getBitmap() {
        return this.bitmap;
    }

    public ShowNumbers getShowNumbers() {
        return this.showNumbers;
    }

    public int getTargetHeight() {
        return this.targetHeight;
    }

    public int getTargetWidth() {
        return this.targetWidth;
    }

    /* JADX WARN: Code duplicated, block: B:85:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:99:0x01ce  */
    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        Canvas canvas2 = canvas;
        Puzzle puzzle = this.puzzle;
        if (puzzle == null || this.bitmap == null) {
            return;
        }
        if (this.puzzleWidth != puzzle.getWidth() || this.puzzleHeight != this.puzzle.getHeight()) {
            refreshDimensions(canvas);
        }
        boolean zIsSolved = this.puzzle.isSolved();
        canvas2.drawColor(zIsSolved ? -16777216 : COLOR_ACTIVE);
        int[] tiles = this.puzzle.getTiles();
        int[] iArr = this.tiles;
        if (iArr == null || iArr.length != tiles.length) {
            this.tiles = new int[tiles.length];
        }
        int i7 = 0;
        while (true) {
            i = 1;
            if (i7 >= this.tiles.length) {
                break;
            }
            if (tiles[i7] != tiles.length - 1) {
                if (this.dragInTarget && this.dragging.contains(Integer.valueOf(i7))) {
                    this.tiles[(i7 - Puzzle.DIRECTION_X[this.dragDirection]) - (this.puzzleWidth * Puzzle.DIRECTION_Y[this.dragDirection])] = tiles[i7];
                } else {
                    this.tiles[i7] = tiles[i7];
                }
            }
            i7++;
        }
        int handleLocation = this.puzzle.getHandleLocation() + (!this.dragInTarget ? 0 : (Puzzle.DIRECTION_X[this.dragDirection] + (this.puzzleWidth * Puzzle.DIRECTION_Y[this.dragDirection])) * this.dragging.size());
        int[] iArr2 = this.tiles;
        iArr2[handleLocation] = iArr2.length - 1;
        int length = iArr2.length - 1;
        int i8 = 0;
        while (i8 < this.tiles.length) {
            if (zIsSolved || tiles[i8] != length) {
                int columnAt = this.puzzle.getColumnAt(i8);
                int rowAt = this.puzzle.getRowAt(i8);
                int columnAt2 = this.puzzle.getColumnAt(tiles[i8]);
                int rowAt2 = this.puzzle.getRowAt(tiles[i8]);
                this.targetRect.left = this.targetOffsetX + (this.targetColumnWidth * columnAt);
                this.targetRect.top = this.targetOffsetY + (this.targetRowHeight * rowAt);
                RectF rectF = this.targetRect;
                rectF.right = columnAt < this.puzzleWidth - i ? rectF.left + this.targetColumnWidth : this.targetOffsetX + this.targetWidth;
                RectF rectF2 = this.targetRect;
                rectF2.bottom = rowAt < this.puzzleHeight - i ? rectF2.top + this.targetRowHeight : this.targetOffsetY + this.targetHeight;
                this.sourceRect.left = this.sourceColumnWidth * columnAt2;
                this.sourceRect.top = this.sourceRowHeight * rowAt2;
                Rect rect = this.sourceRect;
                rect.right = columnAt2 < this.puzzleWidth - i ? rect.left + this.sourceColumnWidth : this.sourceWidth;
                Rect rect2 = this.sourceRect;
                rect2.bottom = rowAt2 < this.puzzleHeight - i ? rect2.top + this.sourceRowHeight : this.sourceHeight;
                Set<Integer> set = this.dragging;
                int i9 = (set == null || !set.contains(Integer.valueOf(i8))) ? 0 : i;
                int i10 = (this.dragInTarget && this.dragging.contains(Integer.valueOf(i8))) ? (i8 - Puzzle.DIRECTION_X[this.dragDirection]) - (this.puzzleWidth * Puzzle.DIRECTION_Y[this.dragDirection]) : i8;
                int[] iArr3 = this.tiles;
                int i11 = iArr3[i10];
                if (i10 == i11) {
                    i2 = i;
                    i6 = i2;
                    i5 = i6;
                    i4 = i5;
                } else {
                    int i12 = i10 - 1;
                    if (i12 >= 0) {
                        int i13 = this.puzzleWidth;
                        if (i10 % i13 <= 0 || i11 % i13 <= 0 || iArr3[i12] != i11 - 1) {
                            i2 = 0;
                        } else {
                            i2 = i;
                        }
                    } else {
                        i2 = 0;
                    }
                    if (i11 + 1 < iArr3.length - i) {
                        int i14 = i10 + 1;
                        int i15 = this.puzzleWidth;
                        if (i14 % i15 <= 0 || (i11 + 1) % i15 <= 0 || i14 >= iArr3.length || i14 % i15 <= 0 || iArr3[i14] != i11 + 1) {
                            i3 = 0;
                        } else {
                            i3 = i;
                        }
                    } else {
                        i3 = 0;
                    }
                    int i16 = this.puzzleWidth;
                    int i17 = (i10 - i16 < 0 || iArr3[i10 - i16] != i11 - i16) ? 0 : i;
                    i4 = i;
                    i = (i11 + i16 >= iArr3.length + (-1) || i10 + i16 >= iArr3.length || iArr3[i10 + i16] != i11 + i16) ? 0 : i4;
                    i5 = i17;
                    i6 = i3;
                }
                if (i2 == 0) {
                    this.sourceRect.left++;
                    this.targetRect.left += 1.0f;
                }
                if (i6 == 0) {
                    this.sourceRect.right--;
                    this.targetRect.right -= 1.0f;
                }
                if (i5 == 0) {
                    this.sourceRect.top++;
                    this.targetRect.top += 1.0f;
                }
                if (i == 0) {
                    this.sourceRect.bottom--;
                    this.targetRect.bottom -= 1.0f;
                }
                if (i9 != 0) {
                    this.targetRect.left += this.dragOffsetX;
                    this.targetRect.right += this.dragOffsetX;
                    this.targetRect.top += this.dragOffsetY;
                    this.targetRect.bottom += this.dragOffsetY;
                }
                canvas2.drawBitmap(this.bitmap, this.sourceRect, this.targetRect, this.tilePaint);
                if (i2 == 0) {
                    canvas2.drawLine(this.targetRect.left, this.targetRect.top, this.targetRect.left, this.targetRect.bottom, this.framePaint);
                }
                if (i6 == 0) {
                    canvas.drawLine(this.targetRect.right - 1.0f, this.targetRect.top, this.targetRect.right - 1.0f, this.targetRect.bottom, this.framePaint);
                }
                if (i5 == 0) {
                    canvas.drawLine(this.targetRect.left, this.targetRect.top, this.targetRect.right, this.targetRect.top, this.framePaint);
                }
                if (i == 0) {
                    canvas2 = canvas;
                    canvas2.drawLine(this.targetRect.left, this.targetRect.bottom - 1.0f, this.targetRect.right, this.targetRect.bottom - 1.0f, this.framePaint);
                } else {
                    canvas2 = canvas;
                }
                if (!zIsSolved && (this.showNumbers == ShowNumbers.ALL || (this.showNumbers == ShowNumbers.SOME && i10 != this.tiles[i10]))) {
                    canvas2.drawText(String.valueOf(tiles[i8] + 1), (this.targetRect.left + this.targetRect.right) / 2.0f, ((this.targetRect.top + this.targetRect.bottom) / 2.0f) - ((this.textPaint.descent() + this.textPaint.ascent()) / 2.0f), this.textPaint);
                }
            } else {
                i4 = i;
            }
            i8++;
            i = i4;
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        if (this.canvasWidth == size && this.canvasHeight == size2) {
            return;
        }
        this.canvasWidth = size;
        this.canvasHeight = size2;
        this.puzzleWidth = 0;
        this.puzzleHeight = 0;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.puzzleHeight = 0;
        this.puzzleWidth = 0;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        Puzzle puzzle = this.puzzle;
        if (puzzle == null || this.bitmap == null || puzzle.isSolved()) {
            return false;
        }
        if (motionEvent.getAction() == 0) {
            return startDrag(motionEvent);
        }
        if (motionEvent.getAction() == 2) {
            return updateDrag(motionEvent);
        }
        if (motionEvent.getAction() == 1) {
            return finishDrag(motionEvent);
        }
        return false;
    }

    public void setBitmap(Bitmap bitmap) {
        this.bitmap = bitmap;
        this.puzzleWidth = 0;
        this.puzzleHeight = 0;
    }

    public void setShowNumbers(ShowNumbers showNumbers) {
        this.showNumbers = showNumbers;
    }
}
