package androidx.compose.foundation.text;

import androidx.appcompat.R;
import androidx.compose.foundation.text.modifiers.TextAutoSizeLayoutScope;
import androidx.compose.ui.text.AnnotatedString;
import androidx.compose.ui.text.TextLayoutResult;
import androidx.compose.ui.text.style.TextOverflow;
import androidx.compose.ui.unit.TextUnit;
import androidx.compose.ui.unit.TextUnitKt;
import androidx.compose.ui.unit.TextUnitType;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: TextAutoSize.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0002\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\u0013\u0010\f\u001a\u00020\t2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0096\u0002J\b\u0010\u000f\u001a\u00020\u0010H\u0016J&\u0010\u0011\u001a\u00020\u0003*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0016ø\u0001\u0000¢\u0006\u0004\b\u0017\u0010\u0018R\u0016\u0010\u0004\u001a\u00020\u0003X\u0082\u0004ø\u0001\u0000ø\u0001\u0001¢\u0006\u0004\n\u0002\u0010\u0007R\u0016\u0010\u0002\u001a\u00020\u0003X\u0082\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0004\n\u0002\u0010\u0007R\u0016\u0010\u0005\u001a\u00020\u0003X\u0082\u0004ø\u0001\u0000ø\u0001\u0001¢\u0006\u0004\n\u0002\u0010\u0007R\u0018\u0010\b\u001a\u00020\t*\u00020\n8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\u000b\u0082\u0002\u000b\n\u0005\b¡\u001e0\u0001\n\u0002\b!¨\u0006\u0019"}, d2 = {"Landroidx/compose/foundation/text/AutoSizeStepBased;", "Landroidx/compose/foundation/text/TextAutoSize;", "minFontSize", "Landroidx/compose/ui/unit/TextUnit;", "maxFontSize", "stepSize", "(JJJLkotlin/jvm/internal/DefaultConstructorMarker;)V", "J", "isLastLineEllipsized", "", "Landroidx/compose/ui/text/TextLayoutResult;", "(Landroidx/compose/ui/text/TextLayoutResult;)Z", "equals", "other", "", "hashCode", "", "getFontSize", "Landroidx/compose/foundation/text/modifiers/TextAutoSizeLayoutScope;", "constraints", "Landroidx/compose/ui/unit/Constraints;", "text", "Landroidx/compose/ui/text/AnnotatedString;", "getFontSize-Ci0_558", "(Landroidx/compose/foundation/text/modifiers/TextAutoSizeLayoutScope;JLandroidx/compose/ui/text/AnnotatedString;)J", "foundation_release"}, k = 1, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
final class AutoSizeStepBased implements TextAutoSize {
    private final long maxFontSize;
    private long minFontSize;
    private final long stepSize;

    private AutoSizeStepBased(long j, long j2, long j3) {
        this.minFontSize = j;
        this.maxFontSize = j2;
        this.stepSize = j3;
        if (TextUnit.equals-impl0(j, TextUnit.Companion.getUnspecified-XSAIIZE())) {
            throw new IllegalArgumentException("AutoSize.StepBased: TextUnit.Unspecified is not a valid value for minFontSize. Try using other values e.g. 10.sp");
        }
        if (TextUnit.equals-impl0(j2, TextUnit.Companion.getUnspecified-XSAIIZE())) {
            throw new IllegalArgumentException("AutoSize.StepBased: TextUnit.Unspecified is not a valid value for maxFontSize. Try using other values e.g. 100.sp");
        }
        if (TextUnit.equals-impl0(j3, TextUnit.Companion.getUnspecified-XSAIIZE())) {
            throw new IllegalArgumentException("AutoSize.StepBased: TextUnit.Unspecified is not a valid value for stepSize. Try using other values e.g. 0.25.sp");
        }
        if (TextUnitType.equals-impl0(TextUnit.getType-UIouoOA(this.minFontSize), TextUnit.getType-UIouoOA(j2))) {
            long j4 = this.minFontSize;
            TextUnitKt.checkArithmetic-NB67dxo(j4, j2);
            if (Float.compare(TextUnit.getValue-impl(j4), TextUnit.getValue-impl(j2)) > 0) {
                this.minFontSize = j2;
            }
        }
        if (TextUnitType.equals-impl0(TextUnit.getType-UIouoOA(j3), TextUnitType.Companion.getSp-UIouoOA())) {
            long sp = TextUnitKt.getSp(1.0E-4f);
            TextUnitKt.checkArithmetic-NB67dxo(j3, sp);
            if (Float.compare(TextUnit.getValue-impl(j3), TextUnit.getValue-impl(sp)) < 0) {
                throw new IllegalArgumentException("AutoSize.StepBased: stepSize must be greater than or equal to 0.0001f.sp");
            }
        }
        if (TextUnit.getValue-impl(this.minFontSize) < 0.0f) {
            throw new IllegalArgumentException("AutoSize.StepBased: minFontSize must not be negative");
        }
        if (TextUnit.getValue-impl(j2) < 0.0f) {
            throw new IllegalArgumentException("AutoSize.StepBased: maxFontSize must not be negative");
        }
    }

    public /* synthetic */ AutoSizeStepBased(long j, long j2, long j3, DefaultConstructorMarker defaultConstructorMarker) {
        this(j, j2, j3);
    }

    private final boolean isLastLineEllipsized(TextLayoutResult textLayoutResult) {
        if (textLayoutResult.getLineCount() > 0) {
            return textLayoutResult.isLineEllipsized(textLayoutResult.getLineCount() - 1);
        }
        return false;
    }

    @Override // androidx.compose.foundation.text.TextAutoSize
    public boolean equals(Object other) {
        if (other == this) {
            return true;
        }
        if (other == null || !(other instanceof AutoSizeStepBased)) {
            return false;
        }
        AutoSizeStepBased autoSizeStepBased = (AutoSizeStepBased) other;
        return TextUnit.equals-impl0(autoSizeStepBased.minFontSize, this.minFontSize) && TextUnit.equals-impl0(autoSizeStepBased.maxFontSize, this.maxFontSize) && TextUnit.equals-impl0(autoSizeStepBased.stepSize, this.stepSize);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0060  */
    @Override // androidx.compose.foundation.text.TextAutoSize
    /* JADX INFO: renamed from: getFontSize-Ci0_558, reason: not valid java name */
    public long mo1298getFontSizeCi0_558(TextAutoSizeLayoutScope textAutoSizeLayoutScope, long j, AnnotatedString annotatedString) {
        float f = textAutoSizeLayoutScope.toPx--R2X_6o(this.stepSize);
        float f2 = textAutoSizeLayoutScope.toPx--R2X_6o(this.minFontSize);
        float f3 = textAutoSizeLayoutScope.toPx--R2X_6o(this.maxFontSize);
        float f4 = 2;
        float f5 = (f2 + f3) / f4;
        float f6 = f2;
        float f7 = f3;
        while (true) {
            boolean z = false;
            if (f7 - f6 < f) {
                float fFloor = f2 + (((float) Math.floor((f6 - f2) / f)) * f);
                float f8 = f + fFloor;
                if (f8 <= f3) {
                    TextLayoutResult textLayoutResultMo1790performLayout5ZSfY2I = textAutoSizeLayoutScope.mo1790performLayout5ZSfY2I(j, annotatedString, textAutoSizeLayoutScope.toSp-kPz2Gy4(f8));
                    if (!(textLayoutResultMo1790performLayout5ZSfY2I.getDidOverflowWidth() || textLayoutResultMo1790performLayout5ZSfY2I.getDidOverflowHeight())) {
                        fFloor = f8;
                    }
                }
                return textAutoSizeLayoutScope.toSp-kPz2Gy4(fFloor);
            }
            TextLayoutResult textLayoutResultMo1790performLayout5ZSfY2I2 = textAutoSizeLayoutScope.mo1790performLayout5ZSfY2I(j, annotatedString, textAutoSizeLayoutScope.toSp-kPz2Gy4(f5));
            int i = textLayoutResultMo1790performLayout5ZSfY2I2.getLayoutInput().getOverflow-gIe3tQ8();
            if (!(TextOverflow.equals-impl0(i, TextOverflow.Companion.getClip-gIe3tQ8()) ? true : TextOverflow.equals-impl0(i, TextOverflow.Companion.getVisible-gIe3tQ8()))) {
                if (!(TextOverflow.equals-impl0(i, TextOverflow.Companion.getStartEllipsis-gIe3tQ8()) ? true : TextOverflow.equals-impl0(i, TextOverflow.Companion.getMiddleEllipsis-gIe3tQ8()) ? true : TextOverflow.equals-impl0(i, TextOverflow.Companion.getEllipsis-gIe3tQ8()))) {
                    throw new IllegalArgumentException("TextOverflow type " + ((Object) TextOverflow.toString-impl(textLayoutResultMo1790performLayout5ZSfY2I2.getLayoutInput().getOverflow-gIe3tQ8())) + " is not supported.");
                }
                int i2 = 0;
                while (i2 < textLayoutResultMo1790performLayout5ZSfY2I2.getLineCount() && !textLayoutResultMo1790performLayout5ZSfY2I2.isLineEllipsized(i2)) {
                    i2++;
                }
                if (i2 > 0) {
                    z = true;
                }
            } else if (textLayoutResultMo1790performLayout5ZSfY2I2.getDidOverflowWidth() || textLayoutResultMo1790performLayout5ZSfY2I2.getDidOverflowHeight()) {
                z = true;
            }
            if (z) {
                f7 = f5;
            } else {
                f6 = f5;
            }
            f5 = (f6 + f7) / f4;
        }
    }

    @Override // androidx.compose.foundation.text.TextAutoSize
    public int hashCode() {
        return (((TextUnit.hashCode-impl(this.minFontSize) * 31) + TextUnit.hashCode-impl(this.maxFontSize)) * 31) + TextUnit.hashCode-impl(this.stepSize);
    }
}
