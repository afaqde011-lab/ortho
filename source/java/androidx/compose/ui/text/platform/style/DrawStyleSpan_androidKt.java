package androidx.compose.ui.text.platform.style;

import android.graphics.Paint;
import androidx.compose.ui.graphics.StrokeCap;
import androidx.compose.ui.graphics.StrokeJoin;
import kotlin.Metadata;

/* JADX INFO: compiled from: DrawStyleSpan.android.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u0016\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000ø\u0001\u0000¢\u0006\u0004\b\u0003\u0010\u0004\u001a\u0016\u0010\u0005\u001a\u00020\u0006*\u00020\u0007H\u0000ø\u0001\u0000¢\u0006\u0004\b\b\u0010\t\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\n"}, d2 = {"toAndroidCap", "Landroid/graphics/Paint$Cap;", "Landroidx/compose/ui/graphics/StrokeCap;", "toAndroidCap-BeK7IIE", "(I)Landroid/graphics/Paint$Cap;", "toAndroidJoin", "Landroid/graphics/Paint$Join;", "Landroidx/compose/ui/graphics/StrokeJoin;", "toAndroidJoin-Ww9F2mQ", "(I)Landroid/graphics/Paint$Join;", "ui-text_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class DrawStyleSpan_androidKt {
    /* JADX INFO: renamed from: toAndroidCap-BeK7IIE, reason: not valid java name */
    public static final Paint.Cap m807toAndroidCapBeK7IIE(int i) {
        if (StrokeCap.equals-impl0(i, StrokeCap.Companion.getButt-KaPHkGw())) {
            return Paint.Cap.BUTT;
        }
        if (StrokeCap.equals-impl0(i, StrokeCap.Companion.getRound-KaPHkGw())) {
            return Paint.Cap.ROUND;
        }
        return StrokeCap.equals-impl0(i, StrokeCap.Companion.getSquare-KaPHkGw()) ? Paint.Cap.SQUARE : Paint.Cap.BUTT;
    }

    /* JADX INFO: renamed from: toAndroidJoin-Ww9F2mQ, reason: not valid java name */
    public static final Paint.Join m808toAndroidJoinWw9F2mQ(int i) {
        if (StrokeJoin.equals-impl0(i, StrokeJoin.Companion.getMiter-LxFBmk8())) {
            return Paint.Join.MITER;
        }
        if (StrokeJoin.equals-impl0(i, StrokeJoin.Companion.getRound-LxFBmk8())) {
            return Paint.Join.ROUND;
        }
        return StrokeJoin.equals-impl0(i, StrokeJoin.Companion.getBevel-LxFBmk8()) ? Paint.Join.BEVEL : Paint.Join.MITER;
    }
}
