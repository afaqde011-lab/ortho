package androidx.compose.foundation.text.modifiers;

import androidx.appcompat.R;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.DpRect;
import androidx.compose.ui.unit.FontScaling;
import kotlin.Metadata;

/* JADX INFO: compiled from: TextAutoSizeLayoutScope.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b \u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0003"}, d2 = {"Landroidx/compose/foundation/text/modifiers/SimpleTextAutoSizeLayoutScope;", "Landroidx/compose/foundation/text/modifiers/TextAutoSizeLayoutScope;", "()V", "foundation_release"}, k = 1, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public abstract class SimpleTextAutoSizeLayoutScope implements TextAutoSizeLayoutScope {
    public static final int $stable = 0;

    /* JADX INFO: renamed from: roundToPx--R2X_6o, reason: not valid java name */
    public /* synthetic */ int m1820roundToPxR2X_6o(long j) {
        return Density.-CC.$default$roundToPx--R2X_6o(this, j);
    }

    /* JADX INFO: renamed from: roundToPx-0680j_4, reason: not valid java name */
    public /* synthetic */ int m1821roundToPx0680j_4(float f) {
        return Density.-CC.$default$roundToPx-0680j_4(this, f);
    }

    /* JADX INFO: renamed from: toDp-GaN1DYA, reason: not valid java name */
    public /* synthetic */ float m1822toDpGaN1DYA(long j) {
        return FontScaling.-CC.$default$toDp-GaN1DYA(this, j);
    }

    /* JADX INFO: renamed from: toDp-u2uoSUM, reason: not valid java name */
    public /* synthetic */ float m1823toDpu2uoSUM(float f) {
        return Density.-CC.$default$toDp-u2uoSUM(this, f);
    }

    /* JADX INFO: renamed from: toDp-u2uoSUM, reason: not valid java name */
    public /* synthetic */ float m1824toDpu2uoSUM(int i) {
        return Density.-CC.$default$toDp-u2uoSUM(this, i);
    }

    /* JADX INFO: renamed from: toDpSize-k-rfVVM, reason: not valid java name */
    public /* synthetic */ long m1825toDpSizekrfVVM(long j) {
        return Density.-CC.$default$toDpSize-k-rfVVM(this, j);
    }

    /* JADX INFO: renamed from: toPx--R2X_6o, reason: not valid java name */
    public /* synthetic */ float m1826toPxR2X_6o(long j) {
        return Density.-CC.$default$toPx--R2X_6o(this, j);
    }

    /* JADX INFO: renamed from: toPx-0680j_4, reason: not valid java name */
    public /* synthetic */ float m1827toPx0680j_4(float f) {
        return Density.-CC.$default$toPx-0680j_4(this, f);
    }

    public /* synthetic */ Rect toRect(DpRect dpRect) {
        return Density.-CC.$default$toRect(this, dpRect);
    }

    /* JADX INFO: renamed from: toSize-XkaWNTQ, reason: not valid java name */
    public /* synthetic */ long m1828toSizeXkaWNTQ(long j) {
        return Density.-CC.$default$toSize-XkaWNTQ(this, j);
    }

    /* JADX INFO: renamed from: toSp-0xMU5do, reason: not valid java name */
    public /* synthetic */ long m1829toSp0xMU5do(float f) {
        return FontScaling.-CC.$default$toSp-0xMU5do(this, f);
    }

    /* JADX INFO: renamed from: toSp-kPz2Gy4, reason: not valid java name */
    public /* synthetic */ long m1830toSpkPz2Gy4(float f) {
        return Density.-CC.$default$toSp-kPz2Gy4(this, f);
    }

    /* JADX INFO: renamed from: toSp-kPz2Gy4, reason: not valid java name */
    public /* synthetic */ long m1831toSpkPz2Gy4(int i) {
        return Density.-CC.$default$toSp-kPz2Gy4(this, i);
    }
}
