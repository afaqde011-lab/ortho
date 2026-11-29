package androidx.compose.foundation.text;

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
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0002\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\u0013\u0010\f\u001a\u00020\t2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0096\u0002J\b\u0010\u000f\u001a\u00020\u0010H\u0016J&\u0010\u0011\u001a\u00020\u0003*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0016ø\u0001\u0000¢\u0006\u0004\b\u0017\u0010\u0018R\u0016\u0010\u0004\u001a\u00020\u0003X\u0082\u0004ø\u0001\u0000ø\u0001\u0001¢\u0006\u0004\n\u0002\u0010\u0007R\u0016\u0010\u0002\u001a\u00020\u0003X\u0082\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0004\n\u0002\u0010\u0007R\u0016\u0010\u0005\u001a\u00020\u0003X\u0082\u0004ø\u0001\u0000ø\u0001\u0001¢\u0006\u0004\n\u0002\u0010\u0007R\u0018\u0010\b\u001a\u00020\t*\u00020\n8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\u000b\u0082\u0002\u000b\n\u0005\b¡\u001e0\u0001\n\u0002\b!¨\u0006\u0019"}, d2 = {"Landroidx/compose/foundation/text/AutoSizeStepBased;", "Landroidx/compose/foundation/text/TextAutoSize;", "minFontSize", "Landroidx/compose/ui/unit/TextUnit;", "maxFontSize", "stepSize", "(JJJLkotlin/jvm/internal/DefaultConstructorMarker;)V", "J", "isLastLineEllipsized", "", "Landroidx/compose/ui/text/TextLayoutResult;", "(Landroidx/compose/ui/text/TextLayoutResult;)Z", "equals", "other", "", "hashCode", "", "getFontSize", "Landroidx/compose/foundation/text/modifiers/TextAutoSizeLayoutScope;", "constraints", "Landroidx/compose/ui/unit/Constraints;", "text", "Landroidx/compose/ui/text/AnnotatedString;", "getFontSize-Ci0_558", "(Landroidx/compose/foundation/text/modifiers/TextAutoSizeLayoutScope;JLandroidx/compose/ui/text/AnnotatedString;)J", "foundation_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
final class AutoSizeStepBased implements TextAutoSize {
    private final long maxFontSize;
    private long minFontSize;
    private final long stepSize;

    public /* synthetic */ AutoSizeStepBased(long j, long j2, long j3, DefaultConstructorMarker defaultConstructorMarker) {
        this(j, j2, j3);
    }

    private AutoSizeStepBased(long j, long j2, long j3) {
        this.minFontSize = j;
        this.maxFontSize = j2;
        this.stepSize = j3;
        if (TextUnit.m7017equalsimpl0(j, TextUnit.INSTANCE.m7031getUnspecifiedXSAIIZE())) {
            throw new IllegalArgumentException("AutoSize.StepBased: TextUnit.Unspecified is not a valid value for minFontSize. Try using other values e.g. 10.sp");
        }
        if (TextUnit.m7017equalsimpl0(j2, TextUnit.INSTANCE.m7031getUnspecifiedXSAIIZE())) {
            throw new IllegalArgumentException("AutoSize.StepBased: TextUnit.Unspecified is not a valid value for maxFontSize. Try using other values e.g. 100.sp");
        }
        if (TextUnit.m7017equalsimpl0(j3, TextUnit.INSTANCE.m7031getUnspecifiedXSAIIZE())) {
            throw new IllegalArgumentException("AutoSize.StepBased: TextUnit.Unspecified is not a valid value for stepSize. Try using other values e.g. 0.25.sp");
        }
        if (TextUnitType.m7048equalsimpl0(TextUnit.m7019getTypeUIouoOA(this.minFontSize), TextUnit.m7019getTypeUIouoOA(j2))) {
            long j4 = this.minFontSize;
            TextUnitKt.m7034checkArithmeticNB67dxo(j4, j2);
            if (Float.compare(TextUnit.m7020getValueimpl(j4), TextUnit.m7020getValueimpl(j2)) > 0) {
                this.minFontSize = j2;
            }
        }
        if (TextUnitType.m7048equalsimpl0(TextUnit.m7019getTypeUIouoOA(j3), TextUnitType.INSTANCE.m7053getSpUIouoOA())) {
            long sp = TextUnitKt.getSp(1.0E-4f);
            TextUnitKt.m7034checkArithmeticNB67dxo(j3, sp);
            if (Float.compare(TextUnit.m7020getValueimpl(j3), TextUnit.m7020getValueimpl(sp)) < 0) {
                throw new IllegalArgumentException("AutoSize.StepBased: stepSize must be greater than or equal to 0.0001f.sp");
            }
        }
        if (TextUnit.m7020getValueimpl(this.minFontSize) < 0.0f) {
            throw new IllegalArgumentException("AutoSize.StepBased: minFontSize must not be negative");
        }
        if (TextUnit.m7020getValueimpl(j2) < 0.0f) {
            throw new IllegalArgumentException("AutoSize.StepBased: maxFontSize must not be negative");
        }
    }

    private final boolean isLastLineEllipsized(TextLayoutResult textLayoutResult) {
        if (textLayoutResult.getLineCount() > 0) {
            return textLayoutResult.isLineEllipsized(textLayoutResult.getLineCount() - 1);
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0060  */
    @Override // androidx.compose.foundation.text.TextAutoSize
    /* JADX INFO: renamed from: getFontSize-Ci0_558, reason: not valid java name */
    public long mo1068getFontSizeCi0_558(TextAutoSizeLayoutScope textAutoSizeLayoutScope, long j, AnnotatedString annotatedString) {
        float f = textAutoSizeLayoutScope.mo407toPxR2X_6o(this.stepSize);
        float f2 = textAutoSizeLayoutScope.mo407toPxR2X_6o(this.minFontSize);
        float f3 = textAutoSizeLayoutScope.mo407toPxR2X_6o(this.maxFontSize);
        float f4 = 2;
        float f5 = (f2 + f3) / f4;
        float f6 = f2;
        float f7 = f3;
        while (true) {
            boolean z = false;
            if (f7 - f6 >= f) {
                TextLayoutResult textLayoutResultMo1462performLayout5ZSfY2I = textAutoSizeLayoutScope.mo1462performLayout5ZSfY2I(j, annotatedString, textAutoSizeLayoutScope.mo411toSpkPz2Gy4(f5));
                int overflow = textLayoutResultMo1462performLayout5ZSfY2I.getLayoutInput().getOverflow();
                if (TextOverflow.m6738equalsimpl0(overflow, TextOverflow.INSTANCE.m6747getClipgIe3tQ8()) ? true : TextOverflow.m6738equalsimpl0(overflow, TextOverflow.INSTANCE.m6751getVisiblegIe3tQ8())) {
                    if (textLayoutResultMo1462performLayout5ZSfY2I.getDidOverflowWidth() || textLayoutResultMo1462performLayout5ZSfY2I.getDidOverflowHeight()) {
                        z = true;
                    }
                } else {
                    if (TextOverflow.m6738equalsimpl0(overflow, TextOverflow.INSTANCE.m6750getStartEllipsisgIe3tQ8()) ? true : TextOverflow.m6738equalsimpl0(overflow, TextOverflow.INSTANCE.m6749getMiddleEllipsisgIe3tQ8()) ? true : TextOverflow.m6738equalsimpl0(overflow, TextOverflow.INSTANCE.m6748getEllipsisgIe3tQ8())) {
                        int i = 0;
                        while (i < textLayoutResultMo1462performLayout5ZSfY2I.getLineCount() && !textLayoutResultMo1462performLayout5ZSfY2I.isLineEllipsized(i)) {
                            i++;
                        }
                        if (i > 0) {
                            z = true;
                        }
                    } else {
                        throw new IllegalArgumentException("TextOverflow type " + ((Object) TextOverflow.m6740toStringimpl(textLayoutResultMo1462performLayout5ZSfY2I.getLayoutInput().getOverflow())) + " is not supported.");
                    }
                }
                if (z) {
                    f7 = f5;
                } else {
                    f6 = f5;
                }
                f5 = (f6 + f7) / f4;
            } else {
                float fFloor = f2 + (((float) Math.floor((f6 - f2) / f)) * f);
                float f8 = f + fFloor;
                if (f8 <= f3) {
                    TextLayoutResult textLayoutResultMo1462performLayout5ZSfY2I2 = textAutoSizeLayoutScope.mo1462performLayout5ZSfY2I(j, annotatedString, textAutoSizeLayoutScope.mo411toSpkPz2Gy4(f8));
                    if (!(textLayoutResultMo1462performLayout5ZSfY2I2.getDidOverflowWidth() || textLayoutResultMo1462performLayout5ZSfY2I2.getDidOverflowHeight())) {
                        fFloor = f8;
                    }
                }
                return textAutoSizeLayoutScope.mo411toSpkPz2Gy4(fFloor);
            }
        }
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
        return TextUnit.m7017equalsimpl0(autoSizeStepBased.minFontSize, this.minFontSize) && TextUnit.m7017equalsimpl0(autoSizeStepBased.maxFontSize, this.maxFontSize) && TextUnit.m7017equalsimpl0(autoSizeStepBased.stepSize, this.stepSize);
    }

    @Override // androidx.compose.foundation.text.TextAutoSize
    public int hashCode() {
        return (((TextUnit.m7021hashCodeimpl(this.minFontSize) * 31) + TextUnit.m7021hashCodeimpl(this.maxFontSize)) * 31) + TextUnit.m7021hashCodeimpl(this.stepSize);
    }
}
