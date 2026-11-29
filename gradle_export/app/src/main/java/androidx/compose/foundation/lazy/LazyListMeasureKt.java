package androidx.compose.foundation.lazy;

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
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.List;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.ArrayDeque;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: LazyListMeasure.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u009a\u0001\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u008c\u0001\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\b2\u0006\u0010\u000b\u001a\u00020\b2\u0006\u0010\f\u001a\u00020\b2\u0006\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u0015H\u0002\u001a\\\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\f\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\b2\u0006\u0010\u001b\u001a\u00020\b2\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\b0\u00042\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u000e2\b\u0010 \u001a\u0004\u0018\u00010!H\u0002\u001a4\u0010\"\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\u0006\u0010#\u001a\u00020\b2\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001b\u001a\u00020\b2\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\b0\u0004H\u0002\u001a\u009f\u0002\u0010$\u001a\u00020%2\u0006\u0010\u001a\u001a\u00020\b2\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010&\u001a\u00020\b2\u0006\u0010'\u001a\u00020\b2\u0006\u0010(\u001a\u00020\b2\u0006\u0010)\u001a\u00020\b2\u0006\u0010*\u001a\u00020\b2\u0006\u0010+\u001a\u00020\b2\u0006\u0010,\u001a\u00020\u001e2\u0006\u0010-\u001a\u00020.2\u0006\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00152\f\u0010/\u001a\b\u0012\u0004\u0012\u00020\u0002002\u0006\u0010\u001b\u001a\u00020\b2\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\b0\u00042\u0006\u00101\u001a\u00020\u000e2\u0006\u0010\u001f\u001a\u00020\u000e2\b\u00102\u001a\u0004\u0018\u00010!2\u0006\u00103\u001a\u0002042\u0006\u00105\u001a\u0002062\u0006\u00107\u001a\u0002082\b\u00109\u001a\u0004\u0018\u00010:2/\u0010;\u001a+\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0012\u0015\u0012\u0013\u0012\u0004\u0012\u00020>\u0012\u0004\u0012\u00020?0=¢\u0006\u0002\b@\u0012\u0004\u0012\u00020A0<H\u0000ø\u0001\u0000¢\u0006\u0004\bB\u0010C\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006D"}, d2 = {"calculateItemsOffsets", "", "Landroidx/compose/foundation/lazy/LazyListMeasuredItem;", FirebaseAnalytics.Param.ITEMS, "", "extraItemsBefore", "extraItemsAfter", "layoutWidth", "", "layoutHeight", "finalMainAxisOffset", "maxOffset", "itemsScrollOffset", "isVertical", "", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "reverseLayout", "density", "Landroidx/compose/ui/unit/Density;", "createItemsAfterList", "visibleItems", "measuredItemProvider", "Landroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;", "itemsCount", "beyondBoundsItemCount", "pinnedItems", "consumedScroll", "", "isLookingAhead", "lastApproachLayoutInfo", "Landroidx/compose/foundation/lazy/LazyListLayoutInfo;", "createItemsBeforeList", "currentFirstItemIndex", "measureLazyList", "Landroidx/compose/foundation/lazy/LazyListMeasureResult;", "mainAxisAvailableSize", "beforeContentPadding", "afterContentPadding", "spaceBetweenItems", "firstVisibleItemIndex", "firstVisibleItemScrollOffset", "scrollToBeConsumed", "constraints", "Landroidx/compose/ui/unit/Constraints;", "itemAnimator", "Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;", "hasLookaheadOccurred", "approachLayoutInfo", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "placementScopeInvalidator", "Landroidx/compose/foundation/lazy/layout/ObservableScopeInvalidator;", "graphicsContext", "Landroidx/compose/ui/graphics/GraphicsContext;", "stickyItemsPlacement", "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;", "layout", "Lkotlin/Function3;", "Lkotlin/Function1;", "Landroidx/compose/ui/layout/Placeable$PlacementScope;", "", "Lkotlin/ExtensionFunctionType;", "Landroidx/compose/ui/layout/MeasureResult;", "measureLazyList-LCrQqZ4", "(ILandroidx/compose/foundation/lazy/LazyListMeasuredItemProvider;IIIIIIFJZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;ZLandroidx/compose/ui/unit/Density;Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;ILjava/util/List;ZZLandroidx/compose/foundation/lazy/LazyListLayoutInfo;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/graphics/GraphicsContext;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Lkotlin/jvm/functions/Function3;)Landroidx/compose/foundation/lazy/LazyListMeasureResult;", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class LazyListMeasureKt {
    private static final int calculateItemsOffsets$reverseAware(int i, boolean z, int i2) {
        return !z ? i : (i2 - i) - 1;
    }

    /* JADX WARN: Code duplicated, block: B:146:0x03ca  */
    /* JADX WARN: Code duplicated, block: B:155:0x0407  */
    /* JADX INFO: renamed from: measureLazyList-LCrQqZ4, reason: not valid java name */
    public static final LazyListMeasureResult m871measureLazyListLCrQqZ4(int i, final LazyListMeasuredItemProvider lazyListMeasuredItemProvider, int i2, int i3, int i4, int i5, int i6, int i7, float f, long j, boolean z, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, boolean z2, Density density, LazyLayoutItemAnimator<LazyListMeasuredItem> lazyLayoutItemAnimator, int i8, List<Integer> list, boolean z3, final boolean z4, LazyListLayoutInfo lazyListLayoutInfo, CoroutineScope coroutineScope, final MutableState<Unit> mutableState, GraphicsContext graphicsContext, StickyItemsPlacement stickyItemsPlacement, Function3<? super Integer, ? super Integer, ? super Function1<? super Placeable.PlacementScope, Unit>, ? extends MeasureResult> function3) {
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        LazyListMeasuredItemProvider lazyListMeasuredItemProvider2;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        LazyListMeasuredItem lazyListMeasuredItem;
        int i19;
        int i20;
        Integer numValueOf;
        int i21;
        int i22 = i3;
        boolean z5 = true;
        if (!(i22 >= 0)) {
            InlineClassHelperKt.throwIllegalArgumentException("invalid beforeContentPadding");
        }
        if (!(i4 >= 0)) {
            InlineClassHelperKt.throwIllegalArgumentException("invalid afterContentPadding");
        }
        if (i <= 0) {
            int iM6767getMinWidthimpl = Constraints.m6767getMinWidthimpl(j);
            int iM6766getMinHeightimpl = Constraints.m6766getMinHeightimpl(j);
            lazyLayoutItemAnimator.onMeasured(0, iM6767getMinWidthimpl, iM6766getMinHeightimpl, new ArrayList(), lazyListMeasuredItemProvider.getKeyIndexMap(), lazyListMeasuredItemProvider, z, z4, 1, z3, 0, 0, coroutineScope, graphicsContext);
            if (!z4) {
                long jM930getMinSizeToFitDisappearingItemsYbymL2g = lazyLayoutItemAnimator.m930getMinSizeToFitDisappearingItemsYbymL2g();
                if (!IntSize.m6995equalsimpl0(jM930getMinSizeToFitDisappearingItemsYbymL2g, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                    iM6767getMinWidthimpl = ConstraintsKt.m6782constrainWidthK40F9xA(j, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g >> 32));
                    iM6766getMinHeightimpl = ConstraintsKt.m6781constrainHeightK40F9xA(j, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g & 4294967295L));
                }
            }
            return new LazyListMeasureResult(null, 0, false, 0.0f, function3.invoke(Integer.valueOf(iM6767getMinWidthimpl), Integer.valueOf(iM6766getMinHeightimpl), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.LazyListMeasureKt$measureLazyList$3
                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(Placeable.PlacementScope placementScope) {
                }

                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                    invoke2(placementScope);
                    return Unit.INSTANCE;
                }
            }), 0.0f, false, coroutineScope, density, lazyListMeasuredItemProvider.getChildConstraints(), CollectionsKt.emptyList(), -i22, i2 + i4, 0, z2, z ? Orientation.Vertical : Orientation.Horizontal, i4, i5, null);
        }
        int i23 = i6;
        if (i23 >= i) {
            i23 = i - 1;
            i9 = 0;
        } else {
            i9 = i7;
        }
        int iRound = Math.round(f);
        int i24 = i9 - iRound;
        if (i23 == 0 && i24 < 0) {
            iRound += i24;
            i24 = 0;
        }
        int i25 = iRound;
        ArrayDeque arrayDeque = new ArrayDeque();
        int i26 = -i22;
        int i27 = (i5 < 0 ? i5 : 0) + i26;
        int mainAxisSizeWithSpacings = i24 + i27;
        int iMax = 0;
        while (mainAxisSizeWithSpacings < 0 && i23 > 0) {
            int i28 = i23 - 1;
            int i29 = i27;
            LazyListMeasuredItem lazyListMeasuredItemM877getAndMeasure0kLqBqw$default = LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, i28, 0L, 2, null);
            arrayDeque.add(0, lazyListMeasuredItemM877getAndMeasure0kLqBqw$default);
            iMax = Math.max(iMax, lazyListMeasuredItemM877getAndMeasure0kLqBqw$default.getCrossAxisSize());
            mainAxisSizeWithSpacings = lazyListMeasuredItemM877getAndMeasure0kLqBqw$default.getMainAxisSizeWithSpacings() + mainAxisSizeWithSpacings;
            i23 = i28;
            i27 = i29;
            i26 = i26;
            i25 = i25;
        }
        int i30 = mainAxisSizeWithSpacings;
        int i31 = i25;
        int i32 = i26;
        int i33 = i27;
        int i34 = iMax;
        if (i30 < i33) {
            i11 = i31 - (i33 - i30);
            i10 = i33;
        } else {
            i10 = i30;
            i11 = i31;
        }
        int i35 = i10 - i33;
        int i36 = i2 + i4;
        int iCoerceAtLeast = RangesKt.coerceAtLeast(i36, 0);
        int mainAxisSizeWithSpacings2 = -i35;
        int i37 = i23;
        int i38 = 0;
        boolean z6 = false;
        while (i38 < arrayDeque.size()) {
            if (mainAxisSizeWithSpacings2 >= iCoerceAtLeast) {
                arrayDeque.remove(i38);
                z6 = true;
            } else {
                i37++;
                mainAxisSizeWithSpacings2 += ((LazyListMeasuredItem) arrayDeque.get(i38)).getMainAxisSizeWithSpacings();
                i38++;
            }
        }
        int i39 = i23;
        int i40 = i34;
        int mainAxisSizeWithSpacings3 = i35;
        int i41 = mainAxisSizeWithSpacings2;
        boolean z7 = z6;
        int i42 = i36;
        int i43 = i37;
        while (i43 < i && (i41 < iCoerceAtLeast || i41 <= 0 || arrayDeque.isEmpty())) {
            int i44 = i42;
            int i45 = i41;
            int i46 = iCoerceAtLeast;
            int i47 = i39;
            int i48 = mainAxisSizeWithSpacings3;
            int i49 = i40;
            LazyListMeasuredItem lazyListMeasuredItemM877getAndMeasure0kLqBqw$default2 = LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, i43, 0L, 2, null);
            int i50 = i43;
            int mainAxisSizeWithSpacings4 = lazyListMeasuredItemM877getAndMeasure0kLqBqw$default2.getMainAxisSizeWithSpacings() + i45;
            if (mainAxisSizeWithSpacings4 <= i33 && i50 != i - 1) {
                i21 = i50 + 1;
                mainAxisSizeWithSpacings3 = i48 - lazyListMeasuredItemM877getAndMeasure0kLqBqw$default2.getMainAxisSizeWithSpacings();
                z7 = true;
            } else {
                int iMax2 = Math.max(i49, lazyListMeasuredItemM877getAndMeasure0kLqBqw$default2.getCrossAxisSize());
                arrayDeque.add(lazyListMeasuredItemM877getAndMeasure0kLqBqw$default2);
                mainAxisSizeWithSpacings3 = i48;
                i49 = iMax2;
                i21 = i47;
            }
            i41 = mainAxisSizeWithSpacings4;
            i42 = i44;
            i43 = i50 + 1;
            i40 = i49;
            i39 = i21;
            iCoerceAtLeast = i46;
        }
        int i51 = i42;
        int i52 = i39;
        int i53 = mainAxisSizeWithSpacings3;
        int iMax3 = i40;
        int i54 = i43;
        int i55 = i41;
        if (i55 < i2) {
            int i56 = i2 - i55;
            int i57 = i55 + i56;
            int mainAxisSizeWithSpacings5 = i53 - i56;
            i14 = i52;
            while (mainAxisSizeWithSpacings5 < i22 && i14 > 0) {
                i14--;
                int i58 = mainAxisSizeWithSpacings5;
                LazyListMeasuredItem lazyListMeasuredItemM877getAndMeasure0kLqBqw$default3 = LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, i14, 0L, 2, null);
                arrayDeque.add(0, lazyListMeasuredItemM877getAndMeasure0kLqBqw$default3);
                iMax3 = Math.max(iMax3, lazyListMeasuredItemM877getAndMeasure0kLqBqw$default3.getCrossAxisSize());
                mainAxisSizeWithSpacings5 = i58 + lazyListMeasuredItemM877getAndMeasure0kLqBqw$default3.getMainAxisSizeWithSpacings();
                i54 = i54;
                i22 = i3;
            }
            i12 = i54;
            int i59 = mainAxisSizeWithSpacings5;
            i13 = 0;
            lazyListMeasuredItemProvider2 = lazyListMeasuredItemProvider;
            i15 = i56 + i11;
            if (i59 < 0) {
                i15 += i59;
                i16 = i57 + i59;
                i17 = 0;
            } else {
                i16 = i57;
                i17 = i59;
            }
        } else {
            i12 = i54;
            i13 = 0;
            lazyListMeasuredItemProvider2 = lazyListMeasuredItemProvider;
            i14 = i52;
            i15 = i11;
            i16 = i55;
            i17 = i53;
        }
        float f2 = (MathKt.getSign(Math.round(f)) != MathKt.getSign(i15) || Math.abs(Math.round(f)) < Math.abs(i15)) ? f : i15;
        float f3 = f - f2;
        float f4 = 0.0f;
        if (z4 && i15 > i11 && f3 <= 0.0f) {
            f4 = (i15 - i11) + f3;
        }
        float f5 = f4;
        if ((i17 >= 0 ? 1 : i13) == 0) {
            InlineClassHelperKt.throwIllegalArgumentException("negative currentFirstItemScrollOffset");
        }
        int i60 = -i17;
        LazyListMeasuredItem lazyListMeasuredItem2 = (LazyListMeasuredItem) arrayDeque.first();
        if (i3 > 0 || i5 < 0) {
            int size = arrayDeque.size();
            int i61 = i13;
            while (true) {
                if (i61 < size) {
                    int mainAxisSizeWithSpacings6 = ((LazyListMeasuredItem) arrayDeque.get(i61)).getMainAxisSizeWithSpacings();
                    if (i17 != 0 && mainAxisSizeWithSpacings6 <= i17) {
                        if (i61 == CollectionsKt.getLastIndex(arrayDeque)) {
                            break;
                        }
                        i17 -= mainAxisSizeWithSpacings6;
                        i61++;
                        lazyListMeasuredItem2 = (LazyListMeasuredItem) arrayDeque.get(i61);
                    }
                }
                break;
            }
            i18 = i17;
            lazyListMeasuredItem = lazyListMeasuredItem2;
        } else {
            i18 = i17;
            lazyListMeasuredItem = lazyListMeasuredItem2;
        }
        List<LazyListMeasuredItem> listCreateItemsBeforeList = createItemsBeforeList(i14, lazyListMeasuredItemProvider2, i8, list);
        int size2 = listCreateItemsBeforeList.size();
        int iMax4 = iMax3;
        for (int i62 = 0; i62 < size2; i62++) {
            iMax4 = Math.max(iMax4, listCreateItemsBeforeList.get(i62).getCrossAxisSize());
        }
        ArrayDeque arrayDeque2 = arrayDeque;
        List<LazyListMeasuredItem> listCreateItemsAfterList = createItemsAfterList(arrayDeque2, lazyListMeasuredItemProvider, i, i8, list, f2, z4, lazyListLayoutInfo);
        int size3 = listCreateItemsAfterList.size();
        int iMax5 = iMax4;
        for (int i63 = 0; i63 < size3; i63++) {
            iMax5 = Math.max(iMax5, listCreateItemsAfterList.get(i63).getCrossAxisSize());
        }
        boolean z8 = Intrinsics.areEqual(lazyListMeasuredItem, arrayDeque.first()) && listCreateItemsBeforeList.isEmpty() && listCreateItemsAfterList.isEmpty();
        int iM6782constrainWidthK40F9xA = ConstraintsKt.m6782constrainWidthK40F9xA(j, z ? iMax5 : i16);
        if (z) {
            iMax5 = i16;
        }
        int iM6781constrainHeightK40F9xA = ConstraintsKt.m6781constrainHeightK40F9xA(j, iMax5);
        float f6 = f2;
        final List<LazyListMeasuredItem> listCalculateItemsOffsets = calculateItemsOffsets(arrayDeque2, listCreateItemsBeforeList, listCreateItemsAfterList, iM6782constrainWidthK40F9xA, iM6781constrainHeightK40F9xA, i16, i2, i60, z, vertical, horizontal, z2, density);
        LazyListMeasuredItem lazyListMeasuredItem3 = lazyListMeasuredItem;
        lazyLayoutItemAnimator.onMeasured((int) f6, iM6782constrainWidthK40F9xA, iM6781constrainHeightK40F9xA, listCalculateItemsOffsets, lazyListMeasuredItemProvider.getKeyIndexMap(), lazyListMeasuredItemProvider, z, z4, 1, z3, i18, i16, coroutineScope, graphicsContext);
        int i64 = i16;
        if (z4) {
            i19 = iM6782constrainWidthK40F9xA;
            i20 = iM6781constrainHeightK40F9xA;
        } else {
            long jM930getMinSizeToFitDisappearingItemsYbymL2g2 = lazyLayoutItemAnimator.m930getMinSizeToFitDisappearingItemsYbymL2g();
            if (IntSize.m6995equalsimpl0(jM930getMinSizeToFitDisappearingItemsYbymL2g2, IntSize.INSTANCE.m7002getZeroYbymL2g())) {
                i19 = iM6782constrainWidthK40F9xA;
                i20 = iM6781constrainHeightK40F9xA;
            } else {
                int i65 = z ? iM6781constrainHeightK40F9xA : iM6782constrainWidthK40F9xA;
                int iM6782constrainWidthK40F9xA2 = ConstraintsKt.m6782constrainWidthK40F9xA(j, Math.max(iM6782constrainWidthK40F9xA, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g2 >> 32)));
                int iM6781constrainHeightK40F9xA2 = ConstraintsKt.m6781constrainHeightK40F9xA(j, Math.max(iM6781constrainHeightK40F9xA, (int) (jM930getMinSizeToFitDisappearingItemsYbymL2g2 & 4294967295L)));
                int i66 = z ? iM6781constrainHeightK40F9xA2 : iM6782constrainWidthK40F9xA2;
                if (i66 != i65) {
                    int size4 = listCalculateItemsOffsets.size();
                    for (int i67 = 0; i67 < size4; i67++) {
                        listCalculateItemsOffsets.get(i67).updateMainAxisLayoutSize(i66);
                    }
                }
                i19 = iM6782constrainWidthK40F9xA2;
                i20 = iM6781constrainHeightK40F9xA2;
            }
        }
        final List listApplyStickyItems = LazyLayoutStickyItemsKt.applyStickyItems(stickyItemsPlacement, listCalculateItemsOffsets, lazyListMeasuredItemProvider.getHeaderIndexes(), i3, i4, i19, i20, new Function1<Integer, LazyListMeasuredItem>() { // from class: androidx.compose.foundation.lazy.LazyListMeasureKt$measureLazyList$stickingItems$1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ LazyListMeasuredItem invoke(Integer num) {
                return invoke(num.intValue());
            }

            public final LazyListMeasuredItem invoke(int i68) {
                return LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, i68, 0L, 2, null);
            }
        });
        Integer numValueOf2 = null;
        if (z8) {
            LazyListMeasuredItem lazyListMeasuredItem4 = (LazyListMeasuredItem) CollectionsKt.firstOrNull((List) listCalculateItemsOffsets);
            if (lazyListMeasuredItem4 != null) {
                numValueOf = Integer.valueOf(lazyListMeasuredItem4.getIndex());
            } else {
                numValueOf = null;
            }
        } else {
            LazyListMeasuredItem lazyListMeasuredItem5 = (LazyListMeasuredItem) arrayDeque.firstOrNull();
            if (lazyListMeasuredItem5 != null) {
                numValueOf = Integer.valueOf(lazyListMeasuredItem5.getIndex());
            } else {
                numValueOf = null;
            }
        }
        if (z8) {
            LazyListMeasuredItem lazyListMeasuredItem6 = (LazyListMeasuredItem) CollectionsKt.lastOrNull((List) listCalculateItemsOffsets);
            if (lazyListMeasuredItem6 != null) {
                numValueOf2 = Integer.valueOf(lazyListMeasuredItem6.getIndex());
            }
        } else {
            LazyListMeasuredItem lazyListMeasuredItem7 = (LazyListMeasuredItem) arrayDeque.lastOrNull();
            if (lazyListMeasuredItem7 != null) {
                numValueOf2 = Integer.valueOf(lazyListMeasuredItem7.getIndex());
            }
        }
        if (i12 >= i && i64 <= i2) {
            z5 = false;
        }
        return new LazyListMeasureResult(lazyListMeasuredItem3, i18, z5, f6, function3.invoke(Integer.valueOf(i19), Integer.valueOf(i20), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.LazyListMeasureKt$measureLazyList$8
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
                final List<LazyListMeasuredItem> list2 = listCalculateItemsOffsets;
                final List<LazyListMeasuredItem> list3 = listApplyStickyItems;
                final boolean z9 = z4;
                placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.LazyListMeasureKt$measureLazyList$8.1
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
                        List<LazyListMeasuredItem> list4 = list2;
                        boolean z10 = z9;
                        int size5 = list4.size();
                        for (int i68 = 0; i68 < size5; i68++) {
                            list4.get(i68).place(placementScope2, z10);
                        }
                        List<LazyListMeasuredItem> list5 = list3;
                        boolean z11 = z9;
                        int size6 = list5.size();
                        for (int i69 = 0; i69 < size6; i69++) {
                            list5.get(i69).place(placementScope2, z11);
                        }
                    }
                });
                ObservableScopeInvalidator.m950attachToScopeimpl(mutableState);
            }
        }), f5, z7, coroutineScope, density, lazyListMeasuredItemProvider.getChildConstraints(), LazyLayoutMeasuredItemKt.updatedVisibleItems(numValueOf != null ? numValueOf.intValue() : 0, numValueOf2 != null ? numValueOf2.intValue() : 0, listCalculateItemsOffsets, listApplyStickyItems), i32, i51, i, z2, z ? Orientation.Vertical : Orientation.Horizontal, i4, i5, null);
    }

    private static final List<LazyListMeasuredItem> createItemsAfterList(List<LazyListMeasuredItem> list, LazyListMeasuredItemProvider lazyListMeasuredItemProvider, int i, int i2, List<Integer> list2, float f, boolean z, LazyListLayoutInfo lazyListLayoutInfo) {
        ArrayList arrayList;
        LazyListItemInfo lazyListItemInfo;
        LazyListMeasuredItem lazyListMeasuredItem;
        LazyListMeasuredItem lazyListMeasuredItem2;
        int mainAxisSizeWithSpacings;
        LazyListMeasuredItem lazyListMeasuredItem3;
        int index;
        int iMin;
        LazyListMeasuredItem lazyListMeasuredItem4;
        LazyListMeasuredItem lazyListMeasuredItem5;
        int i3 = i - 1;
        int iMin2 = Math.min(((LazyListMeasuredItem) CollectionsKt.last((List) list)).getIndex() + i2, i3);
        int index2 = ((LazyListMeasuredItem) CollectionsKt.last((List) list)).getIndex() + 1;
        if (index2 <= iMin2) {
            int i4 = index2;
            arrayList = null;
            while (true) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, i4, 0L, 2, null));
                if (i4 == iMin2) {
                    break;
                }
                i4++;
            }
        } else {
            arrayList = null;
        }
        if (z && lazyListLayoutInfo != null && !lazyListLayoutInfo.getVisibleItemsInfo().isEmpty()) {
            List<LazyListItemInfo> visibleItemsInfo = lazyListLayoutInfo.getVisibleItemsInfo();
            int size = visibleItemsInfo.size();
            while (true) {
                size--;
                if (-1 >= size) {
                    lazyListItemInfo = null;
                    break;
                }
                if (visibleItemsInfo.get(size).getIndex() > iMin2 && (size == 0 || visibleItemsInfo.get(size - 1).getIndex() <= iMin2)) {
                    lazyListItemInfo = visibleItemsInfo.get(size);
                    break;
                }
            }
            LazyListItemInfo lazyListItemInfo2 = (LazyListItemInfo) CollectionsKt.last((List) lazyListLayoutInfo.getVisibleItemsInfo());
            if (lazyListItemInfo != null && (index = lazyListItemInfo.getIndex()) <= (iMin = Math.min(lazyListItemInfo2.getIndex(), i3))) {
                int i5 = index;
                while (true) {
                    if (arrayList != null) {
                        int size2 = arrayList.size();
                        int i6 = 0;
                        while (true) {
                            if (i6 >= size2) {
                                lazyListMeasuredItem5 = null;
                                break;
                            }
                            lazyListMeasuredItem5 = arrayList.get(i6);
                            if (lazyListMeasuredItem5.getIndex() == i5) {
                                break;
                            }
                            i6++;
                        }
                        lazyListMeasuredItem4 = lazyListMeasuredItem5;
                    } else {
                        lazyListMeasuredItem4 = null;
                    }
                    if (lazyListMeasuredItem4 == null) {
                        if (arrayList == null) {
                            arrayList = new ArrayList();
                        }
                        arrayList.add(LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, i5, 0L, 2, null));
                    }
                    if (i5 == iMin) {
                        break;
                    }
                    i5++;
                }
            }
            float viewportEndOffset = ((lazyListLayoutInfo.getViewportEndOffset() - lazyListItemInfo2.getOffset()) - lazyListItemInfo2.getSize()) - f;
            if (viewportEndOffset > 0.0f) {
                int index3 = lazyListItemInfo2.getIndex() + 1;
                int i7 = 0;
                while (index3 < i && i7 < viewportEndOffset) {
                    if (index3 <= iMin2) {
                        int size3 = list.size();
                        int i8 = 0;
                        while (true) {
                            if (i8 >= size3) {
                                lazyListMeasuredItem3 = null;
                                break;
                            }
                            lazyListMeasuredItem3 = list.get(i8);
                            if (lazyListMeasuredItem3.getIndex() == index3) {
                                break;
                            }
                            i8++;
                        }
                        lazyListMeasuredItem = lazyListMeasuredItem3;
                    } else if (arrayList != null) {
                        int size4 = arrayList.size();
                        int i9 = 0;
                        while (true) {
                            if (i9 >= size4) {
                                lazyListMeasuredItem2 = null;
                                break;
                            }
                            lazyListMeasuredItem2 = arrayList.get(i9);
                            if (lazyListMeasuredItem2.getIndex() == index3) {
                                break;
                            }
                            i9++;
                        }
                        lazyListMeasuredItem = lazyListMeasuredItem2;
                    } else {
                        lazyListMeasuredItem = null;
                    }
                    if (lazyListMeasuredItem != null) {
                        index3++;
                        mainAxisSizeWithSpacings = lazyListMeasuredItem.getMainAxisSizeWithSpacings();
                    } else {
                        if (arrayList == null) {
                            arrayList = new ArrayList();
                        }
                        arrayList.add(LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, index3, 0L, 2, null));
                        index3++;
                        mainAxisSizeWithSpacings = ((LazyListMeasuredItem) CollectionsKt.last((List) arrayList)).getMainAxisSizeWithSpacings();
                    }
                    i7 += mainAxisSizeWithSpacings;
                }
            }
        }
        if (arrayList != null && ((LazyListMeasuredItem) CollectionsKt.last((List) arrayList)).getIndex() > iMin2) {
            iMin2 = ((LazyListMeasuredItem) CollectionsKt.last((List) arrayList)).getIndex();
        }
        int size5 = list2.size();
        for (int i10 = 0; i10 < size5; i10++) {
            int iIntValue = list2.get(i10).intValue();
            if (iIntValue > iMin2) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider, iIntValue, 0L, 2, null));
            }
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }

    private static final List<LazyListMeasuredItem> createItemsBeforeList(int i, LazyListMeasuredItemProvider lazyListMeasuredItemProvider, int i2, List<Integer> list) {
        LazyListMeasuredItemProvider lazyListMeasuredItemProvider2;
        int iMax = Math.max(0, i - i2);
        int i3 = i - 1;
        ArrayList arrayList = null;
        if (iMax <= i3) {
            int i4 = i3;
            while (true) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                lazyListMeasuredItemProvider2 = lazyListMeasuredItemProvider;
                arrayList.add(LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider2, i4, 0L, 2, null));
                if (i4 == iMax) {
                    break;
                }
                i4--;
                lazyListMeasuredItemProvider = lazyListMeasuredItemProvider2;
            }
        } else {
            lazyListMeasuredItemProvider2 = lazyListMeasuredItemProvider;
        }
        int size = list.size() - 1;
        if (size >= 0) {
            while (true) {
                int i5 = size - 1;
                int iIntValue = list.get(size).intValue();
                if (iIntValue < iMax) {
                    if (arrayList == null) {
                        arrayList = new ArrayList();
                    }
                    arrayList.add(LazyListMeasuredItemProvider.m877getAndMeasure0kLqBqw$default(lazyListMeasuredItemProvider2, iIntValue, 0L, 2, null));
                }
                if (i5 < 0) {
                    break;
                }
                size = i5;
            }
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }

    private static final List<LazyListMeasuredItem> calculateItemsOffsets(List<LazyListMeasuredItem> list, List<LazyListMeasuredItem> list2, List<LazyListMeasuredItem> list3, int i, int i2, int i3, int i4, int i5, boolean z, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, boolean z2, Density density) {
        int i6 = z ? i2 : i;
        boolean z3 = i3 < Math.min(i6, i4);
        if (z3) {
            if (!(i5 == 0)) {
                InlineClassHelperKt.throwIllegalStateException("non-zero itemsScrollOffset");
            }
        }
        ArrayList arrayList = new ArrayList(list.size() + list2.size() + list3.size());
        if (z3) {
            if (!(list2.isEmpty() && list3.isEmpty())) {
                InlineClassHelperKt.throwIllegalArgumentException("no extra items");
            }
            int size = list.size();
            int[] iArr = new int[size];
            for (int i7 = 0; i7 < size; i7++) {
                iArr[i7] = list.get(calculateItemsOffsets$reverseAware(i7, z2, size)).getSize();
            }
            int[] iArr2 = new int[size];
            if (z) {
                if (vertical != null) {
                    vertical.arrange(density, i6, iArr, iArr2);
                } else {
                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                    throw new KotlinNothingValueException();
                }
            } else if (horizontal != null) {
                horizontal.arrange(density, i6, iArr, LayoutDirection.Ltr, iArr2);
            } else {
                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement when isVertical == false");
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
                    int size2 = iArr2[first];
                    LazyListMeasuredItem lazyListMeasuredItem = list.get(calculateItemsOffsets$reverseAware(first, z2, size));
                    if (z2) {
                        size2 = (i6 - size2) - lazyListMeasuredItem.getSize();
                    }
                    lazyListMeasuredItem.position(size2, i, i2);
                    arrayList.add(lazyListMeasuredItem);
                    if (first == last) {
                        break;
                    }
                    first += step;
                }
            }
        } else {
            int size3 = list2.size();
            int mainAxisSizeWithSpacings = i5;
            for (int i8 = 0; i8 < size3; i8++) {
                LazyListMeasuredItem lazyListMeasuredItem2 = list2.get(i8);
                mainAxisSizeWithSpacings -= lazyListMeasuredItem2.getMainAxisSizeWithSpacings();
                lazyListMeasuredItem2.position(mainAxisSizeWithSpacings, i, i2);
                arrayList.add(lazyListMeasuredItem2);
            }
            int size4 = list.size();
            int mainAxisSizeWithSpacings2 = i5;
            for (int i9 = 0; i9 < size4; i9++) {
                LazyListMeasuredItem lazyListMeasuredItem3 = list.get(i9);
                lazyListMeasuredItem3.position(mainAxisSizeWithSpacings2, i, i2);
                arrayList.add(lazyListMeasuredItem3);
                mainAxisSizeWithSpacings2 += lazyListMeasuredItem3.getMainAxisSizeWithSpacings();
            }
            int size5 = list3.size();
            for (int i10 = 0; i10 < size5; i10++) {
                LazyListMeasuredItem lazyListMeasuredItem4 = list3.get(i10);
                lazyListMeasuredItem4.position(mainAxisSizeWithSpacings2, i, i2);
                arrayList.add(lazyListMeasuredItem4);
                mainAxisSizeWithSpacings2 += lazyListMeasuredItem4.getMainAxisSizeWithSpacings();
            }
        }
        return arrayList;
    }
}
