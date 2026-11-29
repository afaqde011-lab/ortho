package androidx.compose.ui.unit;

import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.geometry.Size;
import kotlin.Metadata;

/* JADX INFO: compiled from: Density.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\bg\u0018\u00002\u00020\u0001J\u0016\u0010\b\u001a\u00020\t*\u00020\nH\u0017ø\u0001\u0000¢\u0006\u0004\b\u000b\u0010\fJ\u0016\u0010\b\u001a\u00020\t*\u00020\rH\u0017ø\u0001\u0000¢\u0006\u0004\b\u000e\u0010\u000fJ\u0019\u0010\u0010\u001a\u00020\n*\u00020\u0003H\u0017ø\u0001\u0001ø\u0001\u0000¢\u0006\u0004\b\u0011\u0010\u0012J\u0019\u0010\u0010\u001a\u00020\n*\u00020\tH\u0017ø\u0001\u0001ø\u0001\u0000¢\u0006\u0004\b\u0011\u0010\u0013J\u0016\u0010\u0014\u001a\u00020\u0015*\u00020\u0016H\u0017ø\u0001\u0000¢\u0006\u0004\b\u0017\u0010\u0018J\u0016\u0010\u0019\u001a\u00020\u0003*\u00020\nH\u0017ø\u0001\u0000¢\u0006\u0004\b\u001a\u0010\u0012J\u0016\u0010\u0019\u001a\u00020\u0003*\u00020\rH\u0017ø\u0001\u0000¢\u0006\u0004\b\u001b\u0010\u001cJ\f\u0010\u001d\u001a\u00020\u001e*\u00020\u001fH\u0017J\u0016\u0010 \u001a\u00020\u0016*\u00020\u0015H\u0017ø\u0001\u0000¢\u0006\u0004\b!\u0010\u0018J\u0019\u0010\"\u001a\u00020\r*\u00020\u0003H\u0017ø\u0001\u0001ø\u0001\u0000¢\u0006\u0004\b#\u0010$J\u0019\u0010\"\u001a\u00020\r*\u00020\tH\u0017ø\u0001\u0001ø\u0001\u0000¢\u0006\u0004\b#\u0010%R\u001a\u0010\u0002\u001a\u00020\u00038&X§\u0004¢\u0006\f\u0012\u0004\b\u0004\u0010\u0005\u001a\u0004\b\u0006\u0010\u0007ø\u0001\u0002\u0082\u0002\u0011\n\u0005\b¡\u001e0\u0001\n\u0002\b!\n\u0004\b!0\u0001¨\u0006&À\u0006\u0003"}, d2 = {"Landroidx/compose/ui/unit/Density;", "Landroidx/compose/ui/unit/FontScaling;", "density", "", "getDensity$annotations", "()V", "getDensity", "()F", "roundToPx", "", "Landroidx/compose/ui/unit/Dp;", "roundToPx-0680j_4", "(F)I", "Landroidx/compose/ui/unit/TextUnit;", "roundToPx--R2X_6o", "(J)I", "toDp", "toDp-u2uoSUM", "(F)F", "(I)F", "toDpSize", "Landroidx/compose/ui/unit/DpSize;", "Landroidx/compose/ui/geometry/Size;", "toDpSize-k-rfVVM", "(J)J", "toPx", "toPx-0680j_4", "toPx--R2X_6o", "(J)F", "toRect", "Landroidx/compose/ui/geometry/Rect;", "Landroidx/compose/ui/unit/DpRect;", "toSize", "toSize-XkaWNTQ", "toSp", "toSp-kPz2Gy4", "(F)J", "(I)J", "ui-unit_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public interface Density extends FontScaling {

    /* JADX INFO: renamed from: androidx.compose.ui.unit.Density$-CC, reason: invalid class name */
    /* JADX INFO: compiled from: Density.kt */
    public final /* synthetic */ class CC {
        /* JADX INFO: renamed from: $default$roundToPx--R2X_6o, reason: not valid java name */
        public static int m1043$default$roundToPxR2X_6o(Density density, long j) {
            return Math.round(density.mo1038toPxR2X_6o(j));
        }

        /* JADX INFO: renamed from: $default$roundToPx-0680j_4, reason: not valid java name */
        public static int m1044$default$roundToPx0680j_4(Density density, float f) {
            float fMo1039toPx0680j_4 = density.mo1039toPx0680j_4(f);
            if (Float.isInfinite(fMo1039toPx0680j_4)) {
                return Integer.MAX_VALUE;
            }
            return Math.round(fMo1039toPx0680j_4);
        }

        /* JADX INFO: renamed from: $default$toDp-u2uoSUM, reason: not valid java name */
        public static float m1045$default$toDpu2uoSUM(Density density, float f) {
            return Dp.m1081constructorimpl(f / density.getDensity());
        }

        /* JADX INFO: renamed from: $default$toDp-u2uoSUM, reason: not valid java name */
        public static float m1046$default$toDpu2uoSUM(Density density, int i) {
            return Dp.m1081constructorimpl(i / density.getDensity());
        }

        /* JADX INFO: renamed from: $default$toDpSize-k-rfVVM, reason: not valid java name */
        public static long m1047$default$toDpSizekrfVVM(Density density, long j) {
            return j != 9205357640488583168L ? DpKt.m1103DpSizeYgX7TsA(density.mo1035toDpu2uoSUM(Float.intBitsToFloat((int) (j >> 32))), density.mo1035toDpu2uoSUM(Float.intBitsToFloat((int) (j & 4294967295L)))) : DpSize.INSTANCE.m1188getUnspecifiedMYxV2XQ();
        }

        /* JADX INFO: renamed from: $default$toPx--R2X_6o, reason: not valid java name */
        public static float m1048$default$toPxR2X_6o(Density density, long j) {
            if (!TextUnitType.m1307equalsimpl0(TextUnit.m1278getTypeUIouoOA(j), TextUnitType.INSTANCE.m1312getSpUIouoOA())) {
                InlineClassHelperKt.throwIllegalStateException("Only Sp can convert to Px");
            }
            return density.mo1039toPx0680j_4(density.mo1077toDpGaN1DYA(j));
        }

        /* JADX INFO: renamed from: $default$toPx-0680j_4, reason: not valid java name */
        public static float m1049$default$toPx0680j_4(Density density, float f) {
            return f * density.getDensity();
        }

        public static Rect $default$toRect(Density density, DpRect dpRect) {
            return new Rect(density.mo1039toPx0680j_4(dpRect.m1164getLeftD9Ej5fM()), density.mo1039toPx0680j_4(dpRect.m1166getTopD9Ej5fM()), density.mo1039toPx0680j_4(dpRect.m1165getRightD9Ej5fM()), density.mo1039toPx0680j_4(dpRect.m1163getBottomD9Ej5fM()));
        }

        /* JADX INFO: renamed from: $default$toSize-XkaWNTQ, reason: not valid java name */
        public static long m1050$default$toSizeXkaWNTQ(Density density, long j) {
            if (j == 9205357640488583168L) {
                return Size.Companion.getUnspecified-NH-jbRc();
            }
            float fMo1039toPx0680j_4 = density.mo1039toPx0680j_4(DpSize.m1179getWidthD9Ej5fM(j));
            return Size.constructor-impl((((long) Float.floatToRawIntBits(density.mo1039toPx0680j_4(DpSize.m1177getHeightD9Ej5fM(j)))) & 4294967295L) | (Float.floatToRawIntBits(fMo1039toPx0680j_4) << 32));
        }

        /* JADX INFO: renamed from: $default$toSp-kPz2Gy4, reason: not valid java name */
        public static long m1051$default$toSpkPz2Gy4(Density density, float f) {
            return density.mo1078toSp0xMU5do(density.mo1035toDpu2uoSUM(f));
        }

        /* JADX INFO: renamed from: $default$toSp-kPz2Gy4, reason: not valid java name */
        public static long m1052$default$toSpkPz2Gy4(Density density, int i) {
            return density.mo1078toSp0xMU5do(density.mo1036toDpu2uoSUM(i));
        }
    }

    /* JADX INFO: compiled from: Density.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = 48)
    public static final class DefaultImpls {
        public static /* synthetic */ void getDensity$annotations() {
        }

        @Deprecated
        /* JADX INFO: renamed from: roundToPx--R2X_6o, reason: not valid java name */
        public static int m1065roundToPxR2X_6o(Density density, long j) {
            return CC.m1043$default$roundToPxR2X_6o(density, j);
        }

        @Deprecated
        /* JADX INFO: renamed from: roundToPx-0680j_4, reason: not valid java name */
        public static int m1066roundToPx0680j_4(Density density, float f) {
            return CC.m1044$default$roundToPx0680j_4(density, f);
        }

        @Deprecated
        /* JADX INFO: renamed from: toDp-GaN1DYA, reason: not valid java name */
        public static float m1067toDpGaN1DYA(Density density, long j) {
            return FontScaling.CC.m1190$default$toDpGaN1DYA(density, j);
        }

        @Deprecated
        /* JADX INFO: renamed from: toDp-u2uoSUM, reason: not valid java name */
        public static float m1068toDpu2uoSUM(Density density, float f) {
            return CC.m1045$default$toDpu2uoSUM(density, f);
        }

        @Deprecated
        /* JADX INFO: renamed from: toDp-u2uoSUM, reason: not valid java name */
        public static float m1069toDpu2uoSUM(Density density, int i) {
            return CC.m1046$default$toDpu2uoSUM(density, i);
        }

        @Deprecated
        /* JADX INFO: renamed from: toDpSize-k-rfVVM, reason: not valid java name */
        public static long m1070toDpSizekrfVVM(Density density, long j) {
            return CC.m1047$default$toDpSizekrfVVM(density, j);
        }

        @Deprecated
        /* JADX INFO: renamed from: toPx--R2X_6o, reason: not valid java name */
        public static float m1071toPxR2X_6o(Density density, long j) {
            return CC.m1048$default$toPxR2X_6o(density, j);
        }

        @Deprecated
        /* JADX INFO: renamed from: toPx-0680j_4, reason: not valid java name */
        public static float m1072toPx0680j_4(Density density, float f) {
            return CC.m1049$default$toPx0680j_4(density, f);
        }

        @Deprecated
        public static Rect toRect(Density density, DpRect dpRect) {
            return CC.$default$toRect(density, dpRect);
        }

        @Deprecated
        /* JADX INFO: renamed from: toSize-XkaWNTQ, reason: not valid java name */
        public static long m1073toSizeXkaWNTQ(Density density, long j) {
            return CC.m1050$default$toSizeXkaWNTQ(density, j);
        }

        @Deprecated
        /* JADX INFO: renamed from: toSp-0xMU5do, reason: not valid java name */
        public static long m1074toSp0xMU5do(Density density, float f) {
            return FontScaling.CC.m1191$default$toSp0xMU5do(density, f);
        }

        @Deprecated
        /* JADX INFO: renamed from: toSp-kPz2Gy4, reason: not valid java name */
        public static long m1075toSpkPz2Gy4(Density density, float f) {
            return CC.m1051$default$toSpkPz2Gy4(density, f);
        }

        @Deprecated
        /* JADX INFO: renamed from: toSp-kPz2Gy4, reason: not valid java name */
        public static long m1076toSpkPz2Gy4(Density density, int i) {
            return CC.m1052$default$toSpkPz2Gy4(density, i);
        }
    }

    float getDensity();

    /* JADX INFO: renamed from: roundToPx--R2X_6o, reason: not valid java name */
    int mo1033roundToPxR2X_6o(long j);

    /* JADX INFO: renamed from: roundToPx-0680j_4, reason: not valid java name */
    int mo1034roundToPx0680j_4(float f);

    /* JADX INFO: renamed from: toDp-u2uoSUM, reason: not valid java name */
    float mo1035toDpu2uoSUM(float f);

    /* JADX INFO: renamed from: toDp-u2uoSUM, reason: not valid java name */
    float mo1036toDpu2uoSUM(int i);

    /* JADX INFO: renamed from: toDpSize-k-rfVVM, reason: not valid java name */
    long mo1037toDpSizekrfVVM(long j);

    /* JADX INFO: renamed from: toPx--R2X_6o, reason: not valid java name */
    float mo1038toPxR2X_6o(long j);

    /* JADX INFO: renamed from: toPx-0680j_4, reason: not valid java name */
    float mo1039toPx0680j_4(float f);

    Rect toRect(DpRect dpRect);

    /* JADX INFO: renamed from: toSize-XkaWNTQ, reason: not valid java name */
    long mo1040toSizeXkaWNTQ(long j);

    /* JADX INFO: renamed from: toSp-kPz2Gy4, reason: not valid java name */
    long mo1041toSpkPz2Gy4(float f);

    /* JADX INFO: renamed from: toSp-kPz2Gy4, reason: not valid java name */
    long mo1042toSpkPz2Gy4(int i);
}
