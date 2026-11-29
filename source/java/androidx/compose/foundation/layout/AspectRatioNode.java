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
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0010\b\u0002\u0018\u00002\u00020\u00012\u00020\u0002B\u0015\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\u0016\u0010\u0010\u001a\u00020\u0011*\u00020\u0012H\u0002ø\u0001\u0000¢\u0006\u0004\b\u0013\u0010\u0014J\u001c\u0010\u0015\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0016H\u0016J\u001c\u0010\u001b\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001c\u001a\u00020\u0016H\u0016J&\u0010\u001d\u001a\u00020\u001e*\u00020\u001f2\u0006\u0010\u0018\u001a\u00020 2\u0006\u0010!\u001a\u00020\u0012H\u0016ø\u0001\u0000¢\u0006\u0004\b\"\u0010#J\u001c\u0010$\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0016H\u0016J\u001c\u0010%\u001a\u00020\u0016*\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001c\u001a\u00020\u0016H\u0016J\u001e\u0010&\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b(\u0010)J\u001e\u0010*\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b+\u0010)J\u001e\u0010,\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b-\u0010)J\u001e\u0010.\u001a\u00020\u0011*\u00020\u00122\u0006\u0010'\u001a\u00020\u0006H\u0002ø\u0001\u0000¢\u0006\u0004\b/\u0010)R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000bR\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000f\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u00060"}, d2 = {"Landroidx/compose/foundation/layout/AspectRatioNode;", "Landroidx/compose/ui/node/LayoutModifierNode;", "Landroidx/compose/ui/Modifier$Node;", "aspectRatio", "", "matchHeightConstraintsFirst", "", "(FZ)V", "getAspectRatio", "()F", "setAspectRatio", "(F)V", "getMatchHeightConstraintsFirst", "()Z", "setMatchHeightConstraintsFirst", "(Z)V", "findSize", "Landroidx/compose/ui/unit/IntSize;", "Landroidx/compose/ui/unit/Constraints;", "findSize-ToXhtMw", "(J)J", "maxIntrinsicHeight", "", "Landroidx/compose/ui/layout/IntrinsicMeasureScope;", "measurable", "Landroidx/compose/ui/layout/IntrinsicMeasurable;", "width", "maxIntrinsicWidth", "height", "measure", "Landroidx/compose/ui/layout/MeasureResult;", "Landroidx/compose/ui/layout/MeasureScope;", "Landroidx/compose/ui/layout/Measurable;", "constraints", "measure-3p2s80s", "(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;", "minIntrinsicHeight", "minIntrinsicWidth", "tryMaxHeight", "enforceConstraints", "tryMaxHeight-JN-0ABg", "(JZ)J", "tryMaxWidth", "tryMaxWidth-JN-0ABg", "tryMinHeight", "tryMinHeight-JN-0ABg", "tryMinWidth", "tryMinWidth-JN-0ABg", "foundation-layout_release"}, k = 1, mv = {1, 9, 0}, xi = androidx.appcompat.R.styleable.AppCompatTheme_checkboxStyle)
final class AspectRatioNode extends Modifier.Node implements LayoutModifierNode {
    private float aspectRatio;
    private boolean matchHeightConstraintsFirst;

    public AspectRatioNode(float f, boolean z) {
        this.aspectRatio = f;
        this.matchHeightConstraintsFirst = z;
    }

    /* JADX INFO: renamed from: findSize-ToXhtMw, reason: not valid java name */
    private final long m813findSizeToXhtMw(long j) {
        if (this.matchHeightConstraintsFirst) {
            long jM814tryMaxHeightJN0ABg = m814tryMaxHeightJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM814tryMaxHeightJN0ABg, IntSize.Companion.getZero-YbymL2g())) {
                return jM814tryMaxHeightJN0ABg;
            }
            long jM815tryMaxWidthJN0ABg = m815tryMaxWidthJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM815tryMaxWidthJN0ABg, IntSize.Companion.getZero-YbymL2g())) {
                return jM815tryMaxWidthJN0ABg;
            }
            long jM816tryMinHeightJN0ABg = m816tryMinHeightJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM816tryMinHeightJN0ABg, IntSize.Companion.getZero-YbymL2g())) {
                return jM816tryMinHeightJN0ABg;
            }
            long jM817tryMinWidthJN0ABg = m817tryMinWidthJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM817tryMinWidthJN0ABg, IntSize.Companion.getZero-YbymL2g())) {
                return jM817tryMinWidthJN0ABg;
            }
            long jM814tryMaxHeightJN0ABg2 = m814tryMaxHeightJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM814tryMaxHeightJN0ABg2, IntSize.Companion.getZero-YbymL2g())) {
                return jM814tryMaxHeightJN0ABg2;
            }
            long jM815tryMaxWidthJN0ABg2 = m815tryMaxWidthJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM815tryMaxWidthJN0ABg2, IntSize.Companion.getZero-YbymL2g())) {
                return jM815tryMaxWidthJN0ABg2;
            }
            long jM816tryMinHeightJN0ABg2 = m816tryMinHeightJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM816tryMinHeightJN0ABg2, IntSize.Companion.getZero-YbymL2g())) {
                return jM816tryMinHeightJN0ABg2;
            }
            long jM817tryMinWidthJN0ABg2 = m817tryMinWidthJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM817tryMinWidthJN0ABg2, IntSize.Companion.getZero-YbymL2g())) {
                return jM817tryMinWidthJN0ABg2;
            }
        } else {
            long jM815tryMaxWidthJN0ABg3 = m815tryMaxWidthJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM815tryMaxWidthJN0ABg3, IntSize.Companion.getZero-YbymL2g())) {
                return jM815tryMaxWidthJN0ABg3;
            }
            long jM814tryMaxHeightJN0ABg3 = m814tryMaxHeightJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM814tryMaxHeightJN0ABg3, IntSize.Companion.getZero-YbymL2g())) {
                return jM814tryMaxHeightJN0ABg3;
            }
            long jM817tryMinWidthJN0ABg3 = m817tryMinWidthJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM817tryMinWidthJN0ABg3, IntSize.Companion.getZero-YbymL2g())) {
                return jM817tryMinWidthJN0ABg3;
            }
            long jM816tryMinHeightJN0ABg3 = m816tryMinHeightJN0ABg(j, true);
            if (!IntSize.equals-impl0(jM816tryMinHeightJN0ABg3, IntSize.Companion.getZero-YbymL2g())) {
                return jM816tryMinHeightJN0ABg3;
            }
            long jM815tryMaxWidthJN0ABg4 = m815tryMaxWidthJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM815tryMaxWidthJN0ABg4, IntSize.Companion.getZero-YbymL2g())) {
                return jM815tryMaxWidthJN0ABg4;
            }
            long jM814tryMaxHeightJN0ABg4 = m814tryMaxHeightJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM814tryMaxHeightJN0ABg4, IntSize.Companion.getZero-YbymL2g())) {
                return jM814tryMaxHeightJN0ABg4;
            }
            long jM817tryMinWidthJN0ABg4 = m817tryMinWidthJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM817tryMinWidthJN0ABg4, IntSize.Companion.getZero-YbymL2g())) {
                return jM817tryMinWidthJN0ABg4;
            }
            long jM816tryMinHeightJN0ABg4 = m816tryMinHeightJN0ABg(j, false);
            if (!IntSize.equals-impl0(jM816tryMinHeightJN0ABg4, IntSize.Companion.getZero-YbymL2g())) {
                return jM816tryMinHeightJN0ABg4;
            }
        }
        return IntSize.Companion.getZero-YbymL2g();
    }

    /* JADX INFO: renamed from: tryMaxHeight-JN-0ABg, reason: not valid java name */
    private final long m814tryMaxHeightJN0ABg(long j, boolean z) {
        int iRound;
        int i = Constraints.getMaxHeight-impl(j);
        return (i == Integer.MAX_VALUE || (iRound = Math.round(((float) i) * this.aspectRatio)) <= 0 || (z && !AspectRatioKt.m812isSatisfiedByNN6EwU(j, iRound, i))) ? IntSize.Companion.getZero-YbymL2g() : IntSize.constructor-impl((((long) iRound) << 32) | (((long) i) & 4294967295L));
    }

    /* JADX INFO: renamed from: tryMaxWidth-JN-0ABg, reason: not valid java name */
    private final long m815tryMaxWidthJN0ABg(long j, boolean z) {
        int iRound;
        int i = Constraints.getMaxWidth-impl(j);
        return (i == Integer.MAX_VALUE || (iRound = Math.round(((float) i) / this.aspectRatio)) <= 0 || (z && !AspectRatioKt.m812isSatisfiedByNN6EwU(j, i, iRound))) ? IntSize.Companion.getZero-YbymL2g() : IntSize.constructor-impl((((long) i) << 32) | (((long) iRound) & 4294967295L));
    }

    /* JADX INFO: renamed from: tryMinHeight-JN-0ABg, reason: not valid java name */
    private final long m816tryMinHeightJN0ABg(long j, boolean z) {
        int i = Constraints.getMinHeight-impl(j);
        int iRound = Math.round(i * this.aspectRatio);
        return (iRound <= 0 || (z && !AspectRatioKt.m812isSatisfiedByNN6EwU(j, iRound, i))) ? IntSize.Companion.getZero-YbymL2g() : IntSize.constructor-impl((((long) iRound) << 32) | (((long) i) & 4294967295L));
    }

    /* JADX INFO: renamed from: tryMinWidth-JN-0ABg, reason: not valid java name */
    private final long m817tryMinWidthJN0ABg(long j, boolean z) {
        int i = Constraints.getMinWidth-impl(j);
        int iRound = Math.round(i / this.aspectRatio);
        return (iRound <= 0 || (z && !AspectRatioKt.m812isSatisfiedByNN6EwU(j, i, iRound))) ? IntSize.Companion.getZero-YbymL2g() : IntSize.constructor-impl((((long) i) << 32) | (((long) iRound) & 4294967295L));
    }

    public final float getAspectRatio() {
        return this.aspectRatio;
    }

    public final boolean getMatchHeightConstraintsFirst() {
        return this.matchHeightConstraintsFirst;
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int maxIntrinsicHeight(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        return i != Integer.MAX_VALUE ? Math.round(i / this.aspectRatio) : intrinsicMeasurable.maxIntrinsicHeight(i);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int maxIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        return i != Integer.MAX_VALUE ? Math.round(i * this.aspectRatio) : intrinsicMeasurable.maxIntrinsicWidth(i);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    /* JADX INFO: renamed from: measure-3p2s80s */
    public MeasureResult mo131measure3p2s80s(MeasureScope measureScope, Measurable measurable, long j) {
        long jM813findSizeToXhtMw = m813findSizeToXhtMw(j);
        if (!IntSize.equals-impl0(jM813findSizeToXhtMw, IntSize.Companion.getZero-YbymL2g())) {
            j = Constraints.Companion.fixed-JhjzzOo((int) (jM813findSizeToXhtMw >> 32), (int) (jM813findSizeToXhtMw & 4294967295L));
        }
        final Placeable placeableMo6184measureBRTryo0 = measurable.mo6184measureBRTryo0(j);
        return MeasureScope.CC.layout$default(measureScope, placeableMo6184measureBRTryo0.getWidth(), placeableMo6184measureBRTryo0.getHeight(), null, new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.layout.AspectRatioNode$measure$1
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((Placeable.PlacementScope) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(Placeable.PlacementScope placementScope) {
                Placeable.PlacementScope.placeRelative$default(placementScope, placeableMo6184measureBRTryo0, 0, 0, 0.0f, 4, null);
            }
        }, 4, null);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int minIntrinsicHeight(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        return i != Integer.MAX_VALUE ? Math.round(i / this.aspectRatio) : intrinsicMeasurable.minIntrinsicHeight(i);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int minIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        return i != Integer.MAX_VALUE ? Math.round(i * this.aspectRatio) : intrinsicMeasurable.minIntrinsicWidth(i);
    }

    public final void setAspectRatio(float f) {
        this.aspectRatio = f;
    }

    public final void setMatchHeightConstraintsFirst(boolean z) {
        this.matchHeightConstraintsFirst = z;
    }
}
