package androidx.compose.foundation.lazy.grid;

import androidx.appcompat.R;
import androidx.autofill.HintConstants;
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
import kotlin.ranges.IntProgression;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: LazyGridMeasure.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000´\u0001\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0011\n\u0002\b\u0002\u001aA\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00040\u00012\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000b0\nH\u0082\b\u001a\u008c\u0001\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u00020\r2\f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\u00012\f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u000b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u000b2\u0006\u0010\u001d\u001a\u00020\u001eH\u0002\u001aF\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u000f0\u00012\u0006\u0010 \u001a\u00020\u00042\u0006\u0010!\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\"\u001a\u00020\u000b2\f\u0010#\u001a\b\u0012\u0004\u0012\u00020\u000f0\u00012\b\u0010$\u001a\u0004\u0018\u00010%H\u0002\u001aÜ\u0002\u0010&\u001a\u00020'2\u0006\u0010!\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010(\u001a\u00020\u00042\u0006\u0010)\u001a\u00020\u00042\u0006\u0010*\u001a\u00020\u00042\u0006\u0010+\u001a\u00020\u00042\u0006\u0010,\u001a\u00020\u00042\u0006\u0010-\u001a\u00020\u00042\u0006\u0010.\u001a\u00020/2\u0006\u00100\u001a\u0002012\u0006\u0010\u0017\u001a\u00020\u000b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u000b2\u0006\u0010\u001d\u001a\u00020\u001e2\f\u00102\u001a\b\u0012\u0004\u0012\u00020\u0002032\u0006\u00104\u001a\u00020\u00042\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00040\u00012\u0006\u00105\u001a\u00020\u000b2\u0006\u0010\"\u001a\u00020\u000b2\b\u00106\u001a\u0004\u0018\u00010%2\u0006\u00107\u001a\u0002082\u0006\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020<23\u0010=\u001a/\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b>\u0012\b\b?\u0012\u0004\b\b(@\u0012\u0016\u0012\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u0002010A0\u00010\n2\b\u0010B\u001a\u0004\u0018\u00010C2/\u0010D\u001a+\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0004\u0012\u0015\u0012\u0013\u0012\u0004\u0012\u00020F\u0012\u0004\u0012\u00020G0\n¢\u0006\u0002\bH\u0012\u0004\u0012\u00020I0EH\u0000ø\u0001\u0000¢\u0006\u0004\bJ\u0010K\u001a+\u0010L\u001a\u00020G\"\u0004\b\u0000\u0010M*\b\u0012\u0004\u0012\u0002HM0\r2\f\u0010N\u001a\b\u0012\u0004\u0012\u0002HM0OH\u0002¢\u0006\u0002\u0010P\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006Q"}, d2 = {"calculateExtraItems", "", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredItem;", "pinnedItems", "", "measuredItemProvider", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredItemProvider;", "measuredLineProvider", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredLineProvider;", "filter", "Lkotlin/Function1;", "", "calculateItemsOffsets", "", "lines", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredLine;", "itemsBefore", "itemsAfter", "layoutWidth", "layoutHeight", "finalMainAxisOffset", "maxOffset", "firstLineScrollOffset", "isVertical", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "reverseLayout", "density", "Landroidx/compose/ui/unit/Density;", "linesRetainedForLookahead", "lastVisibleItemIndex", "itemsCount", "isLookingAhead", "visibleLines", "lastApproachLayoutInfo", "Landroidx/compose/foundation/lazy/grid/LazyGridLayoutInfo;", "measureLazyGrid", "Landroidx/compose/foundation/lazy/grid/LazyGridMeasureResult;", "mainAxisAvailableSize", "beforeContentPadding", "afterContentPadding", "spaceBetweenLines", "firstVisibleLineIndex", "firstVisibleLineScrollOffset", "scrollToBeConsumed", "", "constraints", "Landroidx/compose/ui/unit/Constraints;", "itemAnimator", "Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;", "slotsPerLine", "isInLookaheadScope", "approachLayoutInfo", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "placementScopeInvalidator", "Landroidx/compose/foundation/lazy/layout/ObservableScopeInvalidator;", "graphicsContext", "Landroidx/compose/ui/graphics/GraphicsContext;", "prefetchInfoRetriever", "Lkotlin/ParameterName;", HintConstants.AUTOFILL_HINT_NAME, "line", "Lkotlin/Pair;", "stickyItemsScrollBehavior", "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;", "layout", "Lkotlin/Function3;", "Landroidx/compose/ui/layout/Placeable$PlacementScope;", "", "Lkotlin/ExtensionFunctionType;", "Landroidx/compose/ui/layout/MeasureResult;", "measureLazyGrid-GyuLg2I", "(ILandroidx/compose/foundation/lazy/grid/LazyGridMeasuredLineProvider;Landroidx/compose/foundation/lazy/grid/LazyGridMeasuredItemProvider;IIIIIIFJZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;ZLandroidx/compose/ui/unit/Density;Landroidx/compose/foundation/lazy/layout/LazyLayoutItemAnimator;ILjava/util/List;ZZLandroidx/compose/foundation/lazy/grid/LazyGridLayoutInfo;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/graphics/GraphicsContext;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Lkotlin/jvm/functions/Function3;)Landroidx/compose/foundation/lazy/grid/LazyGridMeasureResult;", "addAllFromArray", "T", "arr", "", "(Ljava/util/List;[Ljava/lang/Object;)V", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public final class LazyGridMeasureKt {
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
            if (((Boolean) function1.invoke(Integer.valueOf(iIntValue))).booleanValue()) {
                int iSpanOf = lazyGridMeasuredLineProvider.spanOf(iIntValue);
                lazyGridMeasuredItemProvider2 = lazyGridMeasuredItemProvider;
                LazyGridMeasuredItem lazyGridMeasuredItemMo1040getAndMeasurehBUhpc = lazyGridMeasuredItemProvider2.mo1040getAndMeasurehBUhpc(iIntValue, 0, iSpanOf, lazyGridMeasuredLineProvider.m1078childConstraintsJhjzzOo$foundation_release(0, iSpanOf));
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(lazyGridMeasuredItemMo1040getAndMeasurehBUhpc);
            } else {
                lazyGridMeasuredItemProvider2 = lazyGridMeasuredItemProvider;
            }
            i++;
            lazyGridMeasuredItemProvider = lazyGridMeasuredItemProvider2;
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    private static final List<LazyGridMeasuredItem> calculateItemsOffsets(List<LazyGridMeasuredLine> list, List<LazyGridMeasuredItem> list2, List<LazyGridMeasuredItem> list3, int i, int i2, int i3, int i4, int i5, boolean z, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, boolean z2, Density density) throws KotlinNothingValueException {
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
                if (vertical == null) {
                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement");
                    throw new KotlinNothingValueException();
                }
                vertical.arrange(density, i6, iArr, iArr2);
            } else {
                if (horizontal == null) {
                    InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement");
                    throw new KotlinNothingValueException();
                }
                horizontal.arrange(density, i6, iArr, LayoutDirection.Ltr, iArr2);
            }
            IntProgression indices = ArraysKt.getIndices(iArr2);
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

    private static final int calculateItemsOffsets$reverseAware(int i, boolean z, int i2) {
        return !z ? i : (i2 - i) - 1;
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
            LazyGridItemInfo lazyGridItemInfo2 = (LazyGridItemInfo) CollectionsKt.last(lazyGridLayoutInfo.getVisibleItemsInfo());
            LazyGridMeasuredLine lazyGridMeasuredLine = (LazyGridMeasuredLine) CollectionsKt.lastOrNull(list);
            int index2 = lazyGridMeasuredLine != null ? lazyGridMeasuredLine.getIndex() + 1 : 0;
            if (lazyGridItemInfo != null && (index = lazyGridItemInfo.getIndex()) <= (iMin = Math.min(lazyGridItemInfo2.getIndex(), i2 - 1))) {
                while (true) {
                    if (arrayList != null) {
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
                                LazyGridMeasuredLine andMeasure = lazyGridMeasuredLineProvider.getAndMeasure(index2);
                                index2++;
                                arrayList.add(andMeasure);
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
                    if (index == iMin) {
                        break;
                    }
                    index++;
                }
            }
        }
        return arrayList == null ? CollectionsKt.emptyList() : arrayList;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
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
    public static final LazyGridMeasureResult m1074measureLazyGridGyuLg2I(int i, final LazyGridMeasuredLineProvider lazyGridMeasuredLineProvider, final LazyGridMeasuredItemProvider lazyGridMeasuredItemProvider, int i2, int i3, int i4, int i5, int i6, int i7, float f, long j, boolean z, Arrangement.Vertical vertical, Arrangement.Horizontal horizontal, boolean z2, Density density, LazyLayoutItemAnimator<LazyGridMeasuredItem> lazyLayoutItemAnimator, int i8, List<Integer> list, boolean z3, final boolean z4, LazyGridLayoutInfo lazyGridLayoutInfo, CoroutineScope coroutineScope, final MutableState<Unit> mutableState, GraphicsContext graphicsContext, Function1<? super Integer, ? extends List<Pair<Integer, Constraints>>> function1, StickyItemsPlacement stickyItemsPlacement, Function3<? super Integer, ? super Integer, ? super Function1<? super Placeable.PlacementScope, Unit>, ? extends MeasureResult> function3) throws KotlinNothingValueException {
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
        List list2;
        List<LazyGridMeasuredLine> listLinesRetainedForLookahead;
        int i14;
        int i15;
        LazyGridMeasuredLineProvider lazyGridMeasuredLineProvider2;
        int size2;
        int i16;
        int i17;
        int size3;
        int i18;
        int i19;
        int i20;
        int i21;
        List listPlus;
        final List<LazyGridMeasuredItem> listCalculateItemsOffsets;
        int i22;
        Orientation orientation;
        long jM1101getMinSizeToFitDisappearingItemsYbymL2g;
        int i23;
        int i24;
        int size4;
        int i25;
        int iIntValue;
        int i26;
        int i27;
        int i28;
        int iIntValue2;
        int i29;
        int i30;
        LazyGridMeasuredItem[] items;
        LazyGridMeasuredItem lazyGridMeasuredItem2;
        int i31;
        boolean z6 = true;
        if (!(i3 >= 0)) {
            InlineClassHelperKt.throwIllegalArgumentException("negative beforeContentPadding");
        }
        if (!(i4 >= 0)) {
            InlineClassHelperKt.throwIllegalArgumentException("negative afterContentPadding");
        }
        if (i <= 0) {
            int i32 = Constraints.getMinWidth-impl(j);
            int i33 = Constraints.getMinHeight-impl(j);
            lazyLayoutItemAnimator.onMeasured(0, i32, i33, new ArrayList(), lazyGridMeasuredItemProvider.getKeyIndexMap(), lazyGridMeasuredItemProvider, z, z4, i8, z3, 0, 0, coroutineScope, graphicsContext);
            if (!z4) {
                long jM1101getMinSizeToFitDisappearingItemsYbymL2g2 = lazyLayoutItemAnimator.m1101getMinSizeToFitDisappearingItemsYbymL2g();
                if (!IntSize.equals-impl0(jM1101getMinSizeToFitDisappearingItemsYbymL2g2, IntSize.Companion.getZero-YbymL2g())) {
                    i32 = ConstraintsKt.constrainWidth-K40F9xA(j, (int) (jM1101getMinSizeToFitDisappearingItemsYbymL2g2 >> 32));
                    i33 = ConstraintsKt.constrainHeight-K40F9xA(j, (int) (jM1101getMinSizeToFitDisappearingItemsYbymL2g2 & 4294967295L));
                }
            }
            return new LazyGridMeasureResult(null, 0, false, 0.0f, (MeasureResult) function3.invoke(Integer.valueOf(i32), Integer.valueOf(i33), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$3
                public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                    invoke((Placeable.PlacementScope) obj);
                    return Unit.INSTANCE;
                }

                public final void invoke(Placeable.PlacementScope placementScope) {
                }
            }), 0.0f, false, coroutineScope, density, i8, function1, CollectionsKt.emptyList(), -i3, i2 + i4, 0, z2, z ? Orientation.Vertical : Orientation.Horizontal, i4, i5);
        }
        int iRound = Math.round(f);
        int i34 = i7 - iRound;
        if (i6 == 0 && i34 < 0) {
            iRound += i34;
            i34 = 0;
        }
        ArrayDeque arrayDeque2 = new ArrayDeque();
        int i35 = -i3;
        int i36 = (i5 < 0 ? i5 : 0) + i35;
        int mainAxisSizeWithSpacings = i34 + i36;
        int i37 = i6;
        while (mainAxisSizeWithSpacings < 0 && i37 > 0) {
            i37--;
            LazyGridMeasuredLine andMeasure = lazyGridMeasuredLineProvider.getAndMeasure(i37);
            arrayDeque2.add(0, andMeasure);
            mainAxisSizeWithSpacings += andMeasure.getMainAxisSizeWithSpacings();
        }
        if (mainAxisSizeWithSpacings < i36) {
            iRound -= i36 - mainAxisSizeWithSpacings;
            mainAxisSizeWithSpacings = i36;
        }
        int mainAxisSizeWithSpacings2 = mainAxisSizeWithSpacings - i36;
        int i38 = i2 + i4;
        int iCoerceAtLeast = RangesKt.coerceAtLeast(i38, 0);
        int mainAxisSizeWithSpacings3 = -mainAxisSizeWithSpacings2;
        int i39 = i37;
        int i40 = i39;
        int i41 = i35;
        int i42 = 0;
        boolean z7 = false;
        while (i42 < arrayDeque2.size()) {
            if (mainAxisSizeWithSpacings3 >= iCoerceAtLeast) {
                arrayDeque2.remove(i42);
                z7 = true;
            } else {
                i40++;
                mainAxisSizeWithSpacings3 += ((LazyGridMeasuredLine) arrayDeque2.get(i42)).getMainAxisSizeWithSpacings();
                i42++;
            }
        }
        int i43 = i39;
        boolean z8 = z7;
        int i44 = i40;
        while (i44 < i && (mainAxisSizeWithSpacings3 < iCoerceAtLeast || mainAxisSizeWithSpacings3 <= 0 || arrayDeque2.isEmpty())) {
            int i45 = iCoerceAtLeast;
            LazyGridMeasuredLine andMeasure2 = lazyGridMeasuredLineProvider.getAndMeasure(i44);
            if (andMeasure2.isEmpty()) {
                break;
            }
            mainAxisSizeWithSpacings3 += andMeasure2.getMainAxisSizeWithSpacings();
            if (mainAxisSizeWithSpacings3 <= i36) {
                i31 = i44;
                if (((LazyGridMeasuredItem) ArraysKt.last(andMeasure2.getItems())).getIndex() != i - 1) {
                    mainAxisSizeWithSpacings2 -= andMeasure2.getMainAxisSizeWithSpacings();
                    i43 = i31 + 1;
                    z8 = true;
                }
                i44 = i31 + 1;
                iCoerceAtLeast = i45;
            } else {
                i31 = i44;
            }
            arrayDeque2.add(andMeasure2);
            i43 = i43;
            i44 = i31 + 1;
            iCoerceAtLeast = i45;
        }
        int i46 = i43;
        if (mainAxisSizeWithSpacings3 < i2) {
            int i47 = i2 - mainAxisSizeWithSpacings3;
            mainAxisSizeWithSpacings2 -= i47;
            mainAxisSizeWithSpacings3 += i47;
            int i48 = i46;
            while (mainAxisSizeWithSpacings2 < i3 && i48 > 0) {
                i48--;
                LazyGridMeasuredLine andMeasure3 = lazyGridMeasuredLineProvider.getAndMeasure(i48);
                arrayDeque2.add(0, andMeasure3);
                mainAxisSizeWithSpacings2 += andMeasure3.getMainAxisSizeWithSpacings();
            }
            i9 = i47 + iRound;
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
            int i49 = -i11;
            LazyGridMeasuredLine lazyGridMeasuredLine2 = (LazyGridMeasuredLine) arrayDeque2.first();
            lazyGridMeasuredItem = (LazyGridMeasuredItem) ArraysKt.firstOrNull(lazyGridMeasuredLine2.getItems());
            if (lazyGridMeasuredItem != null) {
                index = lazyGridMeasuredItem.getIndex();
            } else {
                index = 0;
            }
            lazyGridMeasuredLine = (LazyGridMeasuredLine) arrayDeque2.lastOrNull();
            if (lazyGridMeasuredLine != null || (items = lazyGridMeasuredLine.getItems()) == null || (lazyGridMeasuredItem2 = (LazyGridMeasuredItem) ArraysKt.lastOrNull(items)) == null) {
                index2 = 0;
            } else {
                index2 = lazyGridMeasuredItem2.getIndex();
            }
            List<Integer> list3 = list;
            size = list3.size();
            arrayListEmptyList = null;
            listEmptyList = null;
            i12 = 0;
            while (i12 < size) {
                int i50 = index2;
                iIntValue2 = list.get(i12).intValue();
                if (iIntValue2 >= 0 || iIntValue2 >= index) {
                    i29 = i10;
                    i30 = i38;
                } else {
                    int iSpanOf = lazyGridMeasuredLineProvider.spanOf(iIntValue2);
                    i30 = i38;
                    i29 = i10;
                    LazyGridMeasuredItem lazyGridMeasuredItemMo1040getAndMeasurehBUhpc = lazyGridMeasuredItemProvider.mo1040getAndMeasurehBUhpc(iIntValue2, 0, iSpanOf, lazyGridMeasuredLineProvider.m1078childConstraintsJhjzzOo$foundation_release(0, iSpanOf));
                    ArrayList arrayList = listEmptyList == null ? new ArrayList() : listEmptyList;
                    arrayList.add(lazyGridMeasuredItemMo1040getAndMeasurehBUhpc);
                    listEmptyList = arrayList;
                }
                i12++;
                i41 = i41;
                arrayDeque2 = arrayDeque2;
                i10 = i29;
                f2 = f2;
                size = size;
                i38 = i30;
                index2 = i50;
            }
            int i51 = index2;
            float f6 = f2;
            arrayDeque = arrayDeque2;
            i13 = i10;
            int i52 = i38;
            int i53 = i41;
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            list2 = (List) arrayDeque;
            int i54 = index;
            listLinesRetainedForLookahead = linesRetainedForLookahead(i51, i, lazyGridMeasuredLineProvider, z4, list2, lazyGridLayoutInfo);
            i14 = i51;
            i15 = i;
            lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
            size2 = list3.size();
            i16 = 0;
            while (i16 < size2) {
                iIntValue = list.get(i16).intValue();
                i26 = i14;
                if (i26 + 1 <= iIntValue || iIntValue >= i15) {
                    i27 = size2;
                    i28 = i16;
                } else {
                    if (z4) {
                        int size5 = listLinesRetainedForLookahead.size();
                        int i55 = 0;
                        while (true) {
                            if (i55 < size5) {
                                int i56 = i55;
                                LazyGridMeasuredItem[] items2 = listLinesRetainedForLookahead.get(i55).getItems();
                                int i57 = size5;
                                int length = items2.length;
                                int i58 = 0;
                                while (true) {
                                    if (i58 < length) {
                                        int i59 = i58;
                                        if (items2[i58].getIndex() == iIntValue) {
                                            i27 = size2;
                                            i28 = i16;
                                        } else {
                                            i58 = i59 + 1;
                                        }
                                    } else {
                                        i55 = i56 + 1;
                                        size5 = i57;
                                    }
                                }
                            }
                        }
                    }
                    int i60 = size2;
                    int iSpanOf2 = lazyGridMeasuredLineProvider2.spanOf(iIntValue);
                    i28 = i16;
                    i27 = i60;
                    LazyGridMeasuredItem lazyGridMeasuredItemMo1040getAndMeasurehBUhpc2 = lazyGridMeasuredItemProvider.mo1040getAndMeasurehBUhpc(iIntValue, 0, iSpanOf2, lazyGridMeasuredLineProvider2.m1078childConstraintsJhjzzOo$foundation_release(0, iSpanOf2));
                    if (arrayListEmptyList == null) {
                        arrayListEmptyList = new ArrayList();
                    }
                    List list4 = arrayListEmptyList;
                    list4.add(lazyGridMeasuredItemMo1040getAndMeasurehBUhpc2);
                    arrayListEmptyList = list4;
                }
                i16 = i28 + 1;
                i15 = i;
                lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
                size2 = i27;
                i14 = i26;
            }
            i17 = i14;
            if (arrayListEmptyList == null) {
                arrayListEmptyList = CollectionsKt.emptyList();
            }
            List list5 = arrayListEmptyList;
            if (i3 > 0 || i5 < 0) {
                size3 = ((Collection) arrayDeque).size();
                i18 = 0;
                while (i18 < size3) {
                    int mainAxisSizeWithSpacings4 = ((LazyGridMeasuredLine) arrayDeque.get(i18)).getMainAxisSizeWithSpacings();
                    if (i11 != 0 || mainAxisSizeWithSpacings4 > i11 || i18 == CollectionsKt.getLastIndex(list2)) {
                        break;
                    }
                    i11 -= mainAxisSizeWithSpacings4;
                    i18++;
                    lazyGridMeasuredLine2 = (LazyGridMeasuredLine) arrayDeque.get(i18);
                }
            }
            int i61 = i11;
            LazyGridMeasuredLine lazyGridMeasuredLine3 = lazyGridMeasuredLine2;
            if (z) {
                i19 = Constraints.getMaxWidth-impl(j);
            } else {
                i19 = ConstraintsKt.constrainWidth-K40F9xA(j, i13);
            }
            int i62 = i19;
            if (z) {
                i20 = ConstraintsKt.constrainHeight-K40F9xA(j, i13);
            } else {
                i20 = Constraints.getMaxHeight-impl(j);
            }
            i21 = i20;
            if (listLinesRetainedForLookahead.isEmpty()) {
                listPlus = list2;
            } else {
                listPlus = CollectionsKt.plus((Collection) arrayDeque, listLinesRetainedForLookahead);
            }
            listCalculateItemsOffsets = calculateItemsOffsets(listPlus, listEmptyList, list5, i62, i21, i13, i2, i49, z, vertical, horizontal, z2, density);
            lazyLayoutItemAnimator.onMeasured((int) f6, i62, i21, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getKeyIndexMap(), lazyGridMeasuredItemProvider, z, z4, i8, z3, i61, i13, coroutineScope, graphicsContext);
            i22 = i62;
            if (!z4) {
                jM1101getMinSizeToFitDisappearingItemsYbymL2g = lazyLayoutItemAnimator.m1101getMinSizeToFitDisappearingItemsYbymL2g();
                if (!IntSize.equals-impl0(jM1101getMinSizeToFitDisappearingItemsYbymL2g, IntSize.Companion.getZero-YbymL2g())) {
                    if (z) {
                        i23 = i21;
                    } else {
                        i23 = i22;
                    }
                    i22 = ConstraintsKt.constrainWidth-K40F9xA(j, Math.max(i22, (int) (jM1101getMinSizeToFitDisappearingItemsYbymL2g >> 32)));
                    i21 = ConstraintsKt.constrainHeight-K40F9xA(j, Math.max(i21, (int) (jM1101getMinSizeToFitDisappearingItemsYbymL2g & 4294967295L)));
                    if (z) {
                        i24 = i21;
                    } else {
                        i24 = i22;
                    }
                    if (i24 != i23) {
                        size4 = listCalculateItemsOffsets.size();
                        for (i25 = 0; i25 < size4; i25++) {
                            listCalculateItemsOffsets.get(i25).updateMainAxisLayoutSize(i24);
                        }
                    }
                }
            }
            int i63 = i22;
            int i64 = i21;
            final List listApplyStickyItems = LazyLayoutStickyItemsKt.applyStickyItems(stickyItemsPlacement, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getHeaderIndices(), i3, i4, i63, i64, new Function1<Integer, LazyGridMeasuredItem>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$stickingItems$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                public final LazyGridMeasuredItem invoke(int i65) {
                    int iSpanOf3 = lazyGridMeasuredLineProvider.spanOf(i65);
                    return lazyGridMeasuredItemProvider.mo1040getAndMeasurehBUhpc(i65, 0, iSpanOf3, lazyGridMeasuredLineProvider.m1078childConstraintsJhjzzOo$foundation_release(0, iSpanOf3));
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                    return invoke(((Number) obj).intValue());
                }
            });
            if (i17 == i - 1 && i13 <= i2) {
                z6 = false;
            }
            MeasureResult measureResult = (MeasureResult) function3.invoke(Integer.valueOf(i63), Integer.valueOf(i64), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                    invoke((Placeable.PlacementScope) obj);
                    return Unit.INSTANCE;
                }

                public final void invoke(Placeable.PlacementScope placementScope) {
                    final List<LazyGridMeasuredItem> list6 = listCalculateItemsOffsets;
                    final List<LazyGridMeasuredItem> list7 = listApplyStickyItems;
                    final boolean z9 = z4;
                    placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                            invoke((Placeable.PlacementScope) obj);
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Placeable.PlacementScope placementScope2) {
                            List<LazyGridMeasuredItem> list8 = list6;
                            boolean z10 = z9;
                            int size6 = list8.size();
                            for (int i65 = 0; i65 < size6; i65++) {
                                list8.get(i65).place(placementScope2, z10);
                            }
                            List<LazyGridMeasuredItem> list9 = list7;
                            boolean z11 = z9;
                            int size7 = list9.size();
                            for (int i66 = 0; i66 < size7; i66++) {
                                list9.get(i66).place(placementScope2, z11);
                            }
                        }
                    });
                    ObservableScopeInvalidator.m1141attachToScopeimpl(mutableState);
                }
            });
            List listUpdatedVisibleItems = LazyLayoutMeasuredItemKt.updatedVisibleItems(i54, i17, listCalculateItemsOffsets, listApplyStickyItems);
            if (z) {
                orientation = Orientation.Vertical;
            } else {
                orientation = Orientation.Horizontal;
            }
            return new LazyGridMeasureResult(lazyGridMeasuredLine3, i61, z6, f6, measureResult, f5, z8, coroutineScope, density, i8, function1, listUpdatedVisibleItems, i53, i52, i, z2, orientation, i4, i5);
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
        LazyGridMeasuredLine lazyGridMeasuredLine4 = (LazyGridMeasuredLine) arrayDeque2.first();
        lazyGridMeasuredItem = (LazyGridMeasuredItem) ArraysKt.firstOrNull(lazyGridMeasuredLine4.getItems());
        if (lazyGridMeasuredItem != null) {
            index = lazyGridMeasuredItem.getIndex();
        } else {
            index = 0;
        }
        lazyGridMeasuredLine = (LazyGridMeasuredLine) arrayDeque2.lastOrNull();
        if (lazyGridMeasuredLine != null) {
            index2 = 0;
        } else {
            index2 = 0;
        }
        List<Integer> list6 = list;
        size = list6.size();
        arrayListEmptyList = null;
        listEmptyList = null;
        i12 = 0;
        while (i12 < size) {
            int i510 = index2;
            iIntValue2 = list.get(i12).intValue();
            if (iIntValue2 >= 0) {
                i29 = i10;
                i30 = i38;
            } else {
                i29 = i10;
                i30 = i38;
            }
            i12++;
            i41 = i41;
            arrayDeque2 = arrayDeque2;
            i10 = i29;
            f2 = f2;
            size = size;
            i38 = i30;
            index2 = i510;
        }
        int i511 = index2;
        float f8 = f2;
        arrayDeque = arrayDeque2;
        i13 = i10;
        int i512 = i38;
        int i513 = i41;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        list2 = (List) arrayDeque;
        int i514 = index;
        listLinesRetainedForLookahead = linesRetainedForLookahead(i511, i, lazyGridMeasuredLineProvider, z4, list2, lazyGridLayoutInfo);
        i14 = i511;
        i15 = i;
        lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
        size2 = list6.size();
        i16 = 0;
        while (i16 < size2) {
            iIntValue = list.get(i16).intValue();
            i26 = i14;
            if (i26 + 1 <= iIntValue) {
                i27 = size2;
                i28 = i16;
            } else {
                i27 = size2;
                i28 = i16;
            }
            i16 = i28 + 1;
            i15 = i;
            lazyGridMeasuredLineProvider2 = lazyGridMeasuredLineProvider;
            size2 = i27;
            i14 = i26;
        }
        i17 = i14;
        if (arrayListEmptyList == null) {
            arrayListEmptyList = CollectionsKt.emptyList();
        }
        List list7 = arrayListEmptyList;
        if (i3 > 0) {
            size3 = ((Collection) arrayDeque).size();
            i18 = 0;
            while (i18 < size3) {
                int mainAxisSizeWithSpacings5 = ((LazyGridMeasuredLine) arrayDeque.get(i18)).getMainAxisSizeWithSpacings();
                if (i11 != 0) {
                    break;
                    break;
                }
                break;
                break;
            }
        }
        size3 = ((Collection) arrayDeque).size();
        i18 = 0;
        while (i18 < size3) {
            int mainAxisSizeWithSpacings6 = ((LazyGridMeasuredLine) arrayDeque.get(i18)).getMainAxisSizeWithSpacings();
            if (i11 != 0) {
                break;
            }
            break;
        }
        int i65 = i11;
        LazyGridMeasuredLine lazyGridMeasuredLine5 = lazyGridMeasuredLine4;
        if (z) {
            i19 = Constraints.getMaxWidth-impl(j);
        } else {
            i19 = ConstraintsKt.constrainWidth-K40F9xA(j, i13);
        }
        int i66 = i19;
        if (z) {
            i20 = ConstraintsKt.constrainHeight-K40F9xA(j, i13);
        } else {
            i20 = Constraints.getMaxHeight-impl(j);
        }
        i21 = i20;
        if (listLinesRetainedForLookahead.isEmpty()) {
            listPlus = list2;
        } else {
            listPlus = CollectionsKt.plus((Collection) arrayDeque, listLinesRetainedForLookahead);
        }
        listCalculateItemsOffsets = calculateItemsOffsets(listPlus, listEmptyList, list7, i66, i21, i13, i2, i410, z, vertical, horizontal, z2, density);
        lazyLayoutItemAnimator.onMeasured((int) f8, i66, i21, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getKeyIndexMap(), lazyGridMeasuredItemProvider, z, z4, i8, z3, i65, i13, coroutineScope, graphicsContext);
        i22 = i66;
        if (!z4) {
            jM1101getMinSizeToFitDisappearingItemsYbymL2g = lazyLayoutItemAnimator.m1101getMinSizeToFitDisappearingItemsYbymL2g();
            if (!IntSize.equals-impl0(jM1101getMinSizeToFitDisappearingItemsYbymL2g, IntSize.Companion.getZero-YbymL2g())) {
                if (z) {
                    i23 = i21;
                } else {
                    i23 = i22;
                }
                i22 = ConstraintsKt.constrainWidth-K40F9xA(j, Math.max(i22, (int) (jM1101getMinSizeToFitDisappearingItemsYbymL2g >> 32)));
                i21 = ConstraintsKt.constrainHeight-K40F9xA(j, Math.max(i21, (int) (jM1101getMinSizeToFitDisappearingItemsYbymL2g & 4294967295L)));
                if (z) {
                    i24 = i21;
                } else {
                    i24 = i22;
                }
                if (i24 != i23) {
                    size4 = listCalculateItemsOffsets.size();
                    while (i25 < size4) {
                        listCalculateItemsOffsets.get(i25).updateMainAxisLayoutSize(i24);
                    }
                }
            }
        }
        int i67 = i22;
        int i68 = i21;
        final List<LazyGridMeasuredItem> listApplyStickyItems2 = LazyLayoutStickyItemsKt.applyStickyItems(stickyItemsPlacement, listCalculateItemsOffsets, lazyGridMeasuredItemProvider.getHeaderIndices(), i3, i4, i67, i68, new Function1<Integer, LazyGridMeasuredItem>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$stickingItems$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public final LazyGridMeasuredItem invoke(int i69) {
                int iSpanOf3 = lazyGridMeasuredLineProvider.spanOf(i69);
                return lazyGridMeasuredItemProvider.mo1040getAndMeasurehBUhpc(i69, 0, iSpanOf3, lazyGridMeasuredLineProvider.m1078childConstraintsJhjzzOo$foundation_release(0, iSpanOf3));
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                return invoke(((Number) obj).intValue());
            }
        });
        if (i17 == i - 1) {
            z6 = false;
        }
        MeasureResult measureResult2 = (MeasureResult) function3.invoke(Integer.valueOf(i67), Integer.valueOf(i68), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((Placeable.PlacementScope) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(Placeable.PlacementScope placementScope) {
                final List<LazyGridMeasuredItem> list8 = listCalculateItemsOffsets;
                final List<LazyGridMeasuredItem> list9 = listApplyStickyItems2;
                final boolean z9 = z4;
                placementScope.withMotionFrameOfReferencePlacement(new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridMeasureKt$measureLazyGrid$6.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                        invoke((Placeable.PlacementScope) obj);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Placeable.PlacementScope placementScope2) {
                        List<LazyGridMeasuredItem> list10 = list8;
                        boolean z10 = z9;
                        int size6 = list10.size();
                        for (int i69 = 0; i69 < size6; i69++) {
                            list10.get(i69).place(placementScope2, z10);
                        }
                        List<LazyGridMeasuredItem> list11 = list9;
                        boolean z11 = z9;
                        int size7 = list11.size();
                        for (int i610 = 0; i610 < size7; i610++) {
                            list11.get(i610).place(placementScope2, z11);
                        }
                    }
                });
                ObservableScopeInvalidator.m1141attachToScopeimpl(mutableState);
            }
        });
        List listUpdatedVisibleItems2 = LazyLayoutMeasuredItemKt.updatedVisibleItems(i514, i17, listCalculateItemsOffsets, listApplyStickyItems2);
        if (z) {
            orientation = Orientation.Vertical;
        } else {
            orientation = Orientation.Horizontal;
        }
        return new LazyGridMeasureResult(lazyGridMeasuredLine5, i65, z6, f8, measureResult2, f7, z8, coroutineScope, density, i8, function1, listUpdatedVisibleItems2, i513, i512, i, z2, orientation, i4, i5);
    }
}
