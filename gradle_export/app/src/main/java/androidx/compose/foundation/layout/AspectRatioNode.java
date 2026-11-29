package androidx.compose.foundation.layout;

import androidx.compose.ui.Modifier;
import androidx.compose.ui.layout.IntrinsicMeasurable;
import androidx.compose.ui.layout.IntrinsicMeasureScope;
import androidx.compose.ui.layout.Measurable;
import androidx.compose.ui.layout.MeasureResult;
import androidx.compose.ui.layout.MeasureScope;
import androidx.compose.ui.layout.Placeable;
import androidx.compose.ui.node.LayoutModifierNode;
import androidx.compose.ui.unit.Constraints;
import androidx.compose.ui.unit.IntSize;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;

/* JADX INFO: compiled from: AspectRatio.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0010\b\u0002\u0018\u00002\u00020\u00012\u00020\u0002B\u0015\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\u0016\u0010\u0010\u001a\u00020\u0011*\u00020\u0012H\u0002ø\u0001\u0000¢\u0006\u0004\b\u0013\u0010\u0014J\u001c\u0010\u0015\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0016H\u0016J\u001c\u0010\u001b\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001c\u001a\u00020\u0016H\u0016J&\u0010\u001d\u001a\u00020\u001e*\u00020\u001f2\u0006\u0010\u0018\u001a\u00020 2\u0006\u0010!\u001a\u00020\u0012H\u0016ø\u0001\u0000¢\u0006\u0004\b\"\u0010#J\u001c\u0010$\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0016H\u0016J\u001c\u0010%\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001c\u001a\u00020\u0016H\u0016J\u001e\u0010&\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b(\u0010)J\u001e\u0010*\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b+\u0010)J\u001e\u0010,\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b-\u0010)J\u001e\u0010.\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b/\u0010)R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000bR\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000f\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u00060"}, d2 = {"Landroidx/compose/foundation/layout/AspectRatioNode;", "Landroidx/compose/ui/node/LayoutModifierNode;", "Landroidx/compose/ui/Modifier$Node;", "aspectRatio", "", "matchHeightConstraintsFirst", "", "(FZ)V", "getAspectRatio", "()F", "setAspectRatio", "(F)V", "getMatchHeightConstraintsFirst", "()Z", "setMatchHeightConstraintsFirst", "(Z)V", "findSize", "Landroidx/compose/ui/unit/IntSize;", "Landroidx/compose/ui/unit/Constraints;", "findSize-ToXhtMw", "(J)J", "maxIntrinsicHeight", "", "Landroidx/compose/ui/layout/IntrinsicMeasureScope;", "measurable", "Landroidx/compose/ui/layout/IntrinsicMeasurable;", "width", "maxIntrinsicWidth", "height", "measure", "Landroidx/compose/ui/layout/MeasureResult;", "Landroidx/compose/ui/layout/MeasureScope;", "Landroidx/compose/ui/layout/Measurable;", "constraints", "measure-3p2s80s", "(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;", "minIntrinsicHeight", "minIntrinsicWidth", "tryMaxHeight", "enforceConstraints", "tryMaxHeight-JN-0ABg", "(JZ)J", "tryMaxWidth", "tryMaxWidth-JN-0ABg", "tryMinHeight", "tryMinHeight-JN-0ABg", "tryMinWidth", "tryMinWidth-JN-0ABg", "foundation-layout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
final class AspectRatioNode extends Modifier.Node implements LayoutModifierNode {
    private float aspectRatio;
    private boolean matchHeightConstraintsFirst;

    public final float getAspectRatio() {
        return this.aspectRatio;
    }

    public final void setAspectRatio(float f) {
        this.aspectRatio = f;
    }

    public final boolean getMatchHeightConstraintsFirst() {
        return this.matchHeightConstraintsFirst;
    }

    public final void setMatchHeightConstraintsFirst(boolean z) {
        this.matchHeightConstraintsFirst = z;
    }

    public AspectRatioNode(float f, boolean z) {
        this.aspectRatio = f;
        this.matchHeightConstraintsFirst = z;
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    /* JADX INFO: renamed from: measure-3p2s80s */
    public MeasureResult mo87measure3p2s80s(MeasureScope measureScope, Measurable measurable, long j) {
        long jM661findSizeToXhtMw = m661findSizeToXhtMw(j);
        if (!IntSize.m6995equalsimpl0(jM661findSizeToXhtMw, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
            j = Constraints.INSTANCE.m6775fixedJhjzzOo((int) (jM661findSizeToXhtMw >> 32), (int) (jM661findSizeToXhtMw & 4294967295L));
        }
        final Placeable placeableMo5528measureBRTryo0 = measurable.mo5528measureBRTryo0(j);
        return MeasureScope.CC.layout$default(measureScope, placeableMo5528measureBRTryo0.getWidth(), placeableMo5528measureBRTryo0.getHeight(), null, new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.layout.AspectRatioNode$measure$1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                invoke2(placementScope);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(Placeable.PlacementScope placementScope) {
                Placeable.PlacementScope.placeRelative$default(placementScope, placeableMo5528measureBRTryo0, 0, 0, 0.0f, 4, null);
            }
        }, 4, null);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int minIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        if (i == Integer.MAX_VALUE) {
            return intrinsicMeasurable.minIntrinsicWidth(i);
        }
        return Math.round(i * this.aspectRatio);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int maxIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        if (i == Integer.MAX_VALUE) {
            return intrinsicMeasurable.maxIntrinsicWidth(i);
        }
        return Math.round(i * this.aspectRatio);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int minIntrinsicHeight(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        if (i == Integer.MAX_VALUE) {
            return intrinsicMeasurable.minIntrinsicHeight(i);
        }
        return Math.round(i / this.aspectRatio);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int maxIntrinsicHeight(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        if (i == Integer.MAX_VALUE) {
            return intrinsicMeasurable.maxIntrinsicHeight(i);
        }
        return Math.round(i / this.aspectRatio);
    }

    /* JADX INFO: renamed from: findSize-ToXhtMw, reason: not valid java name */
    private final long m661findSizeToXhtMw(long j) {
        if (!this.matchHeightConstraintsFirst) {
            long jM663tryMaxWidthJN0ABg = m663tryMaxWidthJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM663tryMaxWidthJN0ABg, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM663tryMaxWidthJN0ABg;
            }
            long jM662tryMaxHeightJN0ABg = m662tryMaxHeightJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM662tryMaxHeightJN0ABg, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM662tryMaxHeightJN0ABg;
            }
            long jM665tryMinWidthJN0ABg = m665tryMinWidthJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM665tryMinWidthJN0ABg, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM665tryMinWidthJN0ABg;
            }
            long jM664tryMinHeightJN0ABg = m664tryMinHeightJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM664tryMinHeightJN0ABg, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM664tryMinHeightJN0ABg;
            }
            long jM663tryMaxWidthJN0ABg2 = m663tryMaxWidthJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM663tryMaxWidthJN0ABg2, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM663tryMaxWidthJN0ABg2;
            }
            long jM662tryMaxHeightJN0ABg2 = m662tryMaxHeightJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM662tryMaxHeightJN0ABg2, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM662tryMaxHeightJN0ABg2;
            }
            long jM665tryMinWidthJN0ABg2 = m665tryMinWidthJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM665tryMinWidthJN0ABg2, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM665tryMinWidthJN0ABg2;
            }
            long jM664tryMinHeightJN0ABg2 = m664tryMinHeightJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM664tryMinHeightJN0ABg2, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM664tryMinHeightJN0ABg2;
            }
        } else {
            long jM662tryMaxHeightJN0ABg3 = m662tryMaxHeightJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM662tryMaxHeightJN0ABg3, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM662tryMaxHeightJN0ABg3;
            }
            long jM663tryMaxWidthJN0ABg3 = m663tryMaxWidthJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM663tryMaxWidthJN0ABg3, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM663tryMaxWidthJN0ABg3;
            }
            long jM664tryMinHeightJN0ABg3 = m664tryMinHeightJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM664tryMinHeightJN0ABg3, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM664tryMinHeightJN0ABg3;
            }
            long jM665tryMinWidthJN0ABg3 = m665tryMinWidthJN0ABg(j, true);
            if (!IntSize.m6995equalsimpl0(jM665tryMinWidthJN0ABg3, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM665tryMinWidthJN0ABg3;
            }
            long jM662tryMaxHeightJN0ABg4 = m662tryMaxHeightJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM662tryMaxHeightJN0ABg4, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM662tryMaxHeightJN0ABg4;
            }
            long jM663tryMaxWidthJN0ABg4 = m663tryMaxWidthJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM663tryMaxWidthJN0ABg4, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM663tryMaxWidthJN0ABg4;
            }
            long jM664tryMinHeightJN0ABg4 = m664tryMinHeightJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM664tryMinHeightJN0ABg4, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM664tryMinHeightJN0ABg4;
            }
            long jM665tryMinWidthJN0ABg4 = m665tryMinWidthJN0ABg(j, false);
            if (!IntSize.m6995equalsimpl0(jM665tryMinWidthJN0ABg4, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                return jM665tryMinWidthJN0ABg4;
            }
        }
        return IntSize.INSTANCE.m7002getZeroYbymL2g();
    }

    /* JADX INFO: renamed from: tryMaxWidth-JN-0ABg, reason: not valid java name */
    private final long m663tryMaxWidthJN0ABg(long j, boolean z) {
        int iRound;
        int iM6765getMaxWidthimpl = Constraints.m6765getMaxWidthimpl(j);
        if (iM6765getMaxWidthimpl == Integer.MAX_VALUE || (iRound = Math.round(iM6765getMaxWidthimpl / this.aspectRatio)) <= 0 || (z && !AspectRatioKt.m660isSatisfiedByNN6EwU(j, iM6765getMaxWidthimpl, iRound))) {
            return IntSize.INSTANCE.m7002getZeroYbymL2g();
        }
        return IntSize.m6992constructorimpl((((long) iM6765getMaxWidthimpl) << 32) | (((long) iRound) & 4294967295L));
    }

    /* JADX INFO: renamed from: tryMaxHeight-JN-0ABg, reason: not valid java name */
    private final long m662tryMaxHeightJN0ABg(long j, boolean z) {
        int iRound;
        int iM6764getMaxHeightimpl = Constraints.m6764getMaxHeightimpl(j);
        if (iM6764getMaxHeightimpl == Integer.MAX_VALUE || (iRound = Math.round(iM6764getMaxHeightimpl * this.aspectRatio)) <= 0 || (z && !AspectRatioKt.m660isSatisfiedByNN6EwU(j, iRound, iM6764getMaxHeightimpl))) {
            return IntSize.INSTANCE.m7002getZeroYbymL2g();
        }
        return IntSize.m6992constructorimpl((((long) iRound) << 32) | (((long) iM6764getMaxHeightimpl) & 4294967295L));
    }

    /* JADX INFO: renamed from: tryMinWidth-JN-0ABg, reason: not valid java name */
    private final long m665tryMinWidthJN0ABg(long j, boolean z) {
        int iM6767getMinWidthimpl = Constraints.m6767getMinWidthimpl(j);
        int iRound = Math.round(iM6767getMinWidthimpl / this.aspectRatio);
        if (iRound <= 0 || (z && !AspectRatioKt.m660isSatisfiedByNN6EwU(j, iM6767getMinWidthimpl, iRound))) {
            return IntSize.INSTANCE.m7002getZeroYbymL2g();
        }
        return IntSize.m6992constructorimpl((((long) iM6767getMinWidthimpl) << 32) | (((long) iRound) & 4294967295L));
    }

    /* JADX INFO: renamed from: tryMinHeight-JN-0ABg, reason: not valid java name */
    private final long m664tryMinHeightJN0ABg(long j, boolean z) {
        int iM6766getMinHeightimpl = Constraints.m6766getMinHeightimpl(j);
        int iRound = Math.round(iM6766getMinHeightimpl * this.aspectRatio);
        if (iRound <= 0 || (z && !AspectRatioKt.m660isSatisfiedByNN6EwU(j, iRound, iM6766getMinHeightimpl))) {
            return IntSize.INSTANCE.m7002getZeroYbymL2g();
        }
        return IntSize.m6992constructorimpl((((long) iRound) << 32) | (((long) iM6766getMinHeightimpl) & 4294967295L));
    }
}
