package androidx.compose.ui.unit;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;

/* JADX INFO: compiled from: Constraints.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
@Metadata(d1 = {"\u00008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\b\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\u0014\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u0001\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\b\u001a5\u0010\u0013\u001a\u00020\u00142\b\b\u0002\u0010\u0015\u001a\u00020\u00032\b\b\u0002\u0010\u0016\u001a\u00020\u00032\b\b\u0002\u0010\u0017\u001a\u00020\u00032\b\b\u0002\u0010\u0018\u001a\u00020\u0003H\u0007¢\u0006\u0002\u0010\u0019\u001a\u0019\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u0003H\u0082\b\u001a\u0011\u0010\u001d\u001a\u00020\u00032\u0006\u0010\u001e\u001a\u00020\u0003H\u0082\b\u001a\u0010\u0010\u001f\u001a\u00020\u00032\u0006\u0010 \u001a\u00020\u0003H\u0000\u001a-\u0010!\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u00032\u0006\u0010\u0017\u001a\u00020\u00032\u0006\u0010\u0018\u001a\u00020\u0003H\u0000¢\u0006\u0002\u0010\u0019\u001a\u0011\u0010\"\u001a\u00020\u00032\u0006\u0010#\u001a\u00020\u0003H\u0082\b\u001a\u0011\u0010$\u001a\u00020\u00032\u0006\u0010%\u001a\u00020\u0003H\u0082\b\u001a\u0011\u0010&\u001a\u00020\u00032\u0006\u0010 \u001a\u00020\u0003H\u0082\b\u001a\u0011\u0010'\u001a\u00020\u00032\u0006\u0010#\u001a\u00020\u0003H\u0082\b\u001a\u0018\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020\u00032\u0006\u0010+\u001a\u00020\u0003H\u0000\u001a\u0010\u0010,\u001a\u00020-2\u0006\u0010 \u001a\u00020\u0003H\u0000\u001a\u0011\u0010.\u001a\u00020\u00032\u0006\u0010#\u001a\u00020\u0003H\u0082\b\u001a\u001c\u0010/\u001a\u00020\u0014*\u00020\u00142\u0006\u00100\u001a\u00020\u0014ø\u0001\u0000¢\u0006\u0004\b1\u00102\u001a\u001e\u0010/\u001a\u000203*\u00020\u00142\u0006\u0010 \u001a\u000203H\u0007ø\u0001\u0000¢\u0006\u0004\b4\u00102\u001a\u001e\u00105\u001a\u00020\u0003*\u00020\u00142\u0006\u00106\u001a\u00020\u0003H\u0007ø\u0001\u0000¢\u0006\u0004\b7\u00108\u001a\u001e\u00109\u001a\u00020\u0003*\u00020\u00142\u0006\u0010:\u001a\u00020\u0003H\u0007ø\u0001\u0000¢\u0006\u0004\b;\u00108\u001a\u001e\u0010<\u001a\u00020=*\u00020\u00142\u0006\u0010 \u001a\u000203H\u0007ø\u0001\u0000¢\u0006\u0004\b>\u0010?\u001a*\u0010@\u001a\u00020\u0014*\u00020\u00142\b\b\u0002\u0010A\u001a\u00020\u00032\b\b\u0002\u0010B\u001a\u00020\u0003H\u0007ø\u0001\u0000¢\u0006\u0004\bC\u0010D\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u0016\u0010\b\u001a\u00020\u00018\u0000X\u0081T¢\u0006\b\n\u0000\u0012\u0004\b\t\u0010\n\"\u000e\u0010\u000b\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\f\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\r\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000e\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000f\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0010\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0011\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0012\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006E"}, d2 = {"FocusMask", "", "Infinity", "", "MaxAllowedForMaxFocusBits", "MaxAllowedForMaxNonFocusBits", "MaxAllowedForMinFocusBits", "MaxAllowedForMinNonFocusBits", "MaxDimensionsAndFocusMask", "getMaxDimensionsAndFocusMask$annotations", "()V", "MaxFocusBits", "MaxFocusMask", "MaxNonFocusBits", "MaxNonFocusMask", "MinFocusBits", "MinFocusMask", "MinNonFocusBits", "MinNonFocusMask", androidx.constraintlayout.widget.Constraints.TAG, "Landroidx/compose/ui/unit/Constraints;", "minWidth", "maxWidth", "minHeight", "maxHeight", "(IIII)J", "addMaxWithMinimum", "max", "value", "bitOffsetToIndex", "bits", "bitsNeedForSizeUnchecked", "size", "createConstraints", "heightMask", "bitOffset", "indexToBitOffset", "index", "maxAllowedForSize", "minHeightOffsets", "throwInvalidConstraintException", "", "widthVal", "heightVal", "throwInvalidConstraintsSizeException", "", "widthMask", "constrain", "otherConstraints", "constrain-N9IONVI", "(JJ)J", "Landroidx/compose/ui/unit/IntSize;", "constrain-4WqzIAM", "constrainHeight", "height", "constrainHeight-K40F9xA", "(JI)I", "constrainWidth", "width", "constrainWidth-K40F9xA", "isSatisfiedBy", "", "isSatisfiedBy-4WqzIAM", "(JJ)Z", TypedValues.CycleType.S_WAVE_OFFSET, "horizontal", "vertical", "offset-NN6Ew-U", "(JII)J", "ui-unit_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class ConstraintsKt {
    private static final long FocusMask = 3;
    private static final int Infinity = Integer.MAX_VALUE;
    private static final int MaxAllowedForMaxFocusBits = 8190;
    private static final int MaxAllowedForMaxNonFocusBits = 262142;
    private static final int MaxAllowedForMinFocusBits = 32766;
    private static final int MaxAllowedForMinNonFocusBits = 65534;
    public static final long MaxDimensionsAndFocusMask = -8589934589L;
    private static final int MaxFocusBits = 18;
    private static final int MaxFocusMask = 262143;
    private static final int MaxNonFocusBits = 13;
    private static final int MaxNonFocusMask = 8191;
    private static final int MinFocusBits = 16;
    private static final int MinFocusMask = 65535;
    private static final int MinNonFocusBits = 15;
    private static final int MinNonFocusMask = 32767;

    public static final long Constraints(int i, int i2, int i3, int i4) {
        if (!((i3 >= 0) & (i2 >= i) & (i4 >= i3) & (i >= 0))) {
            InlineClassHelperKt.throwIllegalArgumentException("maxWidth must be >= than minWidth,\nmaxHeight must be >= than minHeight,\nminWidth and minHeight must be >= 0");
        }
        return createConstraints(i, i2, i3, i4);
    }

    public static /* synthetic */ long Constraints$default(int i, int i2, int i3, int i4, int i5, Object obj) {
        if ((i5 & 1) != 0) {
            i = 0;
        }
        if ((i5 & 2) != 0) {
            i2 = Integer.MAX_VALUE;
        }
        if ((i5 & 4) != 0) {
            i3 = 0;
        }
        if ((i5 & 8) != 0) {
            i4 = Integer.MAX_VALUE;
        }
        return Constraints(i, i2, i3, i4);
    }

    private static final int addMaxWithMinimum(int i, int i2) {
        if (i == Integer.MAX_VALUE) {
            return i;
        }
        int i3 = i + i2;
        if (i3 < 0) {
            return 0;
        }
        return i3;
    }

    private static final int bitOffsetToIndex(int i) {
        return (i >> 1) + (i & 1);
    }

    public static final int bitsNeedForSizeUnchecked(int i) {
        if (i < MaxNonFocusMask) {
            return 13;
        }
        if (i < MinNonFocusMask) {
            return 15;
        }
        if (i < 65535) {
            return 16;
        }
        return i < MaxFocusMask ? 18 : 255;
    }

    /* JADX INFO: renamed from: constrain-4WqzIAM, reason: not valid java name */
    public static final long m1026constrain4WqzIAM(long j, long j2) {
        int i = (int) (j2 >> 32);
        int iM1014getMinWidthimpl = Constraints.m1014getMinWidthimpl(j);
        int iM1012getMaxWidthimpl = Constraints.m1012getMaxWidthimpl(j);
        if (i < iM1014getMinWidthimpl) {
            i = iM1014getMinWidthimpl;
        }
        if (i <= iM1012getMaxWidthimpl) {
            iM1012getMaxWidthimpl = i;
        }
        int i2 = (int) (j2 & 4294967295L);
        int iM1013getMinHeightimpl = Constraints.m1013getMinHeightimpl(j);
        int iM1011getMaxHeightimpl = Constraints.m1011getMaxHeightimpl(j);
        if (i2 < iM1013getMinHeightimpl) {
            i2 = iM1013getMinHeightimpl;
        }
        if (i2 <= iM1011getMaxHeightimpl) {
            iM1011getMaxHeightimpl = i2;
        }
        return IntSize.m1251constructorimpl((((long) iM1012getMaxWidthimpl) << 32) | (4294967295L & ((long) iM1011getMaxHeightimpl)));
    }

    /* JADX INFO: renamed from: constrain-N9IONVI, reason: not valid java name */
    public static final long m1027constrainN9IONVI(long j, long j2) {
        int iM1014getMinWidthimpl = Constraints.m1014getMinWidthimpl(j);
        int iM1012getMaxWidthimpl = Constraints.m1012getMaxWidthimpl(j);
        int iM1013getMinHeightimpl = Constraints.m1013getMinHeightimpl(j);
        int iM1011getMaxHeightimpl = Constraints.m1011getMaxHeightimpl(j);
        int iM1014getMinWidthimpl2 = Constraints.m1014getMinWidthimpl(j2);
        if (iM1014getMinWidthimpl2 < iM1014getMinWidthimpl) {
            iM1014getMinWidthimpl2 = iM1014getMinWidthimpl;
        }
        if (iM1014getMinWidthimpl2 > iM1012getMaxWidthimpl) {
            iM1014getMinWidthimpl2 = iM1012getMaxWidthimpl;
        }
        int iM1012getMaxWidthimpl2 = Constraints.m1012getMaxWidthimpl(j2);
        if (iM1012getMaxWidthimpl2 >= iM1014getMinWidthimpl) {
            iM1014getMinWidthimpl = iM1012getMaxWidthimpl2;
        }
        if (iM1014getMinWidthimpl <= iM1012getMaxWidthimpl) {
            iM1012getMaxWidthimpl = iM1014getMinWidthimpl;
        }
        int iM1013getMinHeightimpl2 = Constraints.m1013getMinHeightimpl(j2);
        if (iM1013getMinHeightimpl2 < iM1013getMinHeightimpl) {
            iM1013getMinHeightimpl2 = iM1013getMinHeightimpl;
        }
        if (iM1013getMinHeightimpl2 > iM1011getMaxHeightimpl) {
            iM1013getMinHeightimpl2 = iM1011getMaxHeightimpl;
        }
        int iM1011getMaxHeightimpl2 = Constraints.m1011getMaxHeightimpl(j2);
        if (iM1011getMaxHeightimpl2 >= iM1013getMinHeightimpl) {
            iM1013getMinHeightimpl = iM1011getMaxHeightimpl2;
        }
        if (iM1013getMinHeightimpl <= iM1011getMaxHeightimpl) {
            iM1011getMaxHeightimpl = iM1013getMinHeightimpl;
        }
        return Constraints(iM1014getMinWidthimpl2, iM1012getMaxWidthimpl, iM1013getMinHeightimpl2, iM1011getMaxHeightimpl);
    }

    /* JADX INFO: renamed from: constrainHeight-K40F9xA, reason: not valid java name */
    public static final int m1028constrainHeightK40F9xA(long j, int i) {
        int iM1013getMinHeightimpl = Constraints.m1013getMinHeightimpl(j);
        int iM1011getMaxHeightimpl = Constraints.m1011getMaxHeightimpl(j);
        if (i < iM1013getMinHeightimpl) {
            i = iM1013getMinHeightimpl;
        }
        return i > iM1011getMaxHeightimpl ? iM1011getMaxHeightimpl : i;
    }

    /* JADX INFO: renamed from: constrainWidth-K40F9xA, reason: not valid java name */
    public static final int m1029constrainWidthK40F9xA(long j, int i) {
        int iM1014getMinWidthimpl = Constraints.m1014getMinWidthimpl(j);
        int iM1012getMaxWidthimpl = Constraints.m1012getMaxWidthimpl(j);
        if (i < iM1014getMinWidthimpl) {
            i = iM1014getMinWidthimpl;
        }
        return i > iM1012getMaxWidthimpl ? iM1012getMaxWidthimpl : i;
    }

    public static final long createConstraints(int i, int i2, int i3, int i4) {
        int i5 = i4 == Integer.MAX_VALUE ? i3 : i4;
        int iBitsNeedForSizeUnchecked = bitsNeedForSizeUnchecked(i5);
        int i6 = i2 == Integer.MAX_VALUE ? i : i2;
        int iBitsNeedForSizeUnchecked2 = bitsNeedForSizeUnchecked(i6);
        if (iBitsNeedForSizeUnchecked + iBitsNeedForSizeUnchecked2 > 31) {
            throwInvalidConstraintException(i6, i5);
        }
        int i7 = i2 + 1;
        int i8 = i4 + 1;
        int i9 = iBitsNeedForSizeUnchecked2 - 13;
        return Constraints.m1000constructorimpl((((long) (i7 & (~(i7 >> 31)))) << 33) | ((long) ((i9 >> 1) + (i9 & 1))) | (((long) i) << 2) | (((long) i3) << (iBitsNeedForSizeUnchecked2 + 2)) | (((long) (i8 & (~(i8 >> 31)))) << (iBitsNeedForSizeUnchecked2 + 33)));
    }

    public static /* synthetic */ void getMaxDimensionsAndFocusMask$annotations() {
    }

    private static final int heightMask(int i) {
        return (1 << (18 - i)) - 1;
    }

    private static final int indexToBitOffset(int i) {
        return ((i & 1) << 1) + (((i & 2) >> 1) * 3);
    }

    /* JADX INFO: renamed from: isSatisfiedBy-4WqzIAM, reason: not valid java name */
    public static final boolean m1030isSatisfiedBy4WqzIAM(long j, long j2) {
        int iM1014getMinWidthimpl = Constraints.m1014getMinWidthimpl(j);
        int iM1012getMaxWidthimpl = Constraints.m1012getMaxWidthimpl(j);
        int i = (int) (j2 >> 32);
        if (iM1014getMinWidthimpl > i || i > iM1012getMaxWidthimpl) {
            return false;
        }
        int i2 = (int) (j2 & 4294967295L);
        return Constraints.m1013getMinHeightimpl(j) <= i2 && i2 <= Constraints.m1011getMaxHeightimpl(j);
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    private static final int maxAllowedForSize(int i) throws KotlinNothingValueException {
        if (i < MaxNonFocusMask) {
            return MaxAllowedForMaxNonFocusBits;
        }
        if (i < MinNonFocusMask) {
            return MaxAllowedForMinNonFocusBits;
        }
        if (i < 65535) {
            return MaxAllowedForMinFocusBits;
        }
        if (i < MaxFocusMask) {
            return MaxAllowedForMaxFocusBits;
        }
        throwInvalidConstraintsSizeException(i);
        throw new KotlinNothingValueException();
    }

    private static final int minHeightOffsets(int i) {
        return i + 15;
    }

    /* JADX INFO: renamed from: offset-NN6Ew-U, reason: not valid java name */
    public static final long m1031offsetNN6EwU(long j, int i, int i2) {
        int iM1014getMinWidthimpl = Constraints.m1014getMinWidthimpl(j) + i;
        if (iM1014getMinWidthimpl < 0) {
            iM1014getMinWidthimpl = 0;
        }
        int iM1012getMaxWidthimpl = Constraints.m1012getMaxWidthimpl(j);
        if (iM1012getMaxWidthimpl != Integer.MAX_VALUE && (iM1012getMaxWidthimpl = iM1012getMaxWidthimpl + i) < 0) {
            iM1012getMaxWidthimpl = 0;
        }
        int iM1013getMinHeightimpl = Constraints.m1013getMinHeightimpl(j) + i2;
        if (iM1013getMinHeightimpl < 0) {
            iM1013getMinHeightimpl = 0;
        }
        int iM1011getMaxHeightimpl = Constraints.m1011getMaxHeightimpl(j);
        return Constraints(iM1014getMinWidthimpl, iM1012getMaxWidthimpl, iM1013getMinHeightimpl, (iM1011getMaxHeightimpl == Integer.MAX_VALUE || (iM1011getMaxHeightimpl = iM1011getMaxHeightimpl + i2) >= 0) ? iM1011getMaxHeightimpl : 0);
    }

    /* JADX INFO: renamed from: offset-NN6Ew-U$default, reason: not valid java name */
    public static /* synthetic */ long m1032offsetNN6EwU$default(long j, int i, int i2, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            i = 0;
        }
        if ((i3 & 2) != 0) {
            i2 = 0;
        }
        return m1031offsetNN6EwU(j, i, i2);
    }

    public static final void throwInvalidConstraintException(int i, int i2) {
        throw new IllegalArgumentException("Can't represent a width of " + i + " and height of " + i2 + " in Constraints");
    }

    public static final Void throwInvalidConstraintsSizeException(int i) {
        throw new IllegalArgumentException("Can't represent a size of " + i + " in Constraints");
    }

    private static final int widthMask(int i) {
        return (1 << (i + 13)) - 1;
    }
}
