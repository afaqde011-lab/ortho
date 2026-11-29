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
import androidx.compose.ui.unit.ConstraintsKt;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: Size.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0002\u0018\u00002\u00020\u00012\u00020\u0002B5\u0012\b\b\u0002\u0010\u0003\u001a\u00020\u0004\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0004\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0004\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0004\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0002\u0010\nJ\u001c\u0010\u001f\u001a\u00020 *\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020 H\u0016J\u001c\u0010%\u001a\u00020 *\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010&\u001a\u00020 H\u0016J&\u0010'\u001a\u00020(*\u00020)2\u0006\u0010\"\u001a\u00020*2\u0006\u0010+\u001a\u00020\u001bH\u0016ø\u0001\u0000¢\u0006\u0004\b,\u0010-J\u001c\u0010.\u001a\u00020 *\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020 H\u0016J\u001c\u0010/\u001a\u00020 *\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010&\u001a\u00020 H\u0016R\u001a\u0010\b\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\f\"\u0004\b\r\u0010\u000eR\"\u0010\u0007\u001a\u00020\u0004X\u0086\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0010\n\u0002\u0010\u0013\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\"\u0010\u0006\u001a\u00020\u0004X\u0086\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0010\n\u0002\u0010\u0013\u001a\u0004\b\u0014\u0010\u0010\"\u0004\b\u0015\u0010\u0012R\"\u0010\u0005\u001a\u00020\u0004X\u0086\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0010\n\u0002\u0010\u0013\u001a\u0004\b\u0016\u0010\u0010\"\u0004\b\u0017\u0010\u0012R\"\u0010\u0003\u001a\u00020\u0004X\u0086\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0010\n\u0002\u0010\u0013\u001a\u0004\b\u0018\u0010\u0010\"\u0004\b\u0019\u0010\u0012R\u001e\u0010\u001a\u001a\u00020\u001b*\u00020\u001c8BX\u0082\u0004ø\u0001\u0000ø\u0001\u0001¢\u0006\u0006\u001a\u0004\b\u001d\u0010\u001e\u0082\u0002\u000b\n\u0005\b¡\u001e0\u0001\n\u0002\b!¨\u00060"}, d2 = {"Landroidx/compose/foundation/layout/SizeNode;", "Landroidx/compose/ui/node/LayoutModifierNode;", "Landroidx/compose/ui/Modifier$Node;", "minWidth", "Landroidx/compose/ui/unit/Dp;", "minHeight", "maxWidth", "maxHeight", "enforceIncoming", "", "(FFFFZLkotlin/jvm/internal/DefaultConstructorMarker;)V", "getEnforceIncoming", "()Z", "setEnforceIncoming", "(Z)V", "getMaxHeight-D9Ej5fM", "()F", "setMaxHeight-0680j_4", "(F)V", "F", "getMaxWidth-D9Ej5fM", "setMaxWidth-0680j_4", "getMinHeight-D9Ej5fM", "setMinHeight-0680j_4", "getMinWidth-D9Ej5fM", "setMinWidth-0680j_4", "targetConstraints", "Landroidx/compose/ui/unit/Constraints;", "Landroidx/compose/ui/unit/Density;", "getTargetConstraints-OenEA2s", "(Landroidx/compose/ui/unit/Density;)J", "maxIntrinsicHeight", "", "Landroidx/compose/ui/layout/IntrinsicMeasureScope;", "measurable", "Landroidx/compose/ui/layout/IntrinsicMeasurable;", "width", "maxIntrinsicWidth", "height", "measure", "Landroidx/compose/ui/layout/MeasureResult;", "Landroidx/compose/ui/layout/MeasureScope;", "Landroidx/compose/ui/layout/Measurable;", "constraints", "measure-3p2s80s", "(Landroidx/compose/ui/layout/MeasureScope;Landroidx/compose/ui/layout/Measurable;J)Landroidx/compose/ui/layout/MeasureResult;", "minIntrinsicHeight", "minIntrinsicWidth", "foundation-layout_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
final class SizeNode extends Modifier.Node implements LayoutModifierNode {
    private boolean enforceIncoming;
    private float maxHeight;
    private float maxWidth;
    private float minHeight;
    private float minWidth;

    public /* synthetic */ SizeNode(float f, float f2, float f3, float f4, boolean z, DefaultConstructorMarker defaultConstructorMarker) {
        this(f, f2, f3, f4, z);
    }

    public /* synthetic */ SizeNode(float f, float f2, float f3, float f4, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? Dp.INSTANCE.m6842getUnspecifiedD9Ej5fM() : f, (i & 2) != 0 ? Dp.INSTANCE.m6842getUnspecifiedD9Ej5fM() : f2, (i & 4) != 0 ? Dp.INSTANCE.m6842getUnspecifiedD9Ej5fM() : f3, (i & 8) != 0 ? Dp.INSTANCE.m6842getUnspecifiedD9Ej5fM() : f4, z, null);
    }

    /* JADX INFO: renamed from: getMinWidth-D9Ej5fM, reason: not valid java name and from getter */
    public final float getMinWidth() {
        return this.minWidth;
    }

    /* JADX INFO: renamed from: setMinWidth-0680j_4, reason: not valid java name */
    public final void m826setMinWidth0680j_4(float f) {
        this.minWidth = f;
    }

    /* JADX INFO: renamed from: getMinHeight-D9Ej5fM, reason: not valid java name and from getter */
    public final float getMinHeight() {
        return this.minHeight;
    }

    /* JADX INFO: renamed from: setMinHeight-0680j_4, reason: not valid java name */
    public final void m825setMinHeight0680j_4(float f) {
        this.minHeight = f;
    }

    /* JADX INFO: renamed from: getMaxWidth-D9Ej5fM, reason: not valid java name and from getter */
    public final float getMaxWidth() {
        return this.maxWidth;
    }

    /* JADX INFO: renamed from: setMaxWidth-0680j_4, reason: not valid java name */
    public final void m824setMaxWidth0680j_4(float f) {
        this.maxWidth = f;
    }

    /* JADX INFO: renamed from: getMaxHeight-D9Ej5fM, reason: not valid java name and from getter */
    public final float getMaxHeight() {
        return this.maxHeight;
    }

    /* JADX INFO: renamed from: setMaxHeight-0680j_4, reason: not valid java name */
    public final void m823setMaxHeight0680j_4(float f) {
        this.maxHeight = f;
    }

    public final boolean getEnforceIncoming() {
        return this.enforceIncoming;
    }

    public final void setEnforceIncoming(boolean z) {
        this.enforceIncoming = z;
    }

    private SizeNode(float f, float f2, float f3, float f4, boolean z) {
        this.minWidth = f;
        this.minHeight = f2;
        this.maxWidth = f3;
        this.maxHeight = f4;
        this.enforceIncoming = z;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0041  */
    /* JADX INFO: renamed from: getTargetConstraints-OenEA2s, reason: not valid java name */
    private final long m818getTargetConstraintsOenEA2s(Density density) {
        int iMo402roundToPx0680j_4;
        int iMo402roundToPx0680j_5;
        int iMo402roundToPx0680j_6;
        int i = 0;
        if (Float.isNaN(this.maxWidth)) {
            iMo402roundToPx0680j_4 = Integer.MAX_VALUE;
        } else {
            iMo402roundToPx0680j_4 = density.mo402roundToPx0680j_4(this.maxWidth);
            if (iMo402roundToPx0680j_4 < 0) {
                iMo402roundToPx0680j_4 = 0;
            }
        }
        if (Float.isNaN(this.maxHeight)) {
            iMo402roundToPx0680j_5 = Integer.MAX_VALUE;
        } else {
            iMo402roundToPx0680j_5 = density.mo402roundToPx0680j_4(this.maxHeight);
            if (iMo402roundToPx0680j_5 < 0) {
                iMo402roundToPx0680j_5 = 0;
            }
        }
        if (Float.isNaN(this.minWidth)) {
            iMo402roundToPx0680j_6 = 0;
        } else {
            iMo402roundToPx0680j_6 = density.mo402roundToPx0680j_4(this.minWidth);
            if (iMo402roundToPx0680j_6 < 0) {
                iMo402roundToPx0680j_6 = 0;
            }
            if (iMo402roundToPx0680j_6 > iMo402roundToPx0680j_4) {
                iMo402roundToPx0680j_6 = iMo402roundToPx0680j_4;
            }
            if (iMo402roundToPx0680j_6 == Integer.MAX_VALUE) {
                iMo402roundToPx0680j_6 = 0;
            }
        }
        if (!Float.isNaN(this.minHeight)) {
            int iMo402roundToPx0680j_7 = density.mo402roundToPx0680j_4(this.minHeight);
            if (iMo402roundToPx0680j_7 < 0) {
                iMo402roundToPx0680j_7 = 0;
            }
            if (iMo402roundToPx0680j_7 > iMo402roundToPx0680j_5) {
                iMo402roundToPx0680j_7 = iMo402roundToPx0680j_5;
            }
            if (iMo402roundToPx0680j_7 != Integer.MAX_VALUE) {
                i = iMo402roundToPx0680j_7;
            }
        }
        return ConstraintsKt.Constraints(iMo402roundToPx0680j_6, iMo402roundToPx0680j_4, i, iMo402roundToPx0680j_5);
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    /* JADX INFO: renamed from: measure-3p2s80s */
    public MeasureResult mo87measure3p2s80s(MeasureScope measureScope, Measurable measurable, long j) {
        int iM6767getMinWidthimpl;
        int iM6765getMaxWidthimpl;
        int iM6766getMinHeightimpl;
        int iM6764getMaxHeightimpl;
        long jConstraints;
        long jM818getTargetConstraintsOenEA2s = m818getTargetConstraintsOenEA2s(measureScope);
        if (this.enforceIncoming) {
            jConstraints = ConstraintsKt.m6780constrainN9IONVI(j, jM818getTargetConstraintsOenEA2s);
        } else {
            if (!Float.isNaN(this.minWidth)) {
                iM6767getMinWidthimpl = Constraints.m6767getMinWidthimpl(jM818getTargetConstraintsOenEA2s);
            } else {
                iM6767getMinWidthimpl = Constraints.m6767getMinWidthimpl(j);
                int iM6765getMaxWidthimpl2 = Constraints.m6765getMaxWidthimpl(jM818getTargetConstraintsOenEA2s);
                if (iM6767getMinWidthimpl > iM6765getMaxWidthimpl2) {
                    iM6767getMinWidthimpl = iM6765getMaxWidthimpl2;
                }
            }
            if (!Float.isNaN(this.maxWidth)) {
                iM6765getMaxWidthimpl = Constraints.m6765getMaxWidthimpl(jM818getTargetConstraintsOenEA2s);
            } else {
                iM6765getMaxWidthimpl = Constraints.m6765getMaxWidthimpl(j);
                int iM6767getMinWidthimpl2 = Constraints.m6767getMinWidthimpl(jM818getTargetConstraintsOenEA2s);
                if (iM6765getMaxWidthimpl < iM6767getMinWidthimpl2) {
                    iM6765getMaxWidthimpl = iM6767getMinWidthimpl2;
                }
            }
            if (!Float.isNaN(this.minHeight)) {
                iM6766getMinHeightimpl = Constraints.m6766getMinHeightimpl(jM818getTargetConstraintsOenEA2s);
            } else {
                iM6766getMinHeightimpl = Constraints.m6766getMinHeightimpl(j);
                int iM6764getMaxHeightimpl2 = Constraints.m6764getMaxHeightimpl(jM818getTargetConstraintsOenEA2s);
                if (iM6766getMinHeightimpl > iM6764getMaxHeightimpl2) {
                    iM6766getMinHeightimpl = iM6764getMaxHeightimpl2;
                }
            }
            if (!Float.isNaN(this.maxHeight)) {
                iM6764getMaxHeightimpl = Constraints.m6764getMaxHeightimpl(jM818getTargetConstraintsOenEA2s);
            } else {
                iM6764getMaxHeightimpl = Constraints.m6764getMaxHeightimpl(j);
                int iM6766getMinHeightimpl2 = Constraints.m6766getMinHeightimpl(jM818getTargetConstraintsOenEA2s);
                if (iM6764getMaxHeightimpl < iM6766getMinHeightimpl2) {
                    iM6764getMaxHeightimpl = iM6766getMinHeightimpl2;
                }
            }
            jConstraints = ConstraintsKt.Constraints(iM6767getMinWidthimpl, iM6765getMaxWidthimpl, iM6766getMinHeightimpl, iM6764getMaxHeightimpl);
        }
        final Placeable placeableMo5528measureBRTryo0 = measurable.mo5528measureBRTryo0(jConstraints);
        return MeasureScope.CC.layout$default(measureScope, placeableMo5528measureBRTryo0.getWidth(), placeableMo5528measureBRTryo0.getHeight(), null, new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.layout.SizeNode$measure$1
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
        long jM818getTargetConstraintsOenEA2s = m818getTargetConstraintsOenEA2s(intrinsicMeasureScope);
        if (Constraints.m6763getHasFixedWidthimpl(jM818getTargetConstraintsOenEA2s)) {
            return Constraints.m6765getMaxWidthimpl(jM818getTargetConstraintsOenEA2s);
        }
        if (!this.enforceIncoming) {
            i = ConstraintsKt.m6781constrainHeightK40F9xA(jM818getTargetConstraintsOenEA2s, i);
        }
        return ConstraintsKt.m6782constrainWidthK40F9xA(jM818getTargetConstraintsOenEA2s, intrinsicMeasurable.minIntrinsicWidth(i));
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int minIntrinsicHeight(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        long jM818getTargetConstraintsOenEA2s = m818getTargetConstraintsOenEA2s(intrinsicMeasureScope);
        if (Constraints.m6762getHasFixedHeightimpl(jM818getTargetConstraintsOenEA2s)) {
            return Constraints.m6764getMaxHeightimpl(jM818getTargetConstraintsOenEA2s);
        }
        if (!this.enforceIncoming) {
            i = ConstraintsKt.m6782constrainWidthK40F9xA(jM818getTargetConstraintsOenEA2s, i);
        }
        return ConstraintsKt.m6781constrainHeightK40F9xA(jM818getTargetConstraintsOenEA2s, intrinsicMeasurable.minIntrinsicHeight(i));
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int maxIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        long jM818getTargetConstraintsOenEA2s = m818getTargetConstraintsOenEA2s(intrinsicMeasureScope);
        if (Constraints.m6763getHasFixedWidthimpl(jM818getTargetConstraintsOenEA2s)) {
            return Constraints.m6765getMaxWidthimpl(jM818getTargetConstraintsOenEA2s);
        }
        if (!this.enforceIncoming) {
            i = ConstraintsKt.m6781constrainHeightK40F9xA(jM818getTargetConstraintsOenEA2s, i);
        }
        return ConstraintsKt.m6782constrainWidthK40F9xA(jM818getTargetConstraintsOenEA2s, intrinsicMeasurable.maxIntrinsicWidth(i));
    }

    @Override // androidx.compose.ui.node.LayoutModifierNode
    public int maxIntrinsicHeight(IntrinsicMeasureScope intrinsicMeasureScope, IntrinsicMeasurable intrinsicMeasurable, int i) {
        long jM818getTargetConstraintsOenEA2s = m818getTargetConstraintsOenEA2s(intrinsicMeasureScope);
        if (Constraints.m6762getHasFixedHeightimpl(jM818getTargetConstraintsOenEA2s)) {
            return Constraints.m6764getMaxHeightimpl(jM818getTargetConstraintsOenEA2s);
        }
        if (!this.enforceIncoming) {
            i = ConstraintsKt.m6782constrainWidthK40F9xA(jM818getTargetConstraintsOenEA2s, i);
        }
        return ConstraintsKt.m6781constrainHeightK40F9xA(jM818getTargetConstraintsOenEA2s, intrinsicMeasurable.maxIntrinsicHeight(i));
    }
}
