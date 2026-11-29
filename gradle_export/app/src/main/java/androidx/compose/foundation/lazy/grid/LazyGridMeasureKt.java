package androidx.compose.foundation.lazy.grid;

import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.internal.InlineClassHelperKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.lazy.layout.LazyLayoutItemAnimator;
import androidx.compose.foundation.lazy.layout.LazyLayoutMeasuredItemKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutStickyItemsKt;
import androidx.compose.foundation.lazy.layout.ObservableScopeInvalidator;
import androidx.compose.foundation.lazy.layout.StickyItemsPlacement;
import androidx.compose.runtime.MutableState;
import androidx.compose.ui.graphics.GraphicsContext;
import androidx.compose.ui.layout.MeasureResult;
import androidx.compose.ui.layout.Placeable;
import androidx.compose.ui.unit.Constraints;
import androidx.compose.ui.unit.ConstraintsKt;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.IntSize;
import androidx.compose.ui.unit.LayoutDirection;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Unit;
import kotlin.collections.ArrayDeque;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import kotlin.math.MathKt;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: LazyGridMeasure.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000´\u0001\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0011\n\u0002\b\u0002\u001aA\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00040\u00012\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b0\nH\u0082\b\u001a\u008c\u0001\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u00020\r2\f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\u00012\f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u000b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u000b2\u0006\u0010\u001d\u001a\u00020\u001eH\u0002\u001aF\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u000f0\u00012\u0006\u0010 \u001a\u00020\u00042\u0006\u0010!\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\"\u001a\u00020\u000b2\f\u0010#\u001a\b\u0012\u0004\u0012\u00020\u000f0\u00012\b\u0010$\u001a\u0004\u0018\u00010%H\u0002\u001aÜ\u0002\u0010&\u001a\u00020'2\u0006\u0010!\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010(\u001a\u00020\u00042\u0006\u0010)\u001a\u00020\u00042\u0006\u0010*\u001a\u00020\u00042\u0006\u0010+\u001a\u00020\u00042\u0006\u0010,\u001a\u00020\u00042\u0006\u0010-\u001a\u00020\u00042\u0006\u0010.\u001a\u00020/2\u0006\u00100\u001a\u0002012\u0006\u0010\u0017\u001a\u00020\u000b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u000b2\u0006\u0010\u001d\u001a\u00020\u001e2\f\u00102\u001a\b\u0012\u0004\u0012\u00020\u0002032\u0006\u00104\u001a\u00020\u00042\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00040\u00012\u0006\u00105\u001a\u00020\u000b2\u0006\u0010\"\u001a\u00020\u000b2\b\u00106\u001a\u0004\u0018\u00010%2\u0006\u00107\u001a\u0002082\u0006\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020<23\u0010=\u001a/\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b>\u0012\b\b?\u0012\u0004\b\b(@\u0012\u0016\u0012\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u0002010A0\u00010\n2\b\u0010B\u001a\u0004\u0018\u00010C2/\u0010D\u001a+\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0015\u0012\u0013\u0012\u0004\u0012\u00020F\u0012\u0004\u0012\u00020G0\n¢\u0006\u0002\bH\u0012\u0004\u0012\u00020I0EH\u0000ø\u0001\u0000¢\u0006\u0004\bJ\u0010K\u001a+\u0010L\u001a\u00020G\"\u0004\b\u0000\u0010M*\b\u0012\u0004\u0012\u0002HM0\r2\f\u0010N\u001a\b\u0012\u0004\u0012\u0002HM0OH\u0002¢\u0006\u0002\u0010P\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006Q"}, d2 = {"calculateExtraItems", "", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredItem;", "pinnedItems", "", "measuredItemProvider", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredItemProvider;", "measuredLineProvider", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredLineProvider;", "filter", "Lkotlin/Function1;", "", "calculateItemsOffsets", "", "lines", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredLine;", "itemsBefore", "itemsAfter", "layoutWidth", "layoutHeight", "finalMainAxisOffset", "maxOffset", "firstLineScrollOffset", "isVertical", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "reverseLayout", "density", "Landroidx/compose/ui/unit/Density;", "linesRetainedForLookahead", "lastVisibleItemIndex", "itemsCount", "isLookingAhead", "visibleLines", "lastApproachLayoutInfo", "Landroidx/compose/foundation/lazy/grid/LazyGridLayoutInfo;", "measureLazyGrid", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasureResult;", "mainAxisAvailableSize", "beforeContentPadding", "afterContentPadding", "spaceBetweenLines", "firstVisibleLineIndex", "firstVisibleLineScrollOffset", "scrollToBeConsumed", "", "constraints", "Landroidx/compose/ui/unit/Constraints;", "itemAnimator", "Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;", "slotsPerLine", "isInLookaheadScope", "approachLayoutInfo", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "placementScopeInvalidator", "Landroidx/compose/foundation/lazy/layout/ObservableScopeInvalidator;", "graphicsContext", "Landroidx/compose/ui/graphics/GraphicsContext;", "prefetchInfoRetriever", "Lkotlin/ParameterName;", "name", "line", "Lkotlin/Pair;", "stickyItemsScrollBehavior", "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;", "layout", "Lkotlin/Function3;", "Landroidx/compose/ui/layout/Placeable$PlacementScope;", "", "Lkotlin/ExtensionFunctionType;", "Landroidx/compose/ui/layout/MeasureResult;", "measureLazyGrid-GyuLg2I", "(ILandroidx/compose/foundation/lazy/grid/LazyGridMeasuredLineProvider;Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredItemProvider;IIIIIIFJZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;ZLandroidx/compose/ui/unit/Density;Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;ILjava/util/List;ZZLandroidx/compose/foundation/lazy/grid/LazyGridLayoutInfo;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/graphics/GraphicsContext;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Lkotlin/jvm/functions/Function3;)Landroidx/compose/foundation/lazy/grid/LazyGridMeasureResult;", "addAllFromArray", "T", "arr", "", "(Ljava/util/List;[Ljava/lang/Object;)V", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class LazyGridMeasureKt {
    private static final int calculateItemsOffsets$reverseAware(int i, boolean z, int i2) {
        return !z ? i : (i2 - i) - 1;
    }

    /* JADX WARN: Code duplicated, block: B:103:0x0224  */
    /* JADX WARN: Code duplicated, block: B:106:0x0236  */
    /* JADX WARN: Code duplicated, block: B:114:0x027c  */
    /* JADX WARN: Code duplicated, block: B:118:0x02a4  */
    /* JADX WARN: Code duplicated, block: B:121:0x02ca  */
    /* JADX WARN: Code duplicated, block: B:138:0x0341  */
    /* JADX WARN: Code duplicated, block: B:142:0x035b  */
    /* JADX WARN: Code duplicated, block: B:148:0x036b  */
    /* JADX WARN: Code duplicated, block: B:150:0x0376  */
    /* JADX WARN: Code duplicated, block: B:152:0x0382 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:157:0x0398  */
    /* JADX WARN: Code duplicated, block: B:158:0x039d  */
    /* JADX WARN: Code duplicated, block: B:161:0x03a4  */
    /* JADX WARN: Code duplicated, block: B:162:0x03a9  */
    /* JADX WARN: Code duplicated, block: B:165:0x03b4  */
    /* JADX WARN: Code duplicated, block: B:166:0x03b7  */
    /* JADX WARN: Code duplicated, block: B:169:0x0408  */
    /* JADX WARN: Code duplicated, block: B:171:0x0418 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:172:0x041a  */
    /* JADX WARN: Code duplicated, block: B:173:0x041c  */
    /* JADX WARN: Code duplicated, block: B:176:0x0437  */
    /* JADX WARN: Code duplicated, block: B:177:0x0439  */
    /* JADX WARN: Code duplicated, block: B:179:0x043c  */
    /* JADX WARN: Code duplicated, block: B:181:0x0446 A[LOOP:8: B:180:0x0444->B:181:0x0446, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:190:0x0495  */
    /* JADX WARN: Code duplicated, block: B:191:0x0498  */
    /* JADX WARN: Code duplicated, block: B:220:0x0366 A[ADDED_TO_REGION, EDGE_INSN: B:220:0x0366->B:147:0x0366 BREAK  A[LOOP:9: B:149:0x0374->B:155:0x038a], REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:88:0x01e0  */
    /* JADX WARN: Code duplicated, block: B:89:0x01e3  */
    /* JADX WARN: Code duplicated, block: B:91:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:94:0x0200  */
    /* JADX WARN: Code duplicated, block: B:95:0x0205  */
    /* JADX INFO: renamed from: measureLazyGrid-GyuLg2I, reason: not valid java name */
    public static final LazyGridMeasureResult m906measureLazyGridGyuLg2I(int i, final LazyGridMeasuredLineProvider lazyGridMeasuredLineProvider, final LazyGridMeasuredItemProvider lazyGridMeasuredItemProvider, int i2, int i3, int i4, int i5, int i6, int i7, float f, long j, boolean z, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, boolean z2, Density density, LazyLayoutItemAnimator<LazyGridMeasuredItem> lazyLayoutItemAnimator, int i8, List<Integer> list, boolean z3, final boolean z4, LazyGridLayoutInfo lazyGridLayoutInfo, CoroutineScope coroutineScope, final MutableState<Unit> mutableState, GraphicsContext graphicsContext, Function1<? super Integer, ? extends List<Pair<Integer, Constraints>>> function1, StickyItemsPlacement stickyItemsPlacement, Function3<? super Integer, ? super Integer, ? super Function1<? super Placeable.PlacementScope, Unit>, ? extends MeasureResult> function3) {
        int i9;
        int i10;
        int i11;
        float f2;
        float f3;
        float f4;
        boolean z5;
        LazyGridMeasuredItem lazyGridMeasuredItem;
        int index;
        LazyGridMeasuredLine lazyGridMeasuredLine;
        int index2;
        int size;
        ArrayList arrayListEmptyList;
        List listEmptyList;
        int i12;
        ArrayDeque arrayDeque;
        int i13;
        ArrayDeque arrayDeque2;
        List<LazyGridMeasuredLine> listLinesRetainedForLookahead;
        int i14;
        int i15;
        LazyGridMeasuredLineProvider lazyGridMeasuredLineProvider2;
        int size2;
        int i16;
        int i17;
        int size3;
        int i18;
        int iM6782constrainWidthK40F9xA;
        int iM6764getMaxHeightimpl;
        int iM6781constrainHeightK40F9xA;
        List listPlus;
        final List<LazyGridMeasuredItem> listCalculateItemsOffsets;
        int iM6782constrainWidthK40F9xA2;
        Orientation orientation;
        long jM930getMinSizeToFitDisappearingItemsYbymL2g;
        int i19;
        int i20;
        int size4;
        int i21;
        int iIntValue;
        int i22;
        int i23;
        int i24;
        int iIntValue2;
        int i25;
        int i26;
        LazyGridMeasuredItem[] items;
        LazyGridMeasuredItem lazyGridMeasuredItem2;
        int i27;
        boolean z6 = true;
        if (!(i3 >= 0)) {
            InlineClassHelperKt.throwIllegalArgumentException("negative beforeContentPadding");
        }
        if (!(i4 >= 0)) {
            InlineClassHelperKt.throwIllegalArgumentException("negative afterContentPadding");
        }
        if (i <= 0) {
            int iM6767getMinWidthimpl = Constraints.m6767getMinWidthimpl(j);
            int iM6766getMinHeightimpl = Constraints.m6766getMinHeightimpl(j);
            lazyLayoutItemAnimator.onMeasured(0, iM6767getMinWidthimpl, iM6766getMinHeightimpl, new ArrayList(), lazyGridMeasuredItemProvider.getKeyIndexMap(), lazyGridMeasuredItemProvider, z, z4, i8, z3, 0, 0, coroutineScope, graphicsContext);
            if (!z4) {
                long jM930getMinSizeToFitDisappearingItemsYbymL2g2 = lazyLayoutItemAnimator.m930getMinSizeToFitDisappearingItemsYbymL2g();
                if (!IntSize.m6995equalsimpl0(jM930getMinSizeToFitDisappearingItemsYbymL2g2, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                    iM6767getMinWidthimpl = ConstraintsKt.m6782constrainWidthK40F9xA(j, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g2 >> 32));
                    iM6766getMinHeightimpl = ConstraintsKt.m6781constrainHeightK40F9xA(j, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g2 & 4294967295L));
                }
            }
            return new LazyGridMeasureResult(null, 0, false, 0.0f, function3.invoke(Integer.valueOf(iM6767getMinWidthimpl), Integer.valueOf(iM6766getMinHeightimpl), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$3
                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(Placeable.PlacementScope placementScope) {
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                    invoke2(placementScope);
                    return Unit.INSTANCE;
                }
            }), 0.0f, false, coroutineScope, density, i8, function1, CollectionsKt.emptyList(), -i3, i2 + i4, 0, z2, z ? Orientation.Vertical : Orientation.Horizontal, i4, i5);
        }
        int iRound = Math.round(f);
        int i28 = i7 - iRound;
        if (i6 == 0 && i28 < 0) {
            iRound += i28;
            i28 = 0;
        }
        ArrayDeque arrayDeque3 = new ArrayDeque();
        int i29 = -i3;
        int i30 = (i5 < 0 ? i5 : 0) + i29;
        int mainAxisSizeWithSpacings = i28 + i30;
        int i31 = i6;
        while (mainAxisSizeWithSpacings < 0 && i31 > 0) {
            i31--;
            LazyGridMeasuredLine andMeasure = lazyGridMeasuredLineProvider.getAndMeasure(i31);
            arrayDeque3.add(0, andMeasure);
            mainAxisSizeWithSpacings += andMeasure.getMainAxisSizeWithSpacings();
        }
        if (mainAxisSizeWithSpacings < i30) {
            iRound -= i30 - mainAxisSizeWithSpacings;
            mainAxisSizeWithSpacings = i30;
        }
        int mainAxisSizeWithSpacings2 = mainAxisSizeWithSpacings - i30;
        int i32 = i2 + i4;
        int iCoerceAtLeast = RangesKt.coerceAtLeast(i32, 0);
        int mainAxisSizeWithSpacings3 = -mainAxisSizeWithSpacings2;
        int i33 = i31;
        int i34 = i33;
        int i35 = i29;
        int i36 = 0;
        boolean z7 = false;
        while (i36 < arrayDeque3.size()) {
            if (mainAxisSizeWithSpacings3 >= iCoerceAtLeast) {
                arrayDeque3.remove(i36);
                z7 = true;
            } else {
                i34++;
                mainAxisSizeWithSpacings3 += ((LazyGridMeasuredLine) arrayDeque3.get(i36)).getMainAxisSizeWithSpacings();
                i36++;
            }
        }
        int i37 = i33;
        boolean z8 = z7;
        int i38 = i34;
        while (i38 < i && (mainAxisSizeWithSpacings3 < iCoerceAtLeast || mainAxisSizeWithSpacings3 <= 0 || arrayDeque3.isEmpty())) {
            int i39 = iCoerceAtLeast;
            LazyGridMeasuredLine andMeasure2 = lazyGridMeasuredLineProvider.getAndMeasure(i38);
            if (andMeasure2.isEmpty()) {
                break;
            }
            mainAxisSizeWithSpacings3 += andMeasure2.getMainAxisSizeWithSpacings();
            if (mainAxisSizeWithSpacings3 <= i30) {
                i27 = i38;
                if (((LazyGridMeasuredItem) ArraysKt.last(andMeasure2.getItems())).getIndex() != i - 1) {
                    mainAxisSizeWithSpacings2 -= andMeasure2.getMainAxisSizeWithSpacings();
                    i37 = i27 + 1;
                    z8 = true;
                }
                i38 = i27 + 1;
                iCoerceAtLeast = i39;
            } else {
                i27 = i38;
            }
            arrayDeque3.add(andMeasure2);
            i37 = i37;
            i38 = i27 + 1;
            iCoerceAtLeast = i39;
        }
        int i40 = i37;
        if (mainAxisSizeWithSpacings3 < i2) {
            int i41 = i2 - mainAxisSizeWithSpacings3;
            mainAxisSizeWithSpacings2 -= i41;
            mainAxisSizeWithSpacings3 += i41;
            int i42 = i40;
            while (mainAxisSizeWithSpacings2 < i3 && i42 > 0) {
                i42--;
                LazyGridMeasuredLine andMeasure3 = lazyGridMeasuredLineProvider.getAndMeasure(i42);
                arrayDeque3.add(0, andMeasure3);
                mainAxisSizeWithSpacings2 += andMeasure3.getMainAxisSizeWithSpacings();
            }
            i9 = i41 + iRound;
            if (mainAxisSizeWithSpacings2 < 0) {
                i9 += mainAxisSizeWithSpacings2;
                i10 = mainAxisSizeWithSpacings3 + mainAxisSizeWithSpacings2;
                i11 = 0;
            }
            if (MathKt.getSign(Math.round(f)) == MathKt.getSign(i9) || Math.abs(Math.round(f)) < Math.abs(i9)) {
                f2 = f;
            } else {
                f2 = i9;
            }
            f3 = f - f2;
            f4 = 0.0f;
            if (z4 && i9 > iRound && f3 <= 0.0f) {
                f4 = (i9 - iRound) + f3;
            }
            float f5 = f4;
            if (i11 >= 0) {
                z5 = true;
            } else {
                z5 = false;
            }
            if (!z5) {
                InlineClassHelperKt.throwIllegalArgumentException("negative initial offset");
            }
            int i43 = -i11;
            LazyGridMeasuredLine lazyGridMeasuredLine2 = (LazyGridMeasuredLine) arrayDeque3.first();
            lazyGridMeasuredItem = (LazyGridMeasuredItem) ArraysKt.firstOrNull(lazyGridMeasuredLine2.getItems());
            if (lazyGridMeasuredItem != null) {
                index = lazyGridMeasuredItem.getIndex();
            } else {
                index = 0;
            }
            lazyGridMeasuredLine = (LazyGridMeasuredLine) arrayDeque3.lastOrNull();
            if (lazyGridMeasuredLine != null || (items = lazyGridMeasuredLine.getItems()) == null || (lazyGridMeasuredItem2 = (LazyGridMeasuredItem) ArraysKt.lastOrNull(items)) == null) {
                index2 = 0;
            } else {
                index2 = lazyGridMeasuredItem2.getIndex();
            }
            List<Integer> list2 = list;
            size = list2.size();
            arrayListEmptyList = null;
            listEmptyList = null;
            i12 = 0;
            while (i12 < size) {
                int i44 = index2;
                iIntValue2 = list.get(i12).intValue();
                if (iIntValue2 >= 0 || iIntValue2 >= index) {
                    i25 = i10;
                    i26 = i32;
                } else {
                    int iSpanOf = lazyGridMeasuredLineProvider.spanOf(iIntValue2);
                    i26 = i32;
                    i25 = i10;
                    LazyGridMeasuredItem lazyGridMeasuredItemMo878getAndMeasurehBUhpc = lazyGridMeasuredItemProvider.mo878getAndMeasurehBUhpc(iIntValue2, 0, iSpanOf, lazyGridMeasuredLineProvider.m910childConstraintsJhjzzOo$foundation_release(0, iSpanOf));
                    ArrayList arrayList = listEmptyList == null ? new ArrayList() : listEmptyList;
                    arrayList.add(lazyGridMeasuredItemMo878getAndMeasurehBUhpc);
                    listEmptyList = arrayList;
                }
                i12++;
                i35 = i35;
                arrayDeque3 = arrayDeque3;
                i10 = i25;
                f2 = f2;
                size = size;
                i32 = i26;
                index2 = i44;
            }
            int i45 = index2;
            float f6 = f2;
            arrayDeque = arrayDeque3;
            i13 = i10;
            int i46 = i32;
            int i47 = i35;
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            arrayDeque2 = arrayDeque;
            int i48 = index;
            listLinesRetainedForLookahead = linesRetainedForLookahead(i45, i, lazyGridMeasuredLineProvider, z4, arrayDeque2, lazyGridLayoutInfo);
            i14 = i45;
            i15 = i;
            lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
            size2 = list2.size();
            i16 = 0;
            while (i16 < size2) {
                iIntValue = list.get(i16).intValue();
                i22 = i14;
                if (i22 + 1 <= iIntValue || iIntValue >= i15) {
                    i23 = size2;
                    i24 = i16;
                } else {
                    if (z4) {
                        int size5 = listLinesRetainedForLookahead.size();
                        int i49 = 0;
                        while (true) {
                            if (i49 < size5) {
                                int i50 = i49;
                                LazyGridMeasuredItem[] items2 = listLinesRetainedForLookahead.get(i49).getItems();
                                int i51 = size5;
                                int length = items2.length;
                                int i52 = 0;
                                while (true) {
                                    if (i52 < length) {
                                        int i53 = i52;
                                        if (items2[i52].getIndex() == iIntValue) {
                                            i23 = size2;
                                            i24 = i16;
                                        } else {
                                            i52 = i53 + 1;
                                        }
                                    } else {
                                        i49 = i50 + 1;
                                        size5 = i51;
                                    }
                                }
                            }
                        }
                    }
                    int i54 = size2;
                    int iSpanOf2 = lazyGridMeasuredLineProvider2.spanOf(iIntValue);
                    i24 = i16;
                    i23 = i54;
                    LazyGridMeasuredItem lazyGridMeasuredItemMo878getAndMeasurehBUhpc2 = lazyGridMeasuredItemProvider.mo878getAndMeasurehBUhpc(iIntValue, 0, iSpanOf2, lazyGridMeasuredLineProvider2.m910childConstraintsJhjzzOo$foundation_release(0, iSpanOf2));
                    if (arrayListEmptyList == null) {
                        arrayListEmptyList = new ArrayList();
                    }
                    List list3 = arrayListEmptyList;
                    list3.add(lazyGridMeasuredItemMo878getAndMeasurehBUhpc2);
                    arrayListEmptyList = list3;
                }
                i16 = i24 + 1;
                i15 = i;
                lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
                size2 = i23;
                i14 = i22;
            }
            i17 = i14;
            if (arrayListEmptyList == null) {
                arrayListEmptyList = CollectionsKt.emptyList();
            }
            List list4 = arrayListEmptyList;
            if (i3 <= 0 || i5 < 0) {
                size3 = arrayDeque.size();
                i18 = 0;
                while (i18 < size3) {
                    int mainAxisSizeWithSpacings4 = ((LazyGridMeasuredLine) arrayDeque.get(i18)).getMainAxisSizeWithSpacings();
                    if (i11 != 0 || mainAxisSizeWithSpacings4 > i11 || i18 == CollectionsKt.getLastIndex(arrayDeque2)) {
                        break;
                    }
                    i11 -= mainAxisSizeWithSpacings4;
                    i18++;
                    lazyGridMeasuredLine2 = (LazyGridMeasuredLine) arrayDeque.get(i18);
                }
            }
            int i55 = i11;
            LazyGridMeasuredLine lazyGridMeasuredLine3 = lazyGridMeasuredLine2;
            if (z) {
                iM6782constrainWidthK40F9xA = Constraints.m6765getMaxWidthimpl(j);
            } else {
                iM6782constrainWidthK40F9xA = ConstraintsKt.m6782constrainWidthK40F9xA(j, i13);
            }
            int i56 = iM6782constrainWidthK40F9xA;
            if (z) {
                iM6764getMaxHeightimpl = ConstraintsKt.m6781constrainHeightK40F9xA(j, i13);
            } else {
                iM6764getMaxHeightimpl = Constraints.m6764getMaxHeightimpl(j);
            }
            iM6781constrainHeightK40F9xA = iM6764getMaxHeightimpl;
            if (listLinesRetainedForLookahead.isEmpty()) {
                listPlus = arrayDeque2;
            } else {
                listPlus = CollectionsKt.plus((Collection) arrayDeque, (Iterable) listLinesRetainedForLookahead);
            }
            listCalculateItemsOffsets = calculateItemsOffsets(listPlus, listEmptyList, list4, i56, iM6781constrainHeightK40F9xA, i13, i2, i43, z, vertical, horizontal, z2, density);
            lazyLayoutItemAnimator.onMeasured((int) f6, i56, iM6781constrainHeightK40F9xA, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getKeyIndexMap(), lazyGridMeasuredItemProvider, z, z4, i8, z3, i55, i13, coroutineScope, graphicsContext);
            iM6782constrainWidthK40F9xA2 = i56;
            if (!z4) {
                jM930getMinSizeToFitDisappearingItemsYbymL2g = lazyLayoutItemAnimator.m930getMinSizeToFitDisappearingItemsYbymL2g();
                if (!IntSize.m6995equalsimpl0(jM930getMinSizeToFitDisappearingItemsYbymL2g, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                    if (z) {
                        i19 = iM6781constrainHeightK40F9xA;
                    } else {
                        i19 = iM6782constrainWidthK40F9xA2;
                    }
                    iM6782constrainWidthK40F9xA2 = ConstraintsKt.m6782constrainWidthK40F9xA(j, Math.max(iM6782constrainWidthK40F9xA2, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g >> 32)));
                    iM6781constrainHeightK40F9xA = ConstraintsKt.m6781constrainHeightK40F9xA(j, Math.max(iM6781constrainHeightK40F9xA, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g & 4294967295L)));
                    if (z) {
                        i20 = iM6781constrainHeightK40F9xA;
                    } else {
                        i20 = iM6782constrainWidthK40F9xA2;
                    }
                    if (i20 != i19) {
                        size4 = listCalculateItemsOffsets.size();
                        for (i21 = 0; i21 < size4; i21++) {
                            listCalculateItemsOffsets.get(i21).updateMainAxisLayoutSize(i20);
                        }
                    }
                }
            }
            int i57 = iM6782constrainWidthK40F9xA2;
            int i58 = iM6781constrainHeightK40F9xA;
            final List listApplyStickyItems = LazyLayoutStickyItemsKt.applyStickyItems(stickyItemsPlacement, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getHeaderIndices(), i3, i4, i57, i58, new Function1<Integer, LazyGridMeasuredItem>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$stickingItems$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ LazyGridMeasuredItem invoke(Integer num) {
                    return invoke(num.intValue());
                }

                public final LazyGridMeasuredItem invoke(int i59) {
                    int iSpanOf3 = lazyGridMeasuredLineProvider.spanOf(i59);
                    return lazyGridMeasuredItemProvider.mo878getAndMeasurehBUhpc(i59, 0, iSpanOf3, lazyGridMeasuredLineProvider.m910childConstraintsJhjzzOo$foundation_release(0, iSpanOf3));
                }
            });
            if (i17 == i - 1 && i13 <= i2) {
                z6 = false;
            }
            MeasureResult measureResultInvoke = function3.invoke(Integer.valueOf(i57), Integer.valueOf(i58), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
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
                    final List<LazyGridMeasuredItem> list5 = listCalculateItemsOffsets;
                    final List<LazyGridMeasuredItem> list6 = listApplyStickyItems;
                    final boolean z9 = z4;
                    placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope2) {
                            invoke2(placementScope2);
                            return Unit.INSTANCE;
                        }

                        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                        public final void invoke2(Placeable.PlacementScope placementScope2) {
                            List<LazyGridMeasuredItem> list7 = list5;
                            boolean z10 = z9;
                            int size6 = list7.size();
                            for (int i59 = 0; i59 < size6; i59++) {
                                list7.get(i59).place(placementScope2, z10);
                            }
                            List<LazyGridMeasuredItem> list8 = list6;
                            boolean z11 = z9;
                            int size7 = list8.size();
                            for (int i60 = 0; i60 < size7; i60++) {
                                list8.get(i60).place(placementScope2, z11);
                            }
                        }
                    });
                    ObservableScopeInvalidator.m950attachToScopeimpl(mutableState);
                }
            });
            List listUpdatedVisibleItems = LazyLayoutMeasuredItemKt.updatedVisibleItems(i48, i17, listCalculateItemsOffsets, listApplyStickyItems);
            if (z) {
                orientation = Orientation.Vertical;
            } else {
                orientation = Orientation.Horizontal;
            }
            return new LazyGridMeasureResult(lazyGridMeasuredLine3, i55, z6, f6, measureResultInvoke, f5, z8, coroutineScope, density, i8, function1, listUpdatedVisibleItems, i47, i46, i, z2, orientation, i4, i5);
        }
        i9 = iRound;
        i10 = mainAxisSizeWithSpacings3;
        i11 = mainAxisSizeWithSpacings2;
        if (MathKt.getSign(Math.round(f)) == MathKt.getSign(i9)) {
            f2 = f;
        } else {
            f2 = f;
        }
        f3 = f - f2;
        f4 = 0.0f;
        if (z4) {
            f4 = (i9 - iRound) + f3;
        }
        float f7 = f4;
        if (i11 >= 0) {
            z5 = true;
        } else {
            z5 = false;
        }
        if (!z5) {
            InlineClassHelperKt.throwIllegalArgumentException("negative initial offset");
        }
        int i410 = -i11;
        LazyGridMeasuredLine lazyGridMeasuredLine4 = (LazyGridMeasuredLine) arrayDeque3.first();
        lazyGridMeasuredItem = (LazyGridMeasuredItem) ArraysKt.firstOrNull(lazyGridMeasuredLine4.getItems());
        if (lazyGridMeasuredItem != null) {
            index = lazyGridMeasuredItem.getIndex();
        } else {
            index = 0;
        }
        lazyGridMeasuredLine = (LazyGridMeasuredLine) arrayDeque3.lastOrNull();
        if (lazyGridMeasuredLine != null) {
            index2 = 0;
        } else {
            index2 = 0;
        }
        List<Integer> list5 = list;
        size = list5.size();
        arrayListEmptyList = null;
        listEmptyList = null;
        i12 = 0;
        while (i12 < size) {
            int i411 = index2;
            iIntValue2 = list.get(i12).intValue();
            if (iIntValue2 >= 0) {
                i25 = i10;
                i26 = i32;
            } else {
                i25 = i10;
                i26 = i32;
            }
            i12++;
            i35 = i35;
            arrayDeque3 = arrayDeque3;
            i10 = i25;
            f2 = f2;
            size = size;
            i32 = i26;
            index2 = i411;
        }
        int i412 = index2;
        float f8 = f2;
        arrayDeque = arrayDeque3;
        i13 = i10;
        int i413 = i32;
        int i414 = i35;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        arrayDeque2 = arrayDeque;
        int i415 = index;
        listLinesRetainedForLookahead = linesRetainedForLookahead(i412, i, lazyGridMeasuredLineProvider, z4, arrayDeque2, lazyGridLayoutInfo);
        i14 = i412;
        i15 = i;
        lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
        size2 = list5.size();
        i16 = 0;
        while (i16 < size2) {
            iIntValue = list.get(i16).intValue();
            i22 = i14;
            if (i22 + 1 <= iIntValue) {
                i23 = size2;
                i24 = i16;
            } else {
                i23 = size2;
                i24 = i16;
            }
            i16 = i24 + 1;
            i15 = i;
            lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
            size2 = i23;
            i14 = i22;
        }
        i17 = i14;
        if (arrayListEmptyList == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        }
        List list6 = arrayListEmptyList;
        if (i3 <= 0) {
            size3 = arrayDeque.size();
            i18 = 0;
            while (i18 < size3) {
                int mainAxisSizeWithSpacings5 = ((LazyGridMeasuredLine) arrayDeque.get(i18)).getMainAxisSizeWithSpacings();
                if (i11 != 0) {
                    break;
                }
                break;
            }
        }
        size3 = arrayDeque.size();
        i18 = 0;
        while (i18 < size3) {
            int mainAxisSizeWithSpacings6 = ((LazyGridMeasuredLine) arrayDeque.get(i18)).getMainAxisSizeWithSpacings();
            if (i11 != 0) {
                break;
                break;
            }
            break;
            break;
        }
        int i59 = i11;
        LazyGridMeasuredLine lazyGridMeasuredLine5 = lazyGridMeasuredLine4;
        if (z) {
            iM6782constrainWidthK40F9xA = Constraints.m6765getMaxWidthimpl(j);
        } else {
            iM6782constrainWidthK40F9xA = ConstraintsKt.m6782constrainWidthK40F9xA(j, i13);
        }
        int i510 = iM6782constrainWidthK40F9xA;
        if (z) {
            iM6764getMaxHeightimpl = ConstraintsKt.m6781constrainHeightK40F9xA(j, i13);
        } else {
            iM6764getMaxHeightimpl = Constraints.m6764getMaxHeightimpl(j);
        }
        iM6781constrainHeightK40F9xA = iM6764getMaxHeightimpl;
        if (listLinesRetainedForLookahead.isEmpty()) {
            listPlus = arrayDeque2;
        } else {
            listPlus = CollectionsKt.plus((Collection) arrayDeque, (Iterable) listLinesRetainedForLookahead);
        }
        listCalculateItemsOffsets = calculateItemsOffsets(listPlus, listEmptyList, list6, i510, iM6781constrainHeightK40F9xA, i13, i2, i410, z, vertical, horizontal, z2, density);
        lazyLayoutItemAnimator.onMeasured((int) f8, i510, iM6781constrainHeightK40F9xA, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getKeyIndexMap(), lazyGridMeasuredItemProvider, z, z4, i8, z3, i59, i13, coroutineScope, graphicsContext);
        iM6782constrainWidthK40F9xA2 = i510;
        if (!z4) {
            jM930getMinSizeToFitDisappearingItemsYbymL2g = lazyLayoutItemAnimator.m930getMinSizeToFitDisappearingItemsYbymL2g();
            if (!IntSize.m6995equalsimpl0(jM930getMinSizeToFitDisappearingItemsYbymL2g, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                if (z) {
                    i19 = iM6781constrainHeightK40F9xA;
                } else {
                    i19 = iM6782constrainWidthK40F9xA2;
                }
                iM6782constrainWidthK40F9xA2 = ConstraintsKt.m6782constrainWidthK40F9xA(j, Math.max(iM6782constrainWidthK40F9xA2, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g >> 32)));
                iM6781constrainHeightK40F9xA = ConstraintsKt.m6781constrainHeightK40F9xA(j, Math.max(iM6781constrainHeightK40F9xA, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g & 4294967295L)));
                if (z) {
                    i20 = iM6781constrainHeightK40F9xA;
                } else {
                    i20 = iM6782constrainWidthK40F9xA2;
                }
                if (i20 != i19) {
                    size4 = listCalculateItemsOffsets.size();
                    while (i21 < size4) {
                        listCalculateItemsOffsets.get(i21).updateMainAxisLayoutSize(i20);
                    }
                }
            }
        }
        int i511 = iM6782constrainWidthK40F9xA2;
        int i512 = iM6781constrainHeightK40F9xA;
        final List<LazyGridMeasuredItem> listApplyStickyItems2 = LazyLayoutStickyItemsKt.applyStickyItems(stickyItemsPlacement, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getHeaderIndices(), i3, i4, i511, i512, new Function1<Integer, LazyGridMeasuredItem>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$stickingItems$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ LazyGridMeasuredItem invoke(Integer num) {
                return invoke(num.intValue());
            }

            public final LazyGridMeasuredItem invoke(int i513) {
                int iSpanOf3 = lazyGridMeasuredLineProvider.spanOf(i513);
                return lazyGridMeasuredItemProvider.mo878getAndMeasurehBUhpc(i513, 0, iSpanOf3, lazyGridMeasuredLineProvider.m910childConstraintsJhjzzOo$foundation_release(0, iSpanOf3));
            }
        });
        if (i17 == i - 1) {
            z6 = false;
        }
        MeasureResult measureResultInvoke2 = function3.invoke(Integer.valueOf(i511), Integer.valueOf(i512), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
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
                final List<LazyGridMeasuredItem> list7 = listCalculateItemsOffsets;
                final List<LazyGridMeasuredItem> list8 = listApplyStickyItems2;
                final boolean z9 = z4;
                placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope2) {
                        invoke2(placementScope2);
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2(Placeable.PlacementScope placementScope2) {
                        List<LazyGridMeasuredItem> list9 = list7;
                        boolean z10 = z9;
                        int size6 = list9.size();
                        for (int i513 = 0; i513 < size6; i513++) {
                            list9.get(i513).place(placementScope2, z10);
                        }
                        List<LazyGridMeasuredItem> list10 = list8;
                        boolean z11 = z9;
                        int size7 = list10.size();
                        for (int i60 = 0; i60 < size7; i60++) {
                            list10.get(i60).place(placementScope2, z11);
                        }
                    }
                });
                ObservableScopeInvalidator.m950attachToScopeimpl(mutableState);
            }
        });
        List listUpdatedVisibleItems2 = LazyLayoutMeasuredItemKt.updatedVisibleItems(i415, i17, listCalculateItemsOffsets, listApplyStickyItems2);
        if (z) {
            orientation = Orientation.Vertical;
        } else {
            orientation = Orientation.Horizontal;
        }
        return new LazyGridMeasureResult(lazyGridMeasuredLine5, i59, z6, f8, measureResultInvoke2, f7, z8, coroutineScope, density, i8, function1, listUpdatedVisibleItems2, i414, i413, i, z2, orientation, i4, i5);
    }

    /* JADX WARN: Code duplicated, block: B:36:0x009d  */
    private static final List<LazyGridMeasuredLine> linesRetainedForLookahead(int i, int i2, LazyGridMeasuredLineProvider lazyGridMeasuredLineProvider, boolean z, List<LazyGridMeasuredLine> list, LazyGridLayoutInfo lazyGridLayoutInfo) {
        LazyGridItemInfo lazyGridItemInfo;
        int index;
        int iMin;
        ArrayList arrayList = null;
        if (z && lazyGridLayoutInfo != null && !lazyGridLayoutInfo.getVisibleItemsInfo().isEmpty()) {
            List<LazyGridItemInfo> visibleItemsInfo = lazyGridLayoutInfo.getVisibleItemsInfo();
            int size = visibleItemsInfo.size();
            while (true) {
                size--;
                if (-1 >= size) {
                    lazyGridItemInfo = null;
                    break;
                }
                if (visibleItemsInfo.get(size).getIndex() > i && (size == 0 || visibleItemsInfo.get(size - 1).getIndex() <= i)) {
                    lazyGridItemInfo = visibleItemsInfo.get(size);
                    break;
                }
            }
            LazyGridItemInfo lazyGridItemInfo2 = (LazyGridItemInfo) CollectionsKt.last((List) lazyGridLayoutInfo.getVisibleItemsInfo());
            LazyGridMeasuredLine lazyGridMeasuredLine = (LazyGridMeasuredLine) CollectionsKt.lastOrNull((List) list);
            int index2 = lazyGridMeasuredLine != null ? lazyGridMeasuredLine.getIndex() + 1 : 0;
            if (lazyGridItemInfo != null && (index = lazyGridItemInfo.getIndex()) <= (iMin = Math.min(lazyGridItemInfo2.getIndex(), i2 - 1))) {
                while (true) {
                    if (arrayList == null) {
                        if (arrayList == null) {
                            arrayList = new ArrayList();
                        }
                        LazyGridMeasuredLine andMeasure = lazyGridMeasuredLineProvider.getAndMeasure(index2);
                        index2++;
                        arrayList.add(andMeasure);
                    } else {
                        int size2 = arrayList.size();
                        int i3 = 0;
                        while (true) {
                            if (i3 < size2) {
                                LazyGridMeasuredItem[] items = arrayList.get(i3).getItems();
                                int length = items.length;
                                int i4 = 0;
                                while (true) {
                                    if (i4 >= length) {
                                        i3++;
                                    } else if (items[i4].getIndex() != index) {
                                        i4++;
                                    }
                                }
                            } else {
                                if (arrayList == null) {
                                    arrayList = new ArrayList();
                                }
                                LazyGridMeasuredLine andMeasure2 = lazyGridMeasuredLineProvider.getAndMeasure(index2);
                                index2++;
                                arrayList.add(andMeasure2);
                            }
                        }
                    }
                    if (index == iMin) {
                        break;
                    }
                    index++;
                }
            }
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }

    private static final List<LazyGridMeasuredItem> calculateItemsOffsets(List<LazyGridMeasuredLine> list, List<LazyGridMeasuredItem> list2, List<LazyGridMeasuredItem> list3, int i, int i2, int i3, int i4, int i5, boolean z, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, boolean z2, Density density) {
        int i6 = z ? i2 : i;
        boolean z3 = i3 < Math.min(i6, i4);
        if (z3) {
            if (!(i5 == 0)) {
                InlineClassHelperKt.throwIllegalStateException("non-zero firstLineScrollOffset");
            }
        }
        List<LazyGridMeasuredLine> list4 = list;
        int size = list4.size();
        int length = 0;
        for (int i7 = 0; i7 < size; i7++) {
            length += list.get(i7).getItems().length;
        }
        ArrayList arrayList = new ArrayList(length);
        if (z3) {
            if (!(list2.isEmpty() && list3.isEmpty())) {
                InlineClassHelperKt.throwIllegalArgumentException("no items");
            }
            int size2 = list.size();
            int[] iArr = new int[size2];
            for (int i8 = 0; i8 < size2; i8++) {
                iArr[i8] = list.get(calculateItemsOffsets$reverseAware(i8, z2, size2)).getMainAxisSize();
            }
            int[] iArr2 = new int[size2];
            if (z) {
                if (vertical != null) {
                    vertical.arrange(density, i6, iArr, iArr2);
                } else {
                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement");
                    throw new KotlinNothingValueException();
                }
            } else if (horizontal != null) {
                horizontal.arrange(density, i6, iArr, LayoutDirection.Ltr, iArr2);
            } else {
                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement");
                throw new KotlinNothingValueException();
            }
            IntRange indices = ArraysKt.getIndices(iArr2);
            if (z2) {
                indices = RangesKt.reversed(indices);
            }
            int first = indices.getFirst();
            int last = indices.getLast();
            int step = indices.getStep();
            if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
                while (true) {
                    int mainAxisSize = iArr2[first];
                    LazyGridMeasuredLine lazyGridMeasuredLine = list.get(calculateItemsOffsets$reverseAware(first, z2, size2));
                    if (z2) {
                        mainAxisSize = (i6 - mainAxisSize) - lazyGridMeasuredLine.getMainAxisSize();
                    }
                    addAllFromArray(arrayList, lazyGridMeasuredLine.position(mainAxisSize, i, i2));
                    if (first == last) {
                        break;
                    }
                    first += step;
                }
            }
        } else {
            int size3 = list2.size() - 1;
            if (size3 >= 0) {
                int mainAxisSizeWithSpacings = i5;
                while (true) {
                    int i9 = size3 - 1;
                    LazyGridMeasuredItem lazyGridMeasuredItem = list2.get(size3);
                    mainAxisSizeWithSpacings -= lazyGridMeasuredItem.getMainAxisSizeWithSpacings();
                    lazyGridMeasuredItem.position(mainAxisSizeWithSpacings, 0, i, i2);
                    arrayList.add(lazyGridMeasuredItem);
                    if (i9 < 0) {
                        break;
                    }
                    size3 = i9;
                }
            }
            int size4 = list4.size();
            int mainAxisSizeWithSpacings2 = i5;
            for (int i10 = 0; i10 < size4; i10++) {
                LazyGridMeasuredLine lazyGridMeasuredLine2 = list.get(i10);
                addAllFromArray(arrayList, lazyGridMeasuredLine2.position(mainAxisSizeWithSpacings2, i, i2));
                mainAxisSizeWithSpacings2 += lazyGridMeasuredLine2.getMainAxisSizeWithSpacings();
            }
            int size5 = list3.size();
            for (int i11 = 0; i11 < size5; i11++) {
                LazyGridMeasuredItem lazyGridMeasuredItem2 = list3.get(i11);
                lazyGridMeasuredItem2.position(mainAxisSizeWithSpacings2, 0, i, i2);
                arrayList.add(lazyGridMeasuredItem2);
                mainAxisSizeWithSpacings2 += lazyGridMeasuredItem2.getMainAxisSizeWithSpacings();
            }
        }
        return arrayList;
    }

    private static final <T> void addAllFromArray(List<T> list, T[] tArr) {
        for (T t : tArr) {
            list.add(t);
        }
    }

    private static final List<LazyGridMeasuredItem> calculateExtraItems(List<Integer> list, LazyGridMeasuredItemProvider lazyGridMeasuredItemProvider, LazyGridMeasuredLineProvider lazyGridMeasuredLineProvider, Function1<? super Integer, Boolean> function1) {
        LazyGridMeasuredItemProvider lazyGridMeasuredItemProvider2;
        int size = list.size();
        ArrayList arrayList = null;
        int i = 0;
        while (i < size) {
            int iIntValue = list.get(i).intValue();
            if (function1.invoke(Integer.valueOf(iIntValue)).booleanValue()) {
                int iSpanOf = lazyGridMeasuredLineProvider.spanOf(iIntValue);
                lazyGridMeasuredItemProvider2 = lazyGridMeasuredItemProvider;
                LazyGridMeasuredItem lazyGridMeasuredItemMo878getAndMeasurehBUhpc = lazyGridMeasuredItemProvider2.mo878getAndMeasurehBUhpc(iIntValue, 0, iSpanOf, lazyGridMeasuredLineProvider.m910childConstraintsJhjzzOo$foundation_release(0, iSpanOf));
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(lazyGridMeasuredItemMo878getAndMeasurehBUhpc);
            } else {
                lazyGridMeasuredItemProvider2 = lazyGridMeasuredItemProvider;
            }
            i++;
            lazyGridMeasuredItemProvider = lazyGridMeasuredItemProvider2;
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }
}
