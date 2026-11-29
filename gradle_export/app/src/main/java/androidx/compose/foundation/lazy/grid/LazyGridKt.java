package androidx.compose.foundation.lazy.grid;

import androidx.compose.foundation.CheckScrollableContainerConstraintsKt;
import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.ScrollingContainerKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.ScrollableDefaults;
import androidx.compose.foundation.internal.InlineClassHelperKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsModifierLocalKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutBeyondBoundsStateKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutKt;
import androidx.compose.foundation.lazy.layout.LazyLayoutMeasureScope;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticState;
import androidx.compose.foundation.lazy.layout.LazyLayoutSemanticsKt;
import androidx.compose.foundation.lazy.layout.ObservableScopeInvalidator;
import androidx.compose.foundation.lazy.layout.StickyItemsPlacement;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.snapshots.Snapshot;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.GraphicsContext;
import androidx.compose.ui.layout.MeasureResult;
import androidx.compose.ui.layout.Placeable;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.unit.Constraints;
import androidx.compose.ui.unit.ConstraintsKt;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.IntOffset;
import androidx.mediarouter.media.MediaRouterJellybean;
import androidx.profileinstaller.ProfileVerifier;
import com.facebook.internal.ServerProtocol;
import com.ibm.icu.impl.RBBIDataWrapper;
import com.ibm.icu.impl.UCharacterProperty;
import com.ibm.icu.impl.coll.CollationFastLatin;
import java.util.ArrayList;
import java.util.List;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.CoroutineScope;
import net.zetetic.database.sqlcipher.SQLiteDatabase;

/* JADX INFO: compiled from: LazyGrid.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0082\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0088\u0001\u0010\u0000\u001a\u00020\u00012\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000b2\b\b\u0002\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000b2\b\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0017\u0010\u0016\u001a\u0013\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00010\u0017¢\u0006\u0002\b\u0019H\u0001¢\u0006\u0002\u0010\u001a\u001a\u0088\u0001\u0010\u001b\u001a\u0019\u0012\u0004\u0012\u00020\u001d\u0012\u0004\u0012\u00020\u001e\u0012\u0004\u0012\u00020\u001f0\u001c¢\u0006\u0002\b\u00192\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\"0!2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000b2\b\u0010\u0014\u001a\u0004\u0018\u00010\u00152\b\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010(H\u0003¢\u0006\u0002\u0010)¨\u0006*"}, d2 = {"LazyGrid", "", "modifier", "Landroidx/compose/ui/Modifier;", ServerProtocol.DIALOG_PARAM_STATE, "Landroidx/compose/foundation/lazy/grid/LazyGridState;", "slots", "Landroidx/compose/foundation/lazy/grid/LazyGridSlotsProvider;", "contentPadding", "Landroidx/compose/foundation/layout/PaddingValues;", "reverseLayout", "", "isVertical", "flingBehavior", "Landroidx/compose/foundation/gestures/FlingBehavior;", "userScrollEnabled", "overscrollEffect", "Landroidx/compose/foundation/OverscrollEffect;", "verticalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Vertical;", "horizontalArrangement", "Landroidx/compose/foundation/layout/Arrangement$Horizontal;", "content", "Lkotlin/Function1;", "Landroidx/compose/foundation/lazy/grid/LazyGridScope;", "Lkotlin/ExtensionFunctionType;", "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/lazy/grid/LazyGridState;Landroidx/compose/foundation/lazy/grid/LazyGridSlotsProvider;Landroidx/compose/foundation/layout/PaddingValues;ZZLandroidx/compose/foundation/gestures/FlingBehavior;ZLandroidx/compose/foundation/OverscrollEffect;Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;III)V", "rememberLazyGridMeasurePolicy", "Lkotlin/Function2;", "Landroidx/compose/foundation/lazy/layout/LazyLayoutMeasureScope;", "Landroidx/compose/ui/unit/Constraints;", "Landroidx/compose/ui/layout/MeasureResult;", "itemProviderLambda", "Lkotlin/Function0;", "Landroidx/compose/foundation/lazy/grid/LazyGridItemProvider;", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "graphicsContext", "Landroidx/compose/ui/graphics/GraphicsContext;", "stickyItemsScrollBehavior", "Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/foundation/lazy/grid/LazyGridState;Landroidx/compose/foundation/lazy/grid/LazyGridSlotsProvider;Landroidx/compose/foundation/layout/PaddingValues;ZZLandroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/graphics/GraphicsContext;Landroidx/compose/foundation/lazy/layout/StickyItemsPlacement;Landroidx/compose/runtime/Composer;II)Lkotlin/jvm/functions/Function2;", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class LazyGridKt {
    /* JADX WARN: Code duplicated, block: B:101:0x0121  */
    /* JADX WARN: Code duplicated, block: B:102:0x0124  */
    /* JADX WARN: Code duplicated, block: B:104:0x0128  */
    /* JADX WARN: Code duplicated, block: B:106:0x0130  */
    /* JADX WARN: Code duplicated, block: B:107:0x0133  */
    /* JADX WARN: Code duplicated, block: B:112:0x013e  */
    /* JADX WARN: Code duplicated, block: B:113:0x0145  */
    /* JADX WARN: Code duplicated, block: B:115:0x0149  */
    /* JADX WARN: Code duplicated, block: B:117:0x0151  */
    /* JADX WARN: Code duplicated, block: B:118:0x0154  */
    /* JADX WARN: Code duplicated, block: B:120:0x0159  */
    /* JADX WARN: Code duplicated, block: B:123:0x0161  */
    /* JADX WARN: Code duplicated, block: B:124:0x0164  */
    /* JADX WARN: Code duplicated, block: B:126:0x0168  */
    /* JADX WARN: Code duplicated, block: B:128:0x016e  */
    /* JADX WARN: Code duplicated, block: B:132:0x017f  */
    /* JADX WARN: Code duplicated, block: B:136:0x0188  */
    /* JADX WARN: Code duplicated, block: B:139:0x0191  */
    /* JADX WARN: Code duplicated, block: B:141:0x019d  */
    /* JADX WARN: Code duplicated, block: B:148:0x01b2 A[PHI: r2 r3 r4 r11
  0x01b2: PHI (r2v19 androidx.compose.ui.Modifier) = (r2v11 androidx.compose.ui.Modifier), (r2v22 androidx.compose.ui.Modifier) binds: [B:159:0x01d1, B:147:0x01af] A[DONT_GENERATE, DONT_INLINE]
  0x01b2: PHI (r3v18 androidx.compose.foundation.layout.PaddingValues) = (r3v5 androidx.compose.foundation.layout.PaddingValues), (r3v19 androidx.compose.foundation.layout.PaddingValues) binds: [B:159:0x01d1, B:147:0x01af] A[DONT_GENERATE, DONT_INLINE]
  0x01b2: PHI (r4v19 boolean) = (r4v13 boolean), (r4v20 boolean) binds: [B:159:0x01d1, B:147:0x01af] A[DONT_GENERATE, DONT_INLINE]
  0x01b2: PHI (r11v37 int) = (r11v23 int), (r11v38 int) binds: [B:159:0x01d1, B:147:0x01af] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:149:0x01b6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:150:0x01b8  */
    /* JADX WARN: Code duplicated, block: B:151:0x01bd  */
    /* JADX WARN: Code duplicated, block: B:153:0x01c0  */
    /* JADX WARN: Code duplicated, block: B:154:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:157:0x01ce  */
    /* JADX WARN: Code duplicated, block: B:160:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:163:0x01ea  */
    /* JADX WARN: Code duplicated, block: B:166:0x0222  */
    /* JADX WARN: Code duplicated, block: B:169:0x0269  */
    /* JADX WARN: Code duplicated, block: B:170:0x0270  */
    /* JADX WARN: Code duplicated, block: B:173:0x029d  */
    /* JADX WARN: Code duplicated, block: B:174:0x02a0  */
    /* JADX WARN: Code duplicated, block: B:177:0x02a5  */
    /* JADX WARN: Code duplicated, block: B:178:0x02c4  */
    /* JADX WARN: Code duplicated, block: B:181:0x033f  */
    /* JADX WARN: Code duplicated, block: B:183:0x0348  */
    /* JADX WARN: Code duplicated, block: B:186:0x0355  */
    /* JADX WARN: Code duplicated, block: B:188:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x0094  */
    /* JADX WARN: Code duplicated, block: B:50:0x0097  */
    /* JADX WARN: Code duplicated, block: B:52:0x009b  */
    /* JADX WARN: Code duplicated, block: B:54:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:55:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:60:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:61:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:63:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:65:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:66:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:70:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:72:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:75:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:77:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:80:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:81:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:83:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:85:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:86:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:90:0x0102  */
    /* JADX WARN: Code duplicated, block: B:91:0x0105  */
    /* JADX WARN: Code duplicated, block: B:93:0x0109  */
    /* JADX WARN: Code duplicated, block: B:95:0x0111  */
    /* JADX WARN: Code duplicated, block: B:96:0x0114  */
    public static final void LazyGrid(Modifier modifier, final LazyGridState lazyGridState, final LazyGridSlotsProvider lazyGridSlotsProvider, PaddingValues paddingValues, boolean z, final boolean z2, FlingBehavior flingBehavior, final boolean z3, final OverscrollEffect overscrollEffect, final Arrangement.Vertical vertical, final Arrangement.Horizontal horizontal, final Function1<? super LazyGridScope, Unit> function1, Composer composer, final int i, final int i2, final int i3) {
        Modifier modifier2;
        int i4;
        PaddingValues paddingValues2;
        int i5;
        boolean z4;
        int i6;
        int i7;
        FlingBehavior flingBehavior2;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        boolean z5;
        final PaddingValues paddingValues3;
        final boolean z6;
        final Modifier modifier3;
        final FlingBehavior flingBehavior3;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Modifier.Companion companion;
        PaddingValues paddingValuesM756PaddingValues0680j_4;
        boolean z7;
        FlingBehavior flingBehavior4;
        int i14;
        int i15;
        Object objRememberedValue;
        Object objConsume;
        StickyItemsPlacement stickToTopPlacement;
        Orientation orientation;
        Orientation orientation2;
        Modifier.Companion companionLazyLayoutBeyondBoundsModifier;
        int i16;
        Composer composerStartRestartGroup = composer.startRestartGroup(708740370);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(LazyGrid)P(5,9,8,1,7,4,2,10,6,11,3)83@3963L50,85@4039L51,87@4117L24,88@4189L7,89@4258L7,92@4299L403,125@5367L302,120@5198L1174:LazyGrid.kt#7791vq");
        int i17 = i3 & 1;
        if (i17 != 0) {
            i4 = i | 6;
            modifier2 = modifier;
        } else if ((i & 6) == 0) {
            modifier2 = modifier;
            i4 = (composerStartRestartGroup.changed(modifier2) ? 4 : 2) | i;
        } else {
            modifier2 = modifier;
            i4 = i;
        }
        if ((i3 & 2) != 0) {
            i4 |= 48;
        } else if ((i & 48) == 0) {
            i4 |= composerStartRestartGroup.changed(lazyGridState) ? 32 : 16;
        }
        if ((i3 & 4) != 0) {
            i4 |= CollationFastLatin.LATIN_LIMIT;
        } else if ((i & CollationFastLatin.LATIN_LIMIT) == 0) {
            i4 |= (i & 512) == 0 ? composerStartRestartGroup.changed(lazyGridSlotsProvider) : composerStartRestartGroup.changedInstance(lazyGridSlotsProvider) ? 256 : 128;
        }
        int i18 = i3 & 8;
        if (i18 == 0) {
            if ((i & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 0) {
                paddingValues2 = paddingValues;
                i4 |= composerStartRestartGroup.changed(paddingValues2) ? 2048 : 1024;
            }
            i5 = i3 & 16;
            if (i5 != 0) {
                if ((i & 24576) == 0) {
                    z4 = z;
                    if (composerStartRestartGroup.changed(z4)) {
                        i6 = 16384;
                    } else {
                        i6 = 8192;
                    }
                    i4 |= i6;
                }
                if ((i3 & 32) != 0) {
                    i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
                } else if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                    if (composerStartRestartGroup.changed(z2)) {
                        i7 = 131072;
                    } else {
                        i7 = 65536;
                    }
                    i4 |= i7;
                }
                if ((i & 1572864) == 0) {
                    flingBehavior2 = flingBehavior;
                    if ((i3 & 64) == 0 || !composerStartRestartGroup.changed(flingBehavior2)) {
                        i16 = 524288;
                    } else {
                        i16 = 1048576;
                    }
                    i4 |= i16;
                } else {
                    flingBehavior2 = flingBehavior;
                }
                if ((i3 & 128) != 0) {
                    i4 |= 12582912;
                } else if ((i & 12582912) == 0) {
                    if (composerStartRestartGroup.changed(z3)) {
                        i8 = 8388608;
                    } else {
                        i8 = 4194304;
                    }
                    i4 |= i8;
                }
                if ((i3 & 256) != 0) {
                    if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                        if (composerStartRestartGroup.changed(overscrollEffect)) {
                            i9 = 67108864;
                        } else {
                            i9 = 33554432;
                        }
                        i4 |= i9;
                    }
                    if ((i3 & 512) != 0) {
                        if ((i & 805306368) == 0) {
                            if (composerStartRestartGroup.changed(vertical)) {
                                i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                            } else {
                                i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                            }
                            i4 |= i10;
                        }
                        if ((i3 & 1024) != 0) {
                            i11 = i2 | 6;
                        } else if ((i2 & 6) == 0) {
                            if (composerStartRestartGroup.changed(horizontal)) {
                                i12 = 4;
                            } else {
                                i12 = 2;
                            }
                            i11 = i2 | i12;
                        } else {
                            i11 = i2;
                        }
                        if ((i3 & 2048) != 0) {
                            i11 |= 48;
                        } else if ((i2 & 48) == 0) {
                            i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                        }
                        i13 = i11;
                        if ((i4 & 306783379) == 306783378 || (i13 & 19) != 18) {
                            z5 = true;
                        } else {
                            z5 = false;
                        }
                        if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                            composerStartRestartGroup.startDefaults();
                            ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                            if ((i & 1) == 0 && !composerStartRestartGroup.getDefaultsInvalid()) {
                                composerStartRestartGroup.skipToGroupEnd();
                                if ((i3 & 64) != 0) {
                                    i4 &= -3670017;
                                }
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                                z7 = z4;
                                companion = modifier2;
                            } else {
                                if (i17 != 0) {
                                    companion = Modifier.INSTANCE;
                                } else {
                                    companion = modifier2;
                                }
                                if (i18 != 0) {
                                    paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                                } else {
                                    paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                                }
                                z7 = i5 == 0 ? z4 : false;
                                if ((i3 & 64) != 0) {
                                    flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                    i14 = i4 & (-3670017);
                                }
                                composerStartRestartGroup.endDefaults();
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                                }
                                i15 = (i14 >> 3) & 14;
                                Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                                int i19 = i14 >> 9;
                                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i19 & 112) | i15);
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                                objRememberedValue = composerStartRestartGroup.rememberedValue();
                                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                                }
                                CoroutineScope coroutineScope = (CoroutineScope) objRememberedValue;
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext = CompositionLocalsKt.getLocalGraphicsContext();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                Object objConsume2 = composerStartRestartGroup.consume(localGraphicsContext);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                GraphicsContext graphicsContext = (GraphicsContext) objConsume2;
                                CompositionLocal<Boolean> localScrollCaptureInProgress = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress);
                                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                                if (((Boolean) objConsume).booleanValue()) {
                                    stickToTopPlacement = null;
                                } else {
                                    stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                                }
                                Modifier modifier4 = companion;
                                int i20 = i14;
                                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope, graphicsContext, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                                PaddingValues paddingValues4 = paddingValuesM756PaddingValues0680j_4;
                                if (z2) {
                                    orientation = Orientation.Vertical;
                                } else {
                                    orientation = Orientation.Horizontal;
                                }
                                orientation2 = orientation;
                                if (z3) {
                                    composerStartRestartGroup.startReplaceGroup(-1614890700);
                                    ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                                    composerStartRestartGroup.endReplaceGroup();
                                } else {
                                    composerStartRestartGroup.startReplaceGroup(-1614595456);
                                    composerStartRestartGroup.endReplaceGroup();
                                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                                }
                                boolean z8 = z7;
                                FlingBehavior flingBehavior5 = flingBehavior4;
                                LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier4.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda, lazyLayoutSemanticStateRememberLazyGridSemanticState, orientation2, z3, z8, composerStartRestartGroup, (i19 & 57344) | ((i20 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z8, flingBehavior5, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy, composerStartRestartGroup, 0, 0);
                                composerStartRestartGroup = composerStartRestartGroup;
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                flingBehavior3 = flingBehavior5;
                                z6 = z8;
                                modifier3 = modifier4;
                                paddingValues3 = paddingValues4;
                            }
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                            composerStartRestartGroup.endDefaults();
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                            }
                            i15 = (i14 >> 3) & 14;
                            Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda2 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                            int i110 = i14 >> 9;
                            LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState2 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i110 & 112) | i15);
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                            objRememberedValue = composerStartRestartGroup.rememberedValue();
                            if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                                objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                            }
                            CoroutineScope coroutineScope2 = (CoroutineScope) objRememberedValue;
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            ProvidableCompositionLocal<GraphicsContext> localGraphicsContext2 = CompositionLocalsKt.getLocalGraphicsContext();
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                            Object objConsume3 = composerStartRestartGroup.consume(localGraphicsContext2);
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            GraphicsContext graphicsContext2 = (GraphicsContext) objConsume3;
                            CompositionLocal<Boolean> localScrollCaptureInProgress2 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                            objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress2);
                            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                            if (((Boolean) objConsume).booleanValue()) {
                                stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                            } else {
                                stickToTopPlacement = null;
                            }
                            Modifier modifier5 = companion;
                            int i21 = i14;
                            Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy2 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda2, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope2, graphicsContext2, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                            PaddingValues paddingValues5 = paddingValuesM756PaddingValues0680j_4;
                            if (z2) {
                                orientation = Orientation.Vertical;
                            } else {
                                orientation = Orientation.Horizontal;
                            }
                            orientation2 = orientation;
                            if (z3) {
                                composerStartRestartGroup.startReplaceGroup(-1614890700);
                                ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                                companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                                composerStartRestartGroup.endReplaceGroup();
                            } else {
                                composerStartRestartGroup.startReplaceGroup(-1614595456);
                                composerStartRestartGroup.endReplaceGroup();
                                companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                            }
                            boolean z9 = z7;
                            FlingBehavior flingBehavior6 = flingBehavior4;
                            LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda2, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier5.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda2, lazyLayoutSemanticStateRememberLazyGridSemanticState2, orientation2, z3, z9, composerStartRestartGroup, (i110 & 57344) | ((i21 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z9, flingBehavior6, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy2, composerStartRestartGroup, 0, 0);
                            composerStartRestartGroup = composerStartRestartGroup;
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                            flingBehavior3 = flingBehavior6;
                            z6 = z9;
                            modifier3 = modifier5;
                            paddingValues3 = paddingValues5;
                        } else {
                            composerStartRestartGroup.skipToGroupEnd();
                            paddingValues3 = paddingValues2;
                            z6 = z4;
                            modifier3 = modifier2;
                            flingBehavior3 = flingBehavior2;
                        }
                        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                        if (scopeUpdateScopeEndRestartGroup != null) {
                            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                /* JADX WARN: Multi-variable type inference failed */
                                {
                                    super(2);
                                }

                                @Override // kotlin.jvm.functions.Function2
                                public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                                    invoke(composer2, num.intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(Composer composer2, int i22) {
                                    LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                                }
                            });
                        }
                    }
                    i4 |= 805306368;
                    if ((i3 & 1024) != 0) {
                        i11 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(horizontal)) {
                            i12 = 4;
                        } else {
                            i12 = 2;
                        }
                        i11 = i2 | i12;
                    } else {
                        i11 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i11 |= 48;
                    } else if ((i2 & 48) == 0) {
                        i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                    }
                    i13 = i11;
                    if ((i4 & 306783379) == 306783378) {
                        z5 = true;
                    } else {
                        z5 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                        if ((i & 1) == 0) {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        } else {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                        }
                        i15 = (i14 >> 3) & 14;
                        Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda3 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                        int i111 = i14 >> 9;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState3 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i111 & 112) | i15);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        CoroutineScope coroutineScope3 = (CoroutineScope) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext3 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume4 = composerStartRestartGroup.consume(localGraphicsContext3);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        GraphicsContext graphicsContext3 = (GraphicsContext) objConsume4;
                        CompositionLocal<Boolean> localScrollCaptureInProgress3 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress3);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        if (((Boolean) objConsume).booleanValue()) {
                            stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                        } else {
                            stickToTopPlacement = null;
                        }
                        Modifier modifier6 = companion;
                        int i22 = i14;
                        Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy3 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda3, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope3, graphicsContext3, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                        PaddingValues paddingValues6 = paddingValuesM756PaddingValues0680j_4;
                        if (z2) {
                            orientation = Orientation.Vertical;
                        } else {
                            orientation = Orientation.Horizontal;
                        }
                        orientation2 = orientation;
                        if (z3) {
                            composerStartRestartGroup.startReplaceGroup(-1614890700);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(-1614595456);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z10 = z7;
                        FlingBehavior flingBehavior7 = flingBehavior4;
                        LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda3, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier6.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda3, lazyLayoutSemanticStateRememberLazyGridSemanticState3, orientation2, z3, z10, composerStartRestartGroup, (i111 & 57344) | ((i22 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z10, flingBehavior7, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy3, composerStartRestartGroup, 0, 0);
                        composerStartRestartGroup = composerStartRestartGroup;
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        flingBehavior3 = flingBehavior7;
                        z6 = z10;
                        modifier3 = modifier6;
                        paddingValues3 = paddingValues6;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        paddingValues3 = paddingValues2;
                        z6 = z4;
                        modifier3 = modifier2;
                        flingBehavior3 = flingBehavior2;
                    }
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                                invoke(composer2, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer2, int i23) {
                                LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= RBBIDataWrapper.FORMAT_VERSION;
                if ((i3 & 512) != 0) {
                    if ((i & 805306368) == 0) {
                        if (composerStartRestartGroup.changed(vertical)) {
                            i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                        } else {
                            i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                        }
                        i4 |= i10;
                    }
                    if ((i3 & 1024) != 0) {
                        i11 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(horizontal)) {
                            i12 = 4;
                        } else {
                            i12 = 2;
                        }
                        i11 = i2 | i12;
                    } else {
                        i11 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i11 |= 48;
                    } else if ((i2 & 48) == 0) {
                        i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                    }
                    i13 = i11;
                    if ((i4 & 306783379) == 306783378) {
                        z5 = true;
                    } else {
                        z5 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                        if ((i & 1) == 0) {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        } else {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                        }
                        i15 = (i14 >> 3) & 14;
                        Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda4 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                        int i112 = i14 >> 9;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState4 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i112 & 112) | i15);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        CoroutineScope coroutineScope4 = (CoroutineScope) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext4 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume5 = composerStartRestartGroup.consume(localGraphicsContext4);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        GraphicsContext graphicsContext4 = (GraphicsContext) objConsume5;
                        CompositionLocal<Boolean> localScrollCaptureInProgress4 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress4);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        if (((Boolean) objConsume).booleanValue()) {
                            stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                        } else {
                            stickToTopPlacement = null;
                        }
                        Modifier modifier7 = companion;
                        int i23 = i14;
                        Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy4 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda4, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope4, graphicsContext4, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                        PaddingValues paddingValues7 = paddingValuesM756PaddingValues0680j_4;
                        if (z2) {
                            orientation = Orientation.Vertical;
                        } else {
                            orientation = Orientation.Horizontal;
                        }
                        orientation2 = orientation;
                        if (z3) {
                            composerStartRestartGroup.startReplaceGroup(-1614890700);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(-1614595456);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z11 = z7;
                        FlingBehavior flingBehavior8 = flingBehavior4;
                        LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda4, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier7.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda4, lazyLayoutSemanticStateRememberLazyGridSemanticState4, orientation2, z3, z11, composerStartRestartGroup, (i112 & 57344) | ((i23 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z11, flingBehavior8, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy4, composerStartRestartGroup, 0, 0);
                        composerStartRestartGroup = composerStartRestartGroup;
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        flingBehavior3 = flingBehavior8;
                        z6 = z11;
                        modifier3 = modifier7;
                        paddingValues3 = paddingValues7;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        paddingValues3 = paddingValues2;
                        z6 = z4;
                        modifier3 = modifier2;
                        flingBehavior3 = flingBehavior2;
                    }
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                                invoke(composer2, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer2, int i24) {
                                LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= 805306368;
                if ((i3 & 1024) != 0) {
                    i11 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i12 = 4;
                    } else {
                        i12 = 2;
                    }
                    i11 = i2 | i12;
                } else {
                    i11 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i11 |= 48;
                } else if ((i2 & 48) == 0) {
                    i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                }
                i13 = i11;
                if ((i4 & 306783379) == 306783378) {
                    z5 = true;
                } else {
                    z5 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                    if ((i & 1) == 0) {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    } else {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                    }
                    i15 = (i14 >> 3) & 14;
                    Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda5 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                    int i113 = i14 >> 9;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState5 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i113 & 112) | i15);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    CoroutineScope coroutineScope5 = (CoroutineScope) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext5 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume6 = composerStartRestartGroup.consume(localGraphicsContext5);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    GraphicsContext graphicsContext5 = (GraphicsContext) objConsume6;
                    CompositionLocal<Boolean> localScrollCaptureInProgress5 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress5);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    if (((Boolean) objConsume).booleanValue()) {
                        stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                    } else {
                        stickToTopPlacement = null;
                    }
                    Modifier modifier8 = companion;
                    int i24 = i14;
                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy5 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda5, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope5, graphicsContext5, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                    PaddingValues paddingValues8 = paddingValuesM756PaddingValues0680j_4;
                    if (z2) {
                        orientation = Orientation.Vertical;
                    } else {
                        orientation = Orientation.Horizontal;
                    }
                    orientation2 = orientation;
                    if (z3) {
                        composerStartRestartGroup.startReplaceGroup(-1614890700);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(-1614595456);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z12 = z7;
                    FlingBehavior flingBehavior9 = flingBehavior4;
                    LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda5, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier8.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda5, lazyLayoutSemanticStateRememberLazyGridSemanticState5, orientation2, z3, z12, composerStartRestartGroup, (i113 & 57344) | ((i24 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z12, flingBehavior9, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy5, composerStartRestartGroup, 0, 0);
                    composerStartRestartGroup = composerStartRestartGroup;
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    flingBehavior3 = flingBehavior9;
                    z6 = z12;
                    modifier3 = modifier8;
                    paddingValues3 = paddingValues8;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    paddingValues3 = paddingValues2;
                    z6 = z4;
                    modifier3 = modifier2;
                    flingBehavior3 = flingBehavior2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                            invoke(composer2, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i25) {
                            LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 24576;
            z4 = z;
            if ((i3 & 32) != 0) {
                i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(z2)) {
                    i7 = 131072;
                } else {
                    i7 = 65536;
                }
                i4 |= i7;
            }
            if ((i & 1572864) == 0) {
                flingBehavior2 = flingBehavior;
                if ((i3 & 64) == 0) {
                    i16 = 524288;
                } else {
                    i16 = 524288;
                }
                i4 |= i16;
            } else {
                flingBehavior2 = flingBehavior;
            }
            if ((i3 & 128) != 0) {
                i4 |= 12582912;
            } else if ((i & 12582912) == 0) {
                if (composerStartRestartGroup.changed(z3)) {
                    i8 = 8388608;
                } else {
                    i8 = 4194304;
                }
                i4 |= i8;
            }
            if ((i3 & 256) != 0) {
                if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changed(overscrollEffect)) {
                        i9 = 67108864;
                    } else {
                        i9 = 33554432;
                    }
                    i4 |= i9;
                }
                if ((i3 & 512) != 0) {
                    if ((i & 805306368) == 0) {
                        if (composerStartRestartGroup.changed(vertical)) {
                            i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                        } else {
                            i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                        }
                        i4 |= i10;
                    }
                    if ((i3 & 1024) != 0) {
                        i11 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(horizontal)) {
                            i12 = 4;
                        } else {
                            i12 = 2;
                        }
                        i11 = i2 | i12;
                    } else {
                        i11 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i11 |= 48;
                    } else if ((i2 & 48) == 0) {
                        i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                    }
                    i13 = i11;
                    if ((i4 & 306783379) == 306783378) {
                        z5 = true;
                    } else {
                        z5 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                        if ((i & 1) == 0) {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        } else {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                        }
                        i15 = (i14 >> 3) & 14;
                        Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda6 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                        int i114 = i14 >> 9;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState6 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i114 & 112) | i15);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        CoroutineScope coroutineScope6 = (CoroutineScope) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext6 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume7 = composerStartRestartGroup.consume(localGraphicsContext6);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        GraphicsContext graphicsContext6 = (GraphicsContext) objConsume7;
                        CompositionLocal<Boolean> localScrollCaptureInProgress6 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress6);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        if (((Boolean) objConsume).booleanValue()) {
                            stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                        } else {
                            stickToTopPlacement = null;
                        }
                        Modifier modifier9 = companion;
                        int i25 = i14;
                        Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy6 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda6, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope6, graphicsContext6, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                        PaddingValues paddingValues9 = paddingValuesM756PaddingValues0680j_4;
                        if (z2) {
                            orientation = Orientation.Vertical;
                        } else {
                            orientation = Orientation.Horizontal;
                        }
                        orientation2 = orientation;
                        if (z3) {
                            composerStartRestartGroup.startReplaceGroup(-1614890700);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(-1614595456);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z13 = z7;
                        FlingBehavior flingBehavior10 = flingBehavior4;
                        LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda6, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier9.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda6, lazyLayoutSemanticStateRememberLazyGridSemanticState6, orientation2, z3, z13, composerStartRestartGroup, (i114 & 57344) | ((i25 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z13, flingBehavior10, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy6, composerStartRestartGroup, 0, 0);
                        composerStartRestartGroup = composerStartRestartGroup;
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        flingBehavior3 = flingBehavior10;
                        z6 = z13;
                        modifier3 = modifier9;
                        paddingValues3 = paddingValues9;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        paddingValues3 = paddingValues2;
                        z6 = z4;
                        modifier3 = modifier2;
                        flingBehavior3 = flingBehavior2;
                    }
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                                invoke(composer2, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer2, int i26) {
                                LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= 805306368;
                if ((i3 & 1024) != 0) {
                    i11 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i12 = 4;
                    } else {
                        i12 = 2;
                    }
                    i11 = i2 | i12;
                } else {
                    i11 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i11 |= 48;
                } else if ((i2 & 48) == 0) {
                    i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                }
                i13 = i11;
                if ((i4 & 306783379) == 306783378) {
                    z5 = true;
                } else {
                    z5 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                    if ((i & 1) == 0) {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    } else {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                    }
                    i15 = (i14 >> 3) & 14;
                    Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda7 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                    int i115 = i14 >> 9;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState7 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i115 & 112) | i15);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    CoroutineScope coroutineScope7 = (CoroutineScope) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext7 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume8 = composerStartRestartGroup.consume(localGraphicsContext7);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    GraphicsContext graphicsContext7 = (GraphicsContext) objConsume8;
                    CompositionLocal<Boolean> localScrollCaptureInProgress7 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress7);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    if (((Boolean) objConsume).booleanValue()) {
                        stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                    } else {
                        stickToTopPlacement = null;
                    }
                    Modifier modifier10 = companion;
                    int i26 = i14;
                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy7 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda7, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope7, graphicsContext7, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                    PaddingValues paddingValues10 = paddingValuesM756PaddingValues0680j_4;
                    if (z2) {
                        orientation = Orientation.Vertical;
                    } else {
                        orientation = Orientation.Horizontal;
                    }
                    orientation2 = orientation;
                    if (z3) {
                        composerStartRestartGroup.startReplaceGroup(-1614890700);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(-1614595456);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z14 = z7;
                    FlingBehavior flingBehavior11 = flingBehavior4;
                    LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda7, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier10.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda7, lazyLayoutSemanticStateRememberLazyGridSemanticState7, orientation2, z3, z14, composerStartRestartGroup, (i115 & 57344) | ((i26 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z14, flingBehavior11, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy7, composerStartRestartGroup, 0, 0);
                    composerStartRestartGroup = composerStartRestartGroup;
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    flingBehavior3 = flingBehavior11;
                    z6 = z14;
                    modifier3 = modifier10;
                    paddingValues3 = paddingValues10;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    paddingValues3 = paddingValues2;
                    z6 = z4;
                    modifier3 = modifier2;
                    flingBehavior3 = flingBehavior2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                            invoke(composer2, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i27) {
                            LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= RBBIDataWrapper.FORMAT_VERSION;
            if ((i3 & 512) != 0) {
                if ((i & 805306368) == 0) {
                    if (composerStartRestartGroup.changed(vertical)) {
                        i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                    } else {
                        i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                    }
                    i4 |= i10;
                }
                if ((i3 & 1024) != 0) {
                    i11 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i12 = 4;
                    } else {
                        i12 = 2;
                    }
                    i11 = i2 | i12;
                } else {
                    i11 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i11 |= 48;
                } else if ((i2 & 48) == 0) {
                    i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                }
                i13 = i11;
                if ((i4 & 306783379) == 306783378) {
                    z5 = true;
                } else {
                    z5 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                    if ((i & 1) == 0) {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    } else {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                    }
                    i15 = (i14 >> 3) & 14;
                    Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda8 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                    int i116 = i14 >> 9;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState8 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i116 & 112) | i15);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    CoroutineScope coroutineScope8 = (CoroutineScope) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext8 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume9 = composerStartRestartGroup.consume(localGraphicsContext8);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    GraphicsContext graphicsContext8 = (GraphicsContext) objConsume9;
                    CompositionLocal<Boolean> localScrollCaptureInProgress8 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress8);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    if (((Boolean) objConsume).booleanValue()) {
                        stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                    } else {
                        stickToTopPlacement = null;
                    }
                    Modifier modifier11 = companion;
                    int i27 = i14;
                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy8 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda8, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope8, graphicsContext8, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                    PaddingValues paddingValues11 = paddingValuesM756PaddingValues0680j_4;
                    if (z2) {
                        orientation = Orientation.Vertical;
                    } else {
                        orientation = Orientation.Horizontal;
                    }
                    orientation2 = orientation;
                    if (z3) {
                        composerStartRestartGroup.startReplaceGroup(-1614890700);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(-1614595456);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z15 = z7;
                    FlingBehavior flingBehavior12 = flingBehavior4;
                    LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda8, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier11.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda8, lazyLayoutSemanticStateRememberLazyGridSemanticState8, orientation2, z3, z15, composerStartRestartGroup, (i116 & 57344) | ((i27 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z15, flingBehavior12, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy8, composerStartRestartGroup, 0, 0);
                    composerStartRestartGroup = composerStartRestartGroup;
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    flingBehavior3 = flingBehavior12;
                    z6 = z15;
                    modifier3 = modifier11;
                    paddingValues3 = paddingValues11;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    paddingValues3 = paddingValues2;
                    z6 = z4;
                    modifier3 = modifier2;
                    flingBehavior3 = flingBehavior2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                            invoke(composer2, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i28) {
                            LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 805306368;
            if ((i3 & 1024) != 0) {
                i11 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(horizontal)) {
                    i12 = 4;
                } else {
                    i12 = 2;
                }
                i11 = i2 | i12;
            } else {
                i11 = i2;
            }
            if ((i3 & 2048) != 0) {
                i11 |= 48;
            } else if ((i2 & 48) == 0) {
                i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
            }
            i13 = i11;
            if ((i4 & 306783379) == 306783378) {
                z5 = true;
            } else {
                z5 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                if ((i & 1) == 0) {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                } else {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                }
                i15 = (i14 >> 3) & 14;
                Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda9 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                int i117 = i14 >> 9;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState9 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i117 & 112) | i15);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                CoroutineScope coroutineScope9 = (CoroutineScope) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext9 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume10 = composerStartRestartGroup.consume(localGraphicsContext9);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                GraphicsContext graphicsContext9 = (GraphicsContext) objConsume10;
                CompositionLocal<Boolean> localScrollCaptureInProgress9 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress9);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                if (((Boolean) objConsume).booleanValue()) {
                    stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                } else {
                    stickToTopPlacement = null;
                }
                Modifier modifier12 = companion;
                int i28 = i14;
                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy9 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda9, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope9, graphicsContext9, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                PaddingValues paddingValues12 = paddingValuesM756PaddingValues0680j_4;
                if (z2) {
                    orientation = Orientation.Vertical;
                } else {
                    orientation = Orientation.Horizontal;
                }
                orientation2 = orientation;
                if (z3) {
                    composerStartRestartGroup.startReplaceGroup(-1614890700);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(-1614595456);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z16 = z7;
                FlingBehavior flingBehavior13 = flingBehavior4;
                LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda9, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier12.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda9, lazyLayoutSemanticStateRememberLazyGridSemanticState9, orientation2, z3, z16, composerStartRestartGroup, (i117 & 57344) | ((i28 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z16, flingBehavior13, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy9, composerStartRestartGroup, 0, 0);
                composerStartRestartGroup = composerStartRestartGroup;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                flingBehavior3 = flingBehavior13;
                z6 = z16;
                modifier3 = modifier12;
                paddingValues3 = paddingValues12;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                paddingValues3 = paddingValues2;
                z6 = z4;
                modifier3 = modifier2;
                flingBehavior3 = flingBehavior2;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                        invoke(composer2, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer2, int i29) {
                        LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= UCharacterProperty.SCRIPT_X_WITH_OTHER;
        paddingValues2 = paddingValues;
        i5 = i3 & 16;
        if (i5 != 0) {
            if ((i & 24576) == 0) {
                z4 = z;
                if (composerStartRestartGroup.changed(z4)) {
                    i6 = 16384;
                } else {
                    i6 = 8192;
                }
                i4 |= i6;
            }
            if ((i3 & 32) != 0) {
                i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
            } else if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
                if (composerStartRestartGroup.changed(z2)) {
                    i7 = 131072;
                } else {
                    i7 = 65536;
                }
                i4 |= i7;
            }
            if ((i & 1572864) == 0) {
                flingBehavior2 = flingBehavior;
                if ((i3 & 64) == 0) {
                    i16 = 524288;
                } else {
                    i16 = 524288;
                }
                i4 |= i16;
            } else {
                flingBehavior2 = flingBehavior;
            }
            if ((i3 & 128) != 0) {
                i4 |= 12582912;
            } else if ((i & 12582912) == 0) {
                if (composerStartRestartGroup.changed(z3)) {
                    i8 = 8388608;
                } else {
                    i8 = 4194304;
                }
                i4 |= i8;
            }
            if ((i3 & 256) != 0) {
                if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                    if (composerStartRestartGroup.changed(overscrollEffect)) {
                        i9 = 67108864;
                    } else {
                        i9 = 33554432;
                    }
                    i4 |= i9;
                }
                if ((i3 & 512) != 0) {
                    if ((i & 805306368) == 0) {
                        if (composerStartRestartGroup.changed(vertical)) {
                            i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                        } else {
                            i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                        }
                        i4 |= i10;
                    }
                    if ((i3 & 1024) != 0) {
                        i11 = i2 | 6;
                    } else if ((i2 & 6) == 0) {
                        if (composerStartRestartGroup.changed(horizontal)) {
                            i12 = 4;
                        } else {
                            i12 = 2;
                        }
                        i11 = i2 | i12;
                    } else {
                        i11 = i2;
                    }
                    if ((i3 & 2048) != 0) {
                        i11 |= 48;
                    } else if ((i2 & 48) == 0) {
                        i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                    }
                    i13 = i11;
                    if ((i4 & 306783379) == 306783378) {
                        z5 = true;
                    } else {
                        z5 = true;
                    }
                    if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                        composerStartRestartGroup.startDefaults();
                        ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                        if ((i & 1) == 0) {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        } else {
                            if (i17 != 0) {
                                companion = Modifier.INSTANCE;
                            } else {
                                companion = modifier2;
                            }
                            if (i18 != 0) {
                                paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                            } else {
                                paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                            }
                            if (i5 == 0) {
                            }
                            if ((i3 & 64) != 0) {
                                flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                                i14 = i4 & (-3670017);
                            } else {
                                i14 = i4;
                                flingBehavior4 = flingBehavior2;
                            }
                        }
                        composerStartRestartGroup.endDefaults();
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                        }
                        i15 = (i14 >> 3) & 14;
                        Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda10 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                        int i118 = i14 >> 9;
                        LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState10 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i118 & 112) | i15);
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                        objRememberedValue = composerStartRestartGroup.rememberedValue();
                        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                            objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                            composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                        }
                        CoroutineScope coroutineScope10 = (CoroutineScope) objRememberedValue;
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        ProvidableCompositionLocal<GraphicsContext> localGraphicsContext10 = CompositionLocalsKt.getLocalGraphicsContext();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        Object objConsume11 = composerStartRestartGroup.consume(localGraphicsContext10);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        GraphicsContext graphicsContext10 = (GraphicsContext) objConsume11;
                        CompositionLocal<Boolean> localScrollCaptureInProgress10 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                        ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                        objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress10);
                        ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                        if (((Boolean) objConsume).booleanValue()) {
                            stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                        } else {
                            stickToTopPlacement = null;
                        }
                        Modifier modifier13 = companion;
                        int i29 = i14;
                        Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy10 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda10, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope10, graphicsContext10, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                        PaddingValues paddingValues13 = paddingValuesM756PaddingValues0680j_4;
                        if (z2) {
                            orientation = Orientation.Vertical;
                        } else {
                            orientation = Orientation.Horizontal;
                        }
                        orientation2 = orientation;
                        if (z3) {
                            composerStartRestartGroup.startReplaceGroup(-1614890700);
                            ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                            companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                            composerStartRestartGroup.endReplaceGroup();
                        } else {
                            composerStartRestartGroup.startReplaceGroup(-1614595456);
                            composerStartRestartGroup.endReplaceGroup();
                            companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                        }
                        boolean z17 = z7;
                        FlingBehavior flingBehavior14 = flingBehavior4;
                        LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda10, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier13.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda10, lazyLayoutSemanticStateRememberLazyGridSemanticState10, orientation2, z3, z17, composerStartRestartGroup, (i118 & 57344) | ((i29 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z17, flingBehavior14, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy10, composerStartRestartGroup, 0, 0);
                        composerStartRestartGroup = composerStartRestartGroup;
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventEnd();
                        }
                        flingBehavior3 = flingBehavior14;
                        z6 = z17;
                        modifier3 = modifier13;
                        paddingValues3 = paddingValues13;
                    } else {
                        composerStartRestartGroup.skipToGroupEnd();
                        paddingValues3 = paddingValues2;
                        z6 = z4;
                        modifier3 = modifier2;
                        flingBehavior3 = flingBehavior2;
                    }
                    scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                    if (scopeUpdateScopeEndRestartGroup != null) {
                        scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            /* JADX WARN: Multi-variable type inference failed */
                            {
                                super(2);
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                                invoke(composer2, num.intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(Composer composer2, int i210) {
                                LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                            }
                        });
                    }
                }
                i4 |= 805306368;
                if ((i3 & 1024) != 0) {
                    i11 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i12 = 4;
                    } else {
                        i12 = 2;
                    }
                    i11 = i2 | i12;
                } else {
                    i11 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i11 |= 48;
                } else if ((i2 & 48) == 0) {
                    i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                }
                i13 = i11;
                if ((i4 & 306783379) == 306783378) {
                    z5 = true;
                } else {
                    z5 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                    if ((i & 1) == 0) {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    } else {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                    }
                    i15 = (i14 >> 3) & 14;
                    Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda11 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                    int i119 = i14 >> 9;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState11 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i119 & 112) | i15);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    CoroutineScope coroutineScope11 = (CoroutineScope) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext11 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume12 = composerStartRestartGroup.consume(localGraphicsContext11);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    GraphicsContext graphicsContext11 = (GraphicsContext) objConsume12;
                    CompositionLocal<Boolean> localScrollCaptureInProgress11 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress11);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    if (((Boolean) objConsume).booleanValue()) {
                        stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                    } else {
                        stickToTopPlacement = null;
                    }
                    Modifier modifier14 = companion;
                    int i210 = i14;
                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy11 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda11, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope11, graphicsContext11, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                    PaddingValues paddingValues14 = paddingValuesM756PaddingValues0680j_4;
                    if (z2) {
                        orientation = Orientation.Vertical;
                    } else {
                        orientation = Orientation.Horizontal;
                    }
                    orientation2 = orientation;
                    if (z3) {
                        composerStartRestartGroup.startReplaceGroup(-1614890700);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(-1614595456);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z18 = z7;
                    FlingBehavior flingBehavior15 = flingBehavior4;
                    LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda11, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier14.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda11, lazyLayoutSemanticStateRememberLazyGridSemanticState11, orientation2, z3, z18, composerStartRestartGroup, (i119 & 57344) | ((i210 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z18, flingBehavior15, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy11, composerStartRestartGroup, 0, 0);
                    composerStartRestartGroup = composerStartRestartGroup;
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    flingBehavior3 = flingBehavior15;
                    z6 = z18;
                    modifier3 = modifier14;
                    paddingValues3 = paddingValues14;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    paddingValues3 = paddingValues2;
                    z6 = z4;
                    modifier3 = modifier2;
                    flingBehavior3 = flingBehavior2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                            invoke(composer2, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i211) {
                            LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= RBBIDataWrapper.FORMAT_VERSION;
            if ((i3 & 512) != 0) {
                if ((i & 805306368) == 0) {
                    if (composerStartRestartGroup.changed(vertical)) {
                        i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                    } else {
                        i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                    }
                    i4 |= i10;
                }
                if ((i3 & 1024) != 0) {
                    i11 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i12 = 4;
                    } else {
                        i12 = 2;
                    }
                    i11 = i2 | i12;
                } else {
                    i11 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i11 |= 48;
                } else if ((i2 & 48) == 0) {
                    i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                }
                i13 = i11;
                if ((i4 & 306783379) == 306783378) {
                    z5 = true;
                } else {
                    z5 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                    if ((i & 1) == 0) {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    } else {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                    }
                    i15 = (i14 >> 3) & 14;
                    Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda12 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                    int i1110 = i14 >> 9;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState12 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i1110 & 112) | i15);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    CoroutineScope coroutineScope12 = (CoroutineScope) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext12 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume13 = composerStartRestartGroup.consume(localGraphicsContext12);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    GraphicsContext graphicsContext12 = (GraphicsContext) objConsume13;
                    CompositionLocal<Boolean> localScrollCaptureInProgress12 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress12);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    if (((Boolean) objConsume).booleanValue()) {
                        stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                    } else {
                        stickToTopPlacement = null;
                    }
                    Modifier modifier15 = companion;
                    int i211 = i14;
                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy12 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda12, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope12, graphicsContext12, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                    PaddingValues paddingValues15 = paddingValuesM756PaddingValues0680j_4;
                    if (z2) {
                        orientation = Orientation.Vertical;
                    } else {
                        orientation = Orientation.Horizontal;
                    }
                    orientation2 = orientation;
                    if (z3) {
                        composerStartRestartGroup.startReplaceGroup(-1614890700);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(-1614595456);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z19 = z7;
                    FlingBehavior flingBehavior16 = flingBehavior4;
                    LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda12, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier15.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda12, lazyLayoutSemanticStateRememberLazyGridSemanticState12, orientation2, z3, z19, composerStartRestartGroup, (i1110 & 57344) | ((i211 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z19, flingBehavior16, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy12, composerStartRestartGroup, 0, 0);
                    composerStartRestartGroup = composerStartRestartGroup;
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    flingBehavior3 = flingBehavior16;
                    z6 = z19;
                    modifier3 = modifier15;
                    paddingValues3 = paddingValues15;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    paddingValues3 = paddingValues2;
                    z6 = z4;
                    modifier3 = modifier2;
                    flingBehavior3 = flingBehavior2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                            invoke(composer2, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i212) {
                            LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 805306368;
            if ((i3 & 1024) != 0) {
                i11 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(horizontal)) {
                    i12 = 4;
                } else {
                    i12 = 2;
                }
                i11 = i2 | i12;
            } else {
                i11 = i2;
            }
            if ((i3 & 2048) != 0) {
                i11 |= 48;
            } else if ((i2 & 48) == 0) {
                i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
            }
            i13 = i11;
            if ((i4 & 306783379) == 306783378) {
                z5 = true;
            } else {
                z5 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                if ((i & 1) == 0) {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                } else {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                }
                i15 = (i14 >> 3) & 14;
                Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda13 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                int i1111 = i14 >> 9;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState13 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i1111 & 112) | i15);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                CoroutineScope coroutineScope13 = (CoroutineScope) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext13 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume14 = composerStartRestartGroup.consume(localGraphicsContext13);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                GraphicsContext graphicsContext13 = (GraphicsContext) objConsume14;
                CompositionLocal<Boolean> localScrollCaptureInProgress13 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress13);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                if (((Boolean) objConsume).booleanValue()) {
                    stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                } else {
                    stickToTopPlacement = null;
                }
                Modifier modifier16 = companion;
                int i212 = i14;
                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy13 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda13, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope13, graphicsContext13, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                PaddingValues paddingValues16 = paddingValuesM756PaddingValues0680j_4;
                if (z2) {
                    orientation = Orientation.Vertical;
                } else {
                    orientation = Orientation.Horizontal;
                }
                orientation2 = orientation;
                if (z3) {
                    composerStartRestartGroup.startReplaceGroup(-1614890700);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(-1614595456);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z110 = z7;
                FlingBehavior flingBehavior17 = flingBehavior4;
                LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda13, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier16.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda13, lazyLayoutSemanticStateRememberLazyGridSemanticState13, orientation2, z3, z110, composerStartRestartGroup, (i1111 & 57344) | ((i212 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z110, flingBehavior17, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy13, composerStartRestartGroup, 0, 0);
                composerStartRestartGroup = composerStartRestartGroup;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                flingBehavior3 = flingBehavior17;
                z6 = z110;
                modifier3 = modifier16;
                paddingValues3 = paddingValues16;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                paddingValues3 = paddingValues2;
                z6 = z4;
                modifier3 = modifier2;
                flingBehavior3 = flingBehavior2;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                        invoke(composer2, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer2, int i213) {
                        LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= 24576;
        z4 = z;
        if ((i3 & 32) != 0) {
            i4 |= ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE;
        } else if ((i & ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) == 0) {
            if (composerStartRestartGroup.changed(z2)) {
                i7 = 131072;
            } else {
                i7 = 65536;
            }
            i4 |= i7;
        }
        if ((i & 1572864) == 0) {
            flingBehavior2 = flingBehavior;
            if ((i3 & 64) == 0) {
                i16 = 524288;
            } else {
                i16 = 524288;
            }
            i4 |= i16;
        } else {
            flingBehavior2 = flingBehavior;
        }
        if ((i3 & 128) != 0) {
            i4 |= 12582912;
        } else if ((i & 12582912) == 0) {
            if (composerStartRestartGroup.changed(z3)) {
                i8 = 8388608;
            } else {
                i8 = 4194304;
            }
            i4 |= i8;
        }
        if ((i3 & 256) != 0) {
            if ((i & RBBIDataWrapper.FORMAT_VERSION) == 0) {
                if (composerStartRestartGroup.changed(overscrollEffect)) {
                    i9 = 67108864;
                } else {
                    i9 = 33554432;
                }
                i4 |= i9;
            }
            if ((i3 & 512) != 0) {
                if ((i & 805306368) == 0) {
                    if (composerStartRestartGroup.changed(vertical)) {
                        i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                    } else {
                        i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                    }
                    i4 |= i10;
                }
                if ((i3 & 1024) != 0) {
                    i11 = i2 | 6;
                } else if ((i2 & 6) == 0) {
                    if (composerStartRestartGroup.changed(horizontal)) {
                        i12 = 4;
                    } else {
                        i12 = 2;
                    }
                    i11 = i2 | i12;
                } else {
                    i11 = i2;
                }
                if ((i3 & 2048) != 0) {
                    i11 |= 48;
                } else if ((i2 & 48) == 0) {
                    i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
                }
                i13 = i11;
                if ((i4 & 306783379) == 306783378) {
                    z5 = true;
                } else {
                    z5 = true;
                }
                if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                    composerStartRestartGroup.startDefaults();
                    ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                    if ((i & 1) == 0) {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    } else {
                        if (i17 != 0) {
                            companion = Modifier.INSTANCE;
                        } else {
                            companion = modifier2;
                        }
                        if (i18 != 0) {
                            paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                        } else {
                            paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                        }
                        if (i5 == 0) {
                        }
                        if ((i3 & 64) != 0) {
                            flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                            i14 = i4 & (-3670017);
                        } else {
                            i14 = i4;
                            flingBehavior4 = flingBehavior2;
                        }
                    }
                    composerStartRestartGroup.endDefaults();
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                    }
                    i15 = (i14 >> 3) & 14;
                    Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda14 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                    int i1112 = i14 >> 9;
                    LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState14 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i1112 & 112) | i15);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                    objRememberedValue = composerStartRestartGroup.rememberedValue();
                    if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                        objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                        composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                    }
                    CoroutineScope coroutineScope14 = (CoroutineScope) objRememberedValue;
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ProvidableCompositionLocal<GraphicsContext> localGraphicsContext14 = CompositionLocalsKt.getLocalGraphicsContext();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    Object objConsume15 = composerStartRestartGroup.consume(localGraphicsContext14);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    GraphicsContext graphicsContext14 = (GraphicsContext) objConsume15;
                    CompositionLocal<Boolean> localScrollCaptureInProgress14 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                    objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress14);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    if (((Boolean) objConsume).booleanValue()) {
                        stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                    } else {
                        stickToTopPlacement = null;
                    }
                    Modifier modifier17 = companion;
                    int i213 = i14;
                    Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy14 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda14, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope14, graphicsContext14, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                    PaddingValues paddingValues17 = paddingValuesM756PaddingValues0680j_4;
                    if (z2) {
                        orientation = Orientation.Vertical;
                    } else {
                        orientation = Orientation.Horizontal;
                    }
                    orientation2 = orientation;
                    if (z3) {
                        composerStartRestartGroup.startReplaceGroup(-1614890700);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                        companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(-1614595456);
                        composerStartRestartGroup.endReplaceGroup();
                        companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                    }
                    boolean z111 = z7;
                    FlingBehavior flingBehavior18 = flingBehavior4;
                    LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda14, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier17.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda14, lazyLayoutSemanticStateRememberLazyGridSemanticState14, orientation2, z3, z111, composerStartRestartGroup, (i1112 & 57344) | ((i213 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z111, flingBehavior18, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy14, composerStartRestartGroup, 0, 0);
                    composerStartRestartGroup = composerStartRestartGroup;
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                    flingBehavior3 = flingBehavior18;
                    z6 = z111;
                    modifier3 = modifier17;
                    paddingValues3 = paddingValues17;
                } else {
                    composerStartRestartGroup.skipToGroupEnd();
                    paddingValues3 = paddingValues2;
                    z6 = z4;
                    modifier3 = modifier2;
                    flingBehavior3 = flingBehavior2;
                }
                scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                if (scopeUpdateScopeEndRestartGroup != null) {
                    scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        /* JADX WARN: Multi-variable type inference failed */
                        {
                            super(2);
                        }

                        @Override // kotlin.jvm.functions.Function2
                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                            invoke(composer2, num.intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i214) {
                            LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                        }
                    });
                }
            }
            i4 |= 805306368;
            if ((i3 & 1024) != 0) {
                i11 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(horizontal)) {
                    i12 = 4;
                } else {
                    i12 = 2;
                }
                i11 = i2 | i12;
            } else {
                i11 = i2;
            }
            if ((i3 & 2048) != 0) {
                i11 |= 48;
            } else if ((i2 & 48) == 0) {
                i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
            }
            i13 = i11;
            if ((i4 & 306783379) == 306783378) {
                z5 = true;
            } else {
                z5 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                if ((i & 1) == 0) {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                } else {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                }
                i15 = (i14 >> 3) & 14;
                Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda15 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                int i1113 = i14 >> 9;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState15 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i1113 & 112) | i15);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                CoroutineScope coroutineScope15 = (CoroutineScope) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext15 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume16 = composerStartRestartGroup.consume(localGraphicsContext15);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                GraphicsContext graphicsContext15 = (GraphicsContext) objConsume16;
                CompositionLocal<Boolean> localScrollCaptureInProgress15 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress15);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                if (((Boolean) objConsume).booleanValue()) {
                    stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                } else {
                    stickToTopPlacement = null;
                }
                Modifier modifier18 = companion;
                int i214 = i14;
                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy15 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda15, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope15, graphicsContext15, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                PaddingValues paddingValues18 = paddingValuesM756PaddingValues0680j_4;
                if (z2) {
                    orientation = Orientation.Vertical;
                } else {
                    orientation = Orientation.Horizontal;
                }
                orientation2 = orientation;
                if (z3) {
                    composerStartRestartGroup.startReplaceGroup(-1614890700);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(-1614595456);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z112 = z7;
                FlingBehavior flingBehavior19 = flingBehavior4;
                LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda15, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier18.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda15, lazyLayoutSemanticStateRememberLazyGridSemanticState15, orientation2, z3, z112, composerStartRestartGroup, (i1113 & 57344) | ((i214 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z112, flingBehavior19, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy15, composerStartRestartGroup, 0, 0);
                composerStartRestartGroup = composerStartRestartGroup;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                flingBehavior3 = flingBehavior19;
                z6 = z112;
                modifier3 = modifier18;
                paddingValues3 = paddingValues18;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                paddingValues3 = paddingValues2;
                z6 = z4;
                modifier3 = modifier2;
                flingBehavior3 = flingBehavior2;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                        invoke(composer2, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer2, int i215) {
                        LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= RBBIDataWrapper.FORMAT_VERSION;
        if ((i3 & 512) != 0) {
            if ((i & 805306368) == 0) {
                if (composerStartRestartGroup.changed(vertical)) {
                    i10 = SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING;
                } else {
                    i10 = SQLiteDatabase.CREATE_IF_NECESSARY;
                }
                i4 |= i10;
            }
            if ((i3 & 1024) != 0) {
                i11 = i2 | 6;
            } else if ((i2 & 6) == 0) {
                if (composerStartRestartGroup.changed(horizontal)) {
                    i12 = 4;
                } else {
                    i12 = 2;
                }
                i11 = i2 | i12;
            } else {
                i11 = i2;
            }
            if ((i3 & 2048) != 0) {
                i11 |= 48;
            } else if ((i2 & 48) == 0) {
                i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
            }
            i13 = i11;
            if ((i4 & 306783379) == 306783378) {
                z5 = true;
            } else {
                z5 = true;
            }
            if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
                composerStartRestartGroup.startDefaults();
                ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
                if ((i & 1) == 0) {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                } else {
                    if (i17 != 0) {
                        companion = Modifier.INSTANCE;
                    } else {
                        companion = modifier2;
                    }
                    if (i18 != 0) {
                        paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                    } else {
                        paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                    }
                    if (i5 == 0) {
                    }
                    if ((i3 & 64) != 0) {
                        flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                        i14 = i4 & (-3670017);
                    } else {
                        i14 = i4;
                        flingBehavior4 = flingBehavior2;
                    }
                }
                composerStartRestartGroup.endDefaults();
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
                }
                i15 = (i14 >> 3) & 14;
                Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda16 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
                int i1114 = i14 >> 9;
                LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState16 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i1114 & 112) | i15);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                objRememberedValue = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue);
                }
                CoroutineScope coroutineScope16 = (CoroutineScope) objRememberedValue;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ProvidableCompositionLocal<GraphicsContext> localGraphicsContext16 = CompositionLocalsKt.getLocalGraphicsContext();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object objConsume17 = composerStartRestartGroup.consume(localGraphicsContext16);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                GraphicsContext graphicsContext16 = (GraphicsContext) objConsume17;
                CompositionLocal<Boolean> localScrollCaptureInProgress16 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress16);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                if (((Boolean) objConsume).booleanValue()) {
                    stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
                } else {
                    stickToTopPlacement = null;
                }
                Modifier modifier19 = companion;
                int i215 = i14;
                Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy16 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda16, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope16, graphicsContext16, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
                PaddingValues paddingValues19 = paddingValuesM756PaddingValues0680j_4;
                if (z2) {
                    orientation = Orientation.Vertical;
                } else {
                    orientation = Orientation.Horizontal;
                }
                orientation2 = orientation;
                if (z3) {
                    composerStartRestartGroup.startReplaceGroup(-1614890700);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                    companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    composerStartRestartGroup.startReplaceGroup(-1614595456);
                    composerStartRestartGroup.endReplaceGroup();
                    companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
                }
                boolean z113 = z7;
                FlingBehavior flingBehavior110 = flingBehavior4;
                LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda16, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier19.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda16, lazyLayoutSemanticStateRememberLazyGridSemanticState16, orientation2, z3, z113, composerStartRestartGroup, (i1114 & 57344) | ((i215 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z113, flingBehavior110, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy16, composerStartRestartGroup, 0, 0);
                composerStartRestartGroup = composerStartRestartGroup;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                flingBehavior3 = flingBehavior110;
                z6 = z113;
                modifier3 = modifier19;
                paddingValues3 = paddingValues19;
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                paddingValues3 = paddingValues2;
                z6 = z4;
                modifier3 = modifier2;
                flingBehavior3 = flingBehavior2;
            }
            scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup != null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                        invoke(composer2, num.intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(Composer composer2, int i216) {
                        LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                    }
                });
            }
        }
        i4 |= 805306368;
        if ((i3 & 1024) != 0) {
            i11 = i2 | 6;
        } else if ((i2 & 6) == 0) {
            if (composerStartRestartGroup.changed(horizontal)) {
                i12 = 4;
            } else {
                i12 = 2;
            }
            i11 = i2 | i12;
        } else {
            i11 = i2;
        }
        if ((i3 & 2048) != 0) {
            i11 |= 48;
        } else if ((i2 & 48) == 0) {
            i11 |= composerStartRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        i13 = i11;
        if ((i4 & 306783379) == 306783378) {
            z5 = true;
        } else {
            z5 = true;
        }
        if (composerStartRestartGroup.shouldExecute(z5, i4 & 1)) {
            composerStartRestartGroup.startDefaults();
            ComposerKt.sourceInformation(composerStartRestartGroup, "71@3432L15");
            if ((i & 1) == 0) {
                if (i17 != 0) {
                    companion = Modifier.INSTANCE;
                } else {
                    companion = modifier2;
                }
                if (i18 != 0) {
                    paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                } else {
                    paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                }
                if (i5 == 0) {
                }
                if ((i3 & 64) != 0) {
                    flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                    i14 = i4 & (-3670017);
                } else {
                    i14 = i4;
                    flingBehavior4 = flingBehavior2;
                }
            } else {
                if (i17 != 0) {
                    companion = Modifier.INSTANCE;
                } else {
                    companion = modifier2;
                }
                if (i18 != 0) {
                    paddingValuesM756PaddingValues0680j_4 = PaddingKt.m756PaddingValues0680j_4(Dp.m6822constructorimpl(0));
                } else {
                    paddingValuesM756PaddingValues0680j_4 = paddingValues2;
                }
                if (i5 == 0) {
                }
                if ((i3 & 64) != 0) {
                    flingBehavior4 = ScrollableDefaults.INSTANCE.flingBehavior(composerStartRestartGroup, 6);
                    i14 = i4 & (-3670017);
                } else {
                    i14 = i4;
                    flingBehavior4 = flingBehavior2;
                }
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(708740370, i14, i13, "androidx.compose.foundation.lazy.grid.LazyGrid (LazyGrid.kt:82)");
            }
            i15 = (i14 >> 3) & 14;
            Function0<LazyGridItemProvider> function0RememberLazyGridItemProviderLambda17 = LazyGridItemProviderKt.rememberLazyGridItemProviderLambda(lazyGridState, function1, composerStartRestartGroup, (i13 & 112) | i15);
            int i1115 = i14 >> 9;
            LazyLayoutSemanticState lazyLayoutSemanticStateRememberLazyGridSemanticState17 = LazySemanticsKt.rememberLazyGridSemanticState(lazyGridState, z7, composerStartRestartGroup, (i1115 & 112) | i15);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
            objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            CoroutineScope coroutineScope17 = (CoroutineScope) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ProvidableCompositionLocal<GraphicsContext> localGraphicsContext17 = CompositionLocalsKt.getLocalGraphicsContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume18 = composerStartRestartGroup.consume(localGraphicsContext17);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            GraphicsContext graphicsContext17 = (GraphicsContext) objConsume18;
            CompositionLocal<Boolean> localScrollCaptureInProgress17 = CompositionLocalsKt.getLocalScrollCaptureInProgress();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            objConsume = composerStartRestartGroup.consume(localScrollCaptureInProgress17);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (((Boolean) objConsume).booleanValue()) {
                stickToTopPlacement = StickyItemsPlacement.INSTANCE.getStickToTopPlacement();
            } else {
                stickToTopPlacement = null;
            }
            Modifier modifier110 = companion;
            int i216 = i14;
            Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2RememberLazyGridMeasurePolicy17 = rememberLazyGridMeasurePolicy(function0RememberLazyGridItemProviderLambda17, lazyGridState, lazyGridSlotsProvider, paddingValuesM756PaddingValues0680j_4, z7, z2, horizontal, vertical, coroutineScope17, graphicsContext17, stickToTopPlacement, composerStartRestartGroup, (524272 & i14) | ((i13 << 18) & 3670016) | ((i14 >> 6) & 29360128), 0);
            PaddingValues paddingValues110 = paddingValuesM756PaddingValues0680j_4;
            if (z2) {
                orientation = Orientation.Vertical;
            } else {
                orientation = Orientation.Horizontal;
            }
            orientation2 = orientation;
            if (z3) {
                composerStartRestartGroup.startReplaceGroup(-1614890700);
                ComposerKt.sourceInformation(composerStartRestartGroup, "111@4933L48");
                companionLazyLayoutBeyondBoundsModifier = LazyLayoutBeyondBoundsModifierLocalKt.lazyLayoutBeyondBoundsModifier(Modifier.INSTANCE, LazyGridBeyondBoundsModifierKt.rememberLazyGridBeyondBoundsState(lazyGridState, composerStartRestartGroup, i15), lazyGridState.getBeyondBoundsInfo(), z7, orientation2);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(-1614595456);
                composerStartRestartGroup.endReplaceGroup();
                companionLazyLayoutBeyondBoundsModifier = Modifier.INSTANCE;
            }
            boolean z114 = z7;
            FlingBehavior flingBehavior111 = flingBehavior4;
            LazyLayoutKt.LazyLayout(function0RememberLazyGridItemProviderLambda17, ScrollingContainerKt.scrollingContainer(LazyLayoutSemanticsKt.lazyLayoutSemantics(modifier110.then(lazyGridState.getRemeasurementModifier()).then(lazyGridState.getAwaitLayoutModifier()), function0RememberLazyGridItemProviderLambda17, lazyLayoutSemanticStateRememberLazyGridSemanticState17, orientation2, z3, z114, composerStartRestartGroup, (i1115 & 57344) | ((i216 << 3) & 458752)).then(companionLazyLayoutBeyondBoundsModifier).then(lazyGridState.getItemAnimator$foundation_release().getModifier()), lazyGridState, orientation2, z3, z114, flingBehavior111, lazyGridState.getInternalInteractionSource(), false, overscrollEffect, (256 & 256) != 0 ? null : null), lazyGridState.getPrefetchState(), function2RememberLazyGridMeasurePolicy17, composerStartRestartGroup, 0, 0);
            composerStartRestartGroup = composerStartRestartGroup;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            flingBehavior3 = flingBehavior111;
            z6 = z114;
            modifier3 = modifier110;
            paddingValues3 = paddingValues110;
        } else {
            composerStartRestartGroup.skipToGroupEnd();
            paddingValues3 = paddingValues2;
            z6 = z4;
            modifier3 = modifier2;
            flingBehavior3 = flingBehavior2;
        }
        scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt.LazyGrid.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                    invoke(composer2, num.intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i217) {
                    LazyGridKt.LazyGrid(modifier3, lazyGridState, lazyGridSlotsProvider, paddingValues3, z6, z2, flingBehavior3, z3, overscrollEffect, vertical, horizontal, function1, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                }
            });
        }
    }

    /* JADX WARN: Code duplicated, block: B:45:0x009c A[PHI: r3
  0x009c: PHI (r3v25 boolean) = (r3v23 boolean), (r3v26 boolean) binds: [B:44:0x009a, B:40:0x0094] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:66:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:69:0x0106  */
    private static final Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> rememberLazyGridMeasurePolicy(final Function0<? extends LazyGridItemProvider> function0, final LazyGridState lazyGridState, final LazyGridSlotsProvider lazyGridSlotsProvider, final PaddingValues paddingValues, final boolean z, boolean z2, final Arrangement.Horizontal horizontal, final Arrangement.Vertical vertical, final CoroutineScope coroutineScope, final GraphicsContext graphicsContext, final StickyItemsPlacement stickyItemsPlacement, Composer composer, int i, int i2) {
        boolean z3;
        boolean z4;
        boolean zChanged;
        Object objRememberedValue;
        ComposerKt.sourceInformationMarkerStart(composer, -2025385037, "C(rememberLazyGridMeasurePolicy)P(5,8,7!1,6,4,3,10)179@7592L11578:LazyGrid.kt#7791vq");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-2025385037, i, i2, "androidx.compose.foundation.lazy.grid.rememberLazyGridMeasurePolicy (LazyGrid.kt:179)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, 1026611131, "CC(remember):LazyGrid.kt#9igjgp");
        boolean z5 = ((((i & 112) ^ 48) > 32 && composer.changed(lazyGridState)) || (i & 48) == 32) | ((((i & MediaRouterJellybean.DEVICE_OUT_BLUETOOTH) ^ CollationFastLatin.LATIN_LIMIT) > 256 && composer.changed(lazyGridSlotsProvider)) || (i & CollationFastLatin.LATIN_LIMIT) == 256) | ((((i & 7168) ^ UCharacterProperty.SCRIPT_X_WITH_OTHER) > 2048 && composer.changed(paddingValues)) || (i & UCharacterProperty.SCRIPT_X_WITH_OTHER) == 2048) | ((((57344 & i) ^ 24576) > 16384 && composer.changed(z)) || (i & 24576) == 16384);
        if (((458752 & i) ^ ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE) > 131072) {
            z3 = z2;
            if (composer.changed(z3)) {
                z4 = true;
            }
            zChanged = z5 | z4 | ((((3670016 & i) ^ 1572864) <= 1048576 && composer.changed(horizontal)) || (i & 1572864) == 1048576) | ((((29360128 & i) ^ 12582912) <= 8388608 && composer.changed(vertical)) || (i & 12582912) == 8388608) | composer.changed(graphicsContext);
            objRememberedValue = composer.rememberedValue();
            if (!zChanged || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                final boolean z6 = z3;
                objRememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyGridMeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    {
                        super(2);
                    }

                    @Override // kotlin.jvm.functions.Function2
                    public /* bridge */ /* synthetic */ LazyGridMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                        return m903invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                    }

                    /* JADX WARN: Type inference failed for: r22v1, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1] */
                    /* JADX WARN: Type inference failed for: r27v0, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1] */
                    /* JADX INFO: renamed from: invoke-0kLqBqw, reason: not valid java name */
                    public final LazyGridMeasureResult m903invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                        int i3;
                        int i4;
                        int i5;
                        float spacing;
                        int iM6765getMaxWidthimpl;
                        long jM6948constructorimpl;
                        int lineIndexOfItem;
                        int firstVisibleItemScrollOffset;
                        float scrollToBeConsumed;
                        ObservableScopeInvalidator.m950attachToScopeimpl(lazyGridState.m911getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                        boolean z7 = lazyGridState.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                        CheckScrollableContainerConstraintsKt.m294checkScrollableContainerConstraintsK40F9xA(j, z6 ? Orientation.Vertical : Orientation.Horizontal);
                        if (z6) {
                            i3 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.mo713calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        } else {
                            i3 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                        }
                        if (z6) {
                            i4 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.mo714calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                        } else {
                            i4 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                        }
                        int i6 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.getTop());
                        int i7 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.getBottom());
                        final int i8 = i6 + i7;
                        final int i9 = i3 + i4;
                        boolean z8 = z6;
                        int i10 = z8 ? i8 : i9;
                        if (z8 && !z) {
                            i5 = i6;
                        } else if (z8 && z) {
                            i5 = i7;
                        } else {
                            i5 = (z8 || z) ? i4 : i3;
                        }
                        final int i11 = i10 - i5;
                        long jM6784offsetNN6EwU = ConstraintsKt.m6784offsetNN6EwU(j, -i9, -i8);
                        final LazyGridItemProvider lazyGridItemProviderInvoke = function0.invoke();
                        final LazyGridSpanLayoutProvider spanLayoutProvider = lazyGridItemProviderInvoke.getSpanLayoutProvider();
                        LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                        final LazyGridSlots lazyGridSlotsMo891invoke0kLqBqw = lazyGridSlotsProvider.mo891invoke0kLqBqw(lazyLayoutMeasureScope2, jM6784offsetNN6EwU);
                        int length = lazyGridSlotsMo891invoke0kLqBqw.getSizes().length;
                        spanLayoutProvider.setSlotsPerLine(length);
                        if (z6) {
                            Arrangement.Vertical vertical2 = vertical;
                            if (vertical2 != null) {
                                spacing = vertical2.getSpacing();
                            } else {
                                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                                throw new KotlinNothingValueException();
                            }
                        } else {
                            Arrangement.Horizontal horizontal2 = horizontal;
                            if (horizontal2 != null) {
                                spacing = horizontal2.getSpacing();
                            } else {
                                InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement when isVertical == false");
                                throw new KotlinNothingValueException();
                            }
                        }
                        final int i12 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(spacing);
                        final int itemCount = lazyGridItemProviderInvoke.getItemCount();
                        if (z6) {
                            iM6765getMaxWidthimpl = Constraints.m6764getMaxHeightimpl(j) - i8;
                        } else {
                            iM6765getMaxWidthimpl = Constraints.m6765getMaxWidthimpl(j) - i9;
                        }
                        int i13 = iM6765getMaxWidthimpl;
                        if (z && i13 <= 0) {
                            boolean z9 = z6;
                            if (!z9) {
                                i3 += i13;
                            }
                            if (z9) {
                                i6 += i13;
                            }
                            jM6948constructorimpl = IntOffset.m6948constructorimpl((((long) i3) << 32) | (((long) i6) & 4294967295L));
                        } else {
                            jM6948constructorimpl = IntOffset.m6948constructorimpl((((long) i3) << 32) | (((long) i6) & 4294967295L));
                        }
                        final LazyGridState lazyGridState2 = lazyGridState;
                        final boolean z10 = z6;
                        final boolean z11 = z;
                        final int i14 = i5;
                        final long j2 = jM6948constructorimpl;
                        final ?? r27 = new LazyGridMeasuredItemProvider(lazyGridItemProviderInvoke, lazyLayoutMeasureScope, i12, lazyGridState2, z10, z11, i14, i11, j2) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1
                            final /* synthetic */ int $afterContentPadding;
                            final /* synthetic */ int $beforeContentPadding;
                            final /* synthetic */ boolean $isVertical;
                            final /* synthetic */ boolean $reverseLayout;
                            final /* synthetic */ LazyGridState $state;
                            final /* synthetic */ LazyLayoutMeasureScope $this_null;
                            final /* synthetic */ long $visualItemOffset;

                            {
                                this.$this_null = lazyLayoutMeasureScope;
                                this.$state = lazyGridState2;
                                this.$isVertical = z10;
                                this.$reverseLayout = z11;
                                this.$beforeContentPadding = i14;
                                this.$afterContentPadding = i11;
                                this.$visualItemOffset = j2;
                            }

                            @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredItemProvider
                            /* JADX INFO: renamed from: createItem-O3s9Psw, reason: not valid java name */
                            public LazyGridMeasuredItem mo904createItemO3s9Psw(int index, Object key, Object contentType, int crossAxisSize, int mainAxisSpacing, List<? extends Placeable> placeables, long constraints, int lane, int span) {
                                return new LazyGridMeasuredItem(index, key, this.$isVertical, crossAxisSize, mainAxisSpacing, this.$reverseLayout, this.$this_null.getLayoutDirection(), this.$beforeContentPadding, this.$afterContentPadding, placeables, this.$visualItemOffset, contentType, this.$state.getItemAnimator$foundation_release(), constraints, lane, span, null);
                            }
                        };
                        final boolean z12 = z6;
                        final ?? r22 = new LazyGridMeasuredLineProvider(z12, lazyGridSlotsMo891invoke0kLqBqw, itemCount, i12, r27, spanLayoutProvider) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1
                            final /* synthetic */ boolean $isVertical;
                            final /* synthetic */ LazyGridSlots $resolvedSlots;

                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(z12, lazyGridSlotsMo891invoke0kLqBqw, itemCount, i12, r27, spanLayoutProvider);
                                this.$isVertical = z12;
                                this.$resolvedSlots = lazyGridSlotsMo891invoke0kLqBqw;
                            }

                            @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredLineProvider
                            public LazyGridMeasuredLine createLine(int index, LazyGridMeasuredItem[] items, List<GridItemSpan> spans, int mainAxisSpacing) {
                                return new LazyGridMeasuredLine(index, items, this.$resolvedSlots, spans, this.$isVertical, mainAxisSpacing);
                            }
                        };
                        Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>> function1 = new Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$prefetchInfoRetriever$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            @Override // kotlin.jvm.functions.Function1
                            public /* bridge */ /* synthetic */ ArrayList<Pair<? extends Integer, ? extends Constraints>> invoke(Integer num) {
                                return invoke(num.intValue());
                            }

                            public final ArrayList<Pair<Integer, Constraints>> invoke(int i15) {
                                LazyGridSpanLayoutProvider.LineConfiguration lineConfiguration = spanLayoutProvider.getLineConfiguration(i15);
                                int firstItemIndex = lineConfiguration.getFirstItemIndex();
                                ArrayList<Pair<Integer, Constraints>> arrayList = new ArrayList<>(lineConfiguration.getSpans().size());
                                List<GridItemSpan> spans = lineConfiguration.getSpans();
                                LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 lazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 = r22;
                                int size = spans.size();
                                int i16 = 0;
                                for (int i17 = 0; i17 < size; i17++) {
                                    int iM887getCurrentLineSpanimpl = GridItemSpan.m887getCurrentLineSpanimpl(spans.get(i17).getPackedValue());
                                    arrayList.add(TuplesKt.to(Integer.valueOf(firstItemIndex), Constraints.m6752boximpl(lazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1.m910childConstraintsJhjzzOo$foundation_release(i16, iM887getCurrentLineSpanimpl))));
                                    firstItemIndex++;
                                    i16 += iM887getCurrentLineSpanimpl;
                                }
                                return arrayList;
                            }
                        };
                        Snapshot.Companion companion = Snapshot.INSTANCE;
                        LazyGridState lazyGridState3 = lazyGridState;
                        Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                        Snapshot snapshotMakeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                        try {
                            int iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyGridState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(lazyGridItemProviderInvoke, lazyGridState3.getFirstVisibleItemIndex());
                            if (iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release < itemCount || itemCount <= 0) {
                                lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release);
                                firstVisibleItemScrollOffset = lazyGridState3.getFirstVisibleItemScrollOffset();
                            } else {
                                lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(itemCount - 1);
                                firstVisibleItemScrollOffset = 0;
                            }
                            int i15 = lineIndexOfItem;
                            Unit unit = Unit.INSTANCE;
                            companion.restoreNonObservable(currentThreadSnapshot, snapshotMakeCurrentNonObservable, readObserver);
                            List<Integer> listCalculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(lazyGridItemProviderInvoke, lazyGridState.getPinnedItems(), lazyGridState.getBeyondBoundsInfo());
                            if (lazyLayoutMeasureScope.isLookingAhead() || !z7) {
                                scrollToBeConsumed = lazyGridState.getScrollToBeConsumed();
                            } else {
                                scrollToBeConsumed = lazyGridState.getScrollDeltaBetweenPasses$foundation_release();
                            }
                            LazyGridMeasureResult lazyGridMeasureResultM906measureLazyGridGyuLg2I = LazyGridMeasureKt.m906measureLazyGridGyuLg2I(itemCount, (LazyGridMeasuredLineProvider) r22, (LazyGridMeasuredItemProvider) r27, i13, i14, i11, i12, i15, firstVisibleItemScrollOffset, scrollToBeConsumed, jM6784offsetNN6EwU, z6, vertical, horizontal, z, lazyLayoutMeasureScope2, lazyGridState.getItemAnimator$foundation_release(), length, listCalculateLazyLayoutPinnedIndices, z7, lazyLayoutMeasureScope.isLookingAhead(), lazyGridState.getApproachLayoutInfo(), coroutineScope, lazyGridState.m912getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, function1, stickyItemsPlacement, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measureResult$1
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                {
                                    super(3);
                                }

                                @Override // kotlin.jvm.functions.Function3
                                public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function2) {
                                    return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function2);
                                }

                                public final MeasureResult invoke(int i16, int i17, Function1<? super Placeable.PlacementScope, Unit> function2) {
                                    return lazyLayoutMeasureScope.layout(ConstraintsKt.m6782constrainWidthK40F9xA(j, i16 + i9), ConstraintsKt.m6781constrainHeightK40F9xA(j, i17 + i8), MapsKt.emptyMap(), function2);
                                }
                            });
                            LazyGridState.applyMeasureResult$foundation_release$default(lazyGridState, lazyGridMeasureResultM906measureLazyGridGyuLg2I, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                            return lazyGridMeasureResultM906measureLazyGridGyuLg2I;
                        } catch (Throwable th) {
                            companion.restoreNonObservable(currentThreadSnapshot, snapshotMakeCurrentNonObservable, readObserver);
                            throw th;
                        }
                    }
                };
                composer.updateRememberedValue(objRememberedValue);
            }
            Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function2 = (Function2) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            return function2;
        }
        z3 = z2;
        if ((196608 & i) == 131072) {
            z4 = true;
        } else {
            z4 = false;
        }
        zChanged = z5 | z4 | ((((3670016 & i) ^ 1572864) <= 1048576 && composer.changed(horizontal)) || (i & 1572864) == 1048576) | ((((29360128 & i) ^ 12582912) <= 8388608 && composer.changed(vertical)) || (i & 12582912) == 8388608) | composer.changed(graphicsContext);
        objRememberedValue = composer.rememberedValue();
        if (!zChanged) {
            final boolean z7 = z3;
            objRememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyGridMeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ LazyGridMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                    return m903invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                }

                /* JADX WARN: Type inference failed for: r22v1, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1] */
                /* JADX WARN: Type inference failed for: r27v0, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1] */
                /* JADX INFO: renamed from: invoke-0kLqBqw, reason: not valid java name */
                public final LazyGridMeasureResult m903invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                    int i3;
                    int i4;
                    int i5;
                    float spacing;
                    int iM6765getMaxWidthimpl;
                    long jM6948constructorimpl;
                    int lineIndexOfItem;
                    int firstVisibleItemScrollOffset;
                    float scrollToBeConsumed;
                    ObservableScopeInvalidator.m950attachToScopeimpl(lazyGridState.m911getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                    boolean z8 = lazyGridState.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                    CheckScrollableContainerConstraintsKt.m294checkScrollableContainerConstraintsK40F9xA(j, z7 ? Orientation.Vertical : Orientation.Horizontal);
                    if (z7) {
                        i3 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.mo713calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i3 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    if (z7) {
                        i4 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.mo714calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i4 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    int i6 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.getTop());
                    int i7 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.getBottom());
                    final int i8 = i6 + i7;
                    final int i9 = i3 + i4;
                    boolean z9 = z7;
                    int i10 = z9 ? i8 : i9;
                    if (z9 && !z) {
                        i5 = i6;
                    } else if (z9 && z) {
                        i5 = i7;
                    } else {
                        i5 = (z9 || z) ? i4 : i3;
                    }
                    final int i11 = i10 - i5;
                    long jM6784offsetNN6EwU = ConstraintsKt.m6784offsetNN6EwU(j, -i9, -i8);
                    final LazyGridItemProvider lazyGridItemProviderInvoke = function0.invoke();
                    final LazyGridSpanLayoutProvider spanLayoutProvider = lazyGridItemProviderInvoke.getSpanLayoutProvider();
                    LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                    final LazyGridSlots lazyGridSlotsMo891invoke0kLqBqw = lazyGridSlotsProvider.mo891invoke0kLqBqw(lazyLayoutMeasureScope2, jM6784offsetNN6EwU);
                    int length = lazyGridSlotsMo891invoke0kLqBqw.getSizes().length;
                    spanLayoutProvider.setSlotsPerLine(length);
                    if (z7) {
                        Arrangement.Vertical vertical2 = vertical;
                        if (vertical2 != null) {
                            spacing = vertical2.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                            throw new KotlinNothingValueException();
                        }
                    } else {
                        Arrangement.Horizontal horizontal2 = horizontal;
                        if (horizontal2 != null) {
                            spacing = horizontal2.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement when isVertical == false");
                            throw new KotlinNothingValueException();
                        }
                    }
                    final int i12 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(spacing);
                    final int itemCount = lazyGridItemProviderInvoke.getItemCount();
                    if (z7) {
                        iM6765getMaxWidthimpl = Constraints.m6764getMaxHeightimpl(j) - i8;
                    } else {
                        iM6765getMaxWidthimpl = Constraints.m6765getMaxWidthimpl(j) - i9;
                    }
                    int i13 = iM6765getMaxWidthimpl;
                    if (z && i13 <= 0) {
                        boolean z10 = z7;
                        if (!z10) {
                            i3 += i13;
                        }
                        if (z10) {
                            i6 += i13;
                        }
                        jM6948constructorimpl = IntOffset.m6948constructorimpl((((long) i3) << 32) | (((long) i6) & 4294967295L));
                    } else {
                        jM6948constructorimpl = IntOffset.m6948constructorimpl((((long) i3) << 32) | (((long) i6) & 4294967295L));
                    }
                    final LazyGridState lazyGridState2 = lazyGridState;
                    final boolean z11 = z7;
                    final boolean z12 = z;
                    final int i14 = i5;
                    final long j2 = jM6948constructorimpl;
                    final LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1 r27 = new LazyGridMeasuredItemProvider(lazyGridItemProviderInvoke, lazyLayoutMeasureScope, i12, lazyGridState2, z11, z12, i14, i11, j2) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1
                        final /* synthetic */ int $afterContentPadding;
                        final /* synthetic */ int $beforeContentPadding;
                        final /* synthetic */ boolean $isVertical;
                        final /* synthetic */ boolean $reverseLayout;
                        final /* synthetic */ LazyGridState $state;
                        final /* synthetic */ LazyLayoutMeasureScope $this_null;
                        final /* synthetic */ long $visualItemOffset;

                        {
                            this.$this_null = lazyLayoutMeasureScope;
                            this.$state = lazyGridState2;
                            this.$isVertical = z11;
                            this.$reverseLayout = z12;
                            this.$beforeContentPadding = i14;
                            this.$afterContentPadding = i11;
                            this.$visualItemOffset = j2;
                        }

                        @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredItemProvider
                        /* JADX INFO: renamed from: createItem-O3s9Psw, reason: not valid java name */
                        public LazyGridMeasuredItem mo904createItemO3s9Psw(int index, Object key, Object contentType, int crossAxisSize, int mainAxisSpacing, List<? extends Placeable> placeables, long constraints, int lane, int span) {
                            return new LazyGridMeasuredItem(index, key, this.$isVertical, crossAxisSize, mainAxisSpacing, this.$reverseLayout, this.$this_null.getLayoutDirection(), this.$beforeContentPadding, this.$afterContentPadding, placeables, this.$visualItemOffset, contentType, this.$state.getItemAnimator$foundation_release(), constraints, lane, span, null);
                        }
                    };
                    final boolean z13 = z7;
                    final LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 r22 = new LazyGridMeasuredLineProvider(z13, lazyGridSlotsMo891invoke0kLqBqw, itemCount, i12, r27, spanLayoutProvider) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1
                        final /* synthetic */ boolean $isVertical;
                        final /* synthetic */ LazyGridSlots $resolvedSlots;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(z13, lazyGridSlotsMo891invoke0kLqBqw, itemCount, i12, r27, spanLayoutProvider);
                            this.$isVertical = z13;
                            this.$resolvedSlots = lazyGridSlotsMo891invoke0kLqBqw;
                        }

                        @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredLineProvider
                        public LazyGridMeasuredLine createLine(int index, LazyGridMeasuredItem[] items, List<GridItemSpan> spans, int mainAxisSpacing) {
                            return new LazyGridMeasuredLine(index, items, this.$resolvedSlots, spans, this.$isVertical, mainAxisSpacing);
                        }
                    };
                    Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>> function1 = new Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$prefetchInfoRetriever$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ ArrayList<Pair<? extends Integer, ? extends Constraints>> invoke(Integer num) {
                            return invoke(num.intValue());
                        }

                        public final ArrayList<Pair<Integer, Constraints>> invoke(int i15) {
                            LazyGridSpanLayoutProvider.LineConfiguration lineConfiguration = spanLayoutProvider.getLineConfiguration(i15);
                            int firstItemIndex = lineConfiguration.getFirstItemIndex();
                            ArrayList<Pair<Integer, Constraints>> arrayList = new ArrayList<>(lineConfiguration.getSpans().size());
                            List<GridItemSpan> spans = lineConfiguration.getSpans();
                            LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 lazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 = r22;
                            int size = spans.size();
                            int i16 = 0;
                            for (int i17 = 0; i17 < size; i17++) {
                                int iM887getCurrentLineSpanimpl = GridItemSpan.m887getCurrentLineSpanimpl(spans.get(i17).getPackedValue());
                                arrayList.add(TuplesKt.to(Integer.valueOf(firstItemIndex), Constraints.m6752boximpl(lazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1.m910childConstraintsJhjzzOo$foundation_release(i16, iM887getCurrentLineSpanimpl))));
                                firstItemIndex++;
                                i16 += iM887getCurrentLineSpanimpl;
                            }
                            return arrayList;
                        }
                    };
                    Snapshot.Companion companion = Snapshot.INSTANCE;
                    LazyGridState lazyGridState3 = lazyGridState;
                    Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                    Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                    Snapshot snapshotMakeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                    try {
                        int iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyGridState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(lazyGridItemProviderInvoke, lazyGridState3.getFirstVisibleItemIndex());
                        if (iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release < itemCount || itemCount <= 0) {
                            lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release);
                            firstVisibleItemScrollOffset = lazyGridState3.getFirstVisibleItemScrollOffset();
                        } else {
                            lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(itemCount - 1);
                            firstVisibleItemScrollOffset = 0;
                        }
                        int i15 = lineIndexOfItem;
                        Unit unit = Unit.INSTANCE;
                        companion.restoreNonObservable(currentThreadSnapshot, snapshotMakeCurrentNonObservable, readObserver);
                        List<Integer> listCalculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(lazyGridItemProviderInvoke, lazyGridState.getPinnedItems(), lazyGridState.getBeyondBoundsInfo());
                        if (lazyLayoutMeasureScope.isLookingAhead() || !z8) {
                            scrollToBeConsumed = lazyGridState.getScrollToBeConsumed();
                        } else {
                            scrollToBeConsumed = lazyGridState.getScrollDeltaBetweenPasses$foundation_release();
                        }
                        LazyGridMeasureResult lazyGridMeasureResultM906measureLazyGridGyuLg2I = LazyGridMeasureKt.m906measureLazyGridGyuLg2I(itemCount, (LazyGridMeasuredLineProvider) r22, (LazyGridMeasuredItemProvider) r27, i13, i14, i11, i12, i15, firstVisibleItemScrollOffset, scrollToBeConsumed, jM6784offsetNN6EwU, z7, vertical, horizontal, z, lazyLayoutMeasureScope2, lazyGridState.getItemAnimator$foundation_release(), length, listCalculateLazyLayoutPinnedIndices, z8, lazyLayoutMeasureScope.isLookingAhead(), lazyGridState.getApproachLayoutInfo(), coroutineScope, lazyGridState.m912getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, function1, stickyItemsPlacement, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measureResult$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(3);
                            }

                            @Override // kotlin.jvm.functions.Function3
                            public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function3) {
                                return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function3);
                            }

                            public final MeasureResult invoke(int i16, int i17, Function1<? super Placeable.PlacementScope, Unit> function3) {
                                return lazyLayoutMeasureScope.layout(ConstraintsKt.m6782constrainWidthK40F9xA(j, i16 + i9), ConstraintsKt.m6781constrainHeightK40F9xA(j, i17 + i8), MapsKt.emptyMap(), function3);
                            }
                        });
                        LazyGridState.applyMeasureResult$foundation_release$default(lazyGridState, lazyGridMeasureResultM906measureLazyGridGyuLg2I, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                        return lazyGridMeasureResultM906measureLazyGridGyuLg2I;
                    } catch (Throwable th) {
                        companion.restoreNonObservable(currentThreadSnapshot, snapshotMakeCurrentNonObservable, readObserver);
                        throw th;
                    }
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        } else {
            final boolean z8 = z3;
            objRememberedValue = (Function2) new Function2<LazyLayoutMeasureScope, Constraints, LazyGridMeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ LazyGridMeasureResult invoke(LazyLayoutMeasureScope lazyLayoutMeasureScope, Constraints constraints) {
                    return m903invoke0kLqBqw(lazyLayoutMeasureScope, constraints.getValue());
                }

                /* JADX WARN: Type inference failed for: r22v1, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1] */
                /* JADX WARN: Type inference failed for: r27v0, types: [androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1] */
                /* JADX INFO: renamed from: invoke-0kLqBqw, reason: not valid java name */
                public final LazyGridMeasureResult m903invoke0kLqBqw(final LazyLayoutMeasureScope lazyLayoutMeasureScope, final long j) {
                    int i3;
                    int i4;
                    int i5;
                    float spacing;
                    int iM6765getMaxWidthimpl;
                    long jM6948constructorimpl;
                    int lineIndexOfItem;
                    int firstVisibleItemScrollOffset;
                    float scrollToBeConsumed;
                    ObservableScopeInvalidator.m950attachToScopeimpl(lazyGridState.m911getMeasurementScopeInvalidatorzYiylxw$foundation_release());
                    boolean z9 = lazyGridState.getHasLookaheadOccurred() || lazyLayoutMeasureScope.isLookingAhead();
                    CheckScrollableContainerConstraintsKt.m294checkScrollableContainerConstraintsK40F9xA(j, z8 ? Orientation.Vertical : Orientation.Horizontal);
                    if (z8) {
                        i3 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.mo713calculateLeftPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i3 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(PaddingKt.calculateStartPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    if (z8) {
                        i4 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.mo714calculateRightPaddingu2uoSUM(lazyLayoutMeasureScope.getLayoutDirection()));
                    } else {
                        i4 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(PaddingKt.calculateEndPadding(paddingValues, lazyLayoutMeasureScope.getLayoutDirection()));
                    }
                    int i6 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.getTop());
                    int i7 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(paddingValues.getBottom());
                    final int i8 = i6 + i7;
                    final int i9 = i3 + i4;
                    boolean z10 = z8;
                    int i10 = z10 ? i8 : i9;
                    if (z10 && !z) {
                        i5 = i6;
                    } else if (z10 && z) {
                        i5 = i7;
                    } else {
                        i5 = (z10 || z) ? i4 : i3;
                    }
                    final int i11 = i10 - i5;
                    long jM6784offsetNN6EwU = ConstraintsKt.m6784offsetNN6EwU(j, -i9, -i8);
                    final LazyGridItemProvider lazyGridItemProviderInvoke = function0.invoke();
                    final LazyGridSpanLayoutProvider spanLayoutProvider = lazyGridItemProviderInvoke.getSpanLayoutProvider();
                    LazyLayoutMeasureScope lazyLayoutMeasureScope2 = lazyLayoutMeasureScope;
                    final LazyGridSlots lazyGridSlotsMo891invoke0kLqBqw = lazyGridSlotsProvider.mo891invoke0kLqBqw(lazyLayoutMeasureScope2, jM6784offsetNN6EwU);
                    int length = lazyGridSlotsMo891invoke0kLqBqw.getSizes().length;
                    spanLayoutProvider.setSlotsPerLine(length);
                    if (z8) {
                        Arrangement.Vertical vertical2 = vertical;
                        if (vertical2 != null) {
                            spacing = vertical2.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null verticalArrangement when isVertical == true");
                            throw new KotlinNothingValueException();
                        }
                    } else {
                        Arrangement.Horizontal horizontal2 = horizontal;
                        if (horizontal2 != null) {
                            spacing = horizontal2.getSpacing();
                        } else {
                            InlineClassHelperKt.throwIllegalArgumentExceptionForNullCheck("null horizontalArrangement when isVertical == false");
                            throw new KotlinNothingValueException();
                        }
                    }
                    final int i12 = lazyLayoutMeasureScope.mo402roundToPx0680j_4(spacing);
                    final int itemCount = lazyGridItemProviderInvoke.getItemCount();
                    if (z8) {
                        iM6765getMaxWidthimpl = Constraints.m6764getMaxHeightimpl(j) - i8;
                    } else {
                        iM6765getMaxWidthimpl = Constraints.m6765getMaxWidthimpl(j) - i9;
                    }
                    int i13 = iM6765getMaxWidthimpl;
                    if (z && i13 <= 0) {
                        boolean z11 = z8;
                        if (!z11) {
                            i3 += i13;
                        }
                        if (z11) {
                            i6 += i13;
                        }
                        jM6948constructorimpl = IntOffset.m6948constructorimpl((((long) i3) << 32) | (((long) i6) & 4294967295L));
                    } else {
                        jM6948constructorimpl = IntOffset.m6948constructorimpl((((long) i3) << 32) | (((long) i6) & 4294967295L));
                    }
                    final LazyGridState lazyGridState2 = lazyGridState;
                    final boolean z12 = z8;
                    final boolean z13 = z;
                    final int i14 = i5;
                    final long j2 = jM6948constructorimpl;
                    final LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1 r27 = new LazyGridMeasuredItemProvider(lazyGridItemProviderInvoke, lazyLayoutMeasureScope, i12, lazyGridState2, z12, z13, i14, i11, j2) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredItemProvider$1
                        final /* synthetic */ int $afterContentPadding;
                        final /* synthetic */ int $beforeContentPadding;
                        final /* synthetic */ boolean $isVertical;
                        final /* synthetic */ boolean $reverseLayout;
                        final /* synthetic */ LazyGridState $state;
                        final /* synthetic */ LazyLayoutMeasureScope $this_null;
                        final /* synthetic */ long $visualItemOffset;

                        {
                            this.$this_null = lazyLayoutMeasureScope;
                            this.$state = lazyGridState2;
                            this.$isVertical = z12;
                            this.$reverseLayout = z13;
                            this.$beforeContentPadding = i14;
                            this.$afterContentPadding = i11;
                            this.$visualItemOffset = j2;
                        }

                        @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredItemProvider
                        /* JADX INFO: renamed from: createItem-O3s9Psw, reason: not valid java name */
                        public LazyGridMeasuredItem mo904createItemO3s9Psw(int index, Object key, Object contentType, int crossAxisSize, int mainAxisSpacing, List<? extends Placeable> placeables, long constraints, int lane, int span) {
                            return new LazyGridMeasuredItem(index, key, this.$isVertical, crossAxisSize, mainAxisSpacing, this.$reverseLayout, this.$this_null.getLayoutDirection(), this.$beforeContentPadding, this.$afterContentPadding, placeables, this.$visualItemOffset, contentType, this.$state.getItemAnimator$foundation_release(), constraints, lane, span, null);
                        }
                    };
                    final boolean z14 = z8;
                    final LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 r22 = new LazyGridMeasuredLineProvider(z14, lazyGridSlotsMo891invoke0kLqBqw, itemCount, i12, r27, spanLayoutProvider) { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1
                        final /* synthetic */ boolean $isVertical;
                        final /* synthetic */ LazyGridSlots $resolvedSlots;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(z14, lazyGridSlotsMo891invoke0kLqBqw, itemCount, i12, r27, spanLayoutProvider);
                            this.$isVertical = z14;
                            this.$resolvedSlots = lazyGridSlotsMo891invoke0kLqBqw;
                        }

                        @Override // androidx.compose.foundation.lazy.grid.LazyGridMeasuredLineProvider
                        public LazyGridMeasuredLine createLine(int index, LazyGridMeasuredItem[] items, List<GridItemSpan> spans, int mainAxisSpacing) {
                            return new LazyGridMeasuredLine(index, items, this.$resolvedSlots, spans, this.$isVertical, mainAxisSpacing);
                        }
                    };
                    Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>> function1 = new Function1<Integer, ArrayList<Pair<? extends Integer, ? extends Constraints>>>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$prefetchInfoRetriever$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ ArrayList<Pair<? extends Integer, ? extends Constraints>> invoke(Integer num) {
                            return invoke(num.intValue());
                        }

                        public final ArrayList<Pair<Integer, Constraints>> invoke(int i15) {
                            LazyGridSpanLayoutProvider.LineConfiguration lineConfiguration = spanLayoutProvider.getLineConfiguration(i15);
                            int firstItemIndex = lineConfiguration.getFirstItemIndex();
                            ArrayList<Pair<Integer, Constraints>> arrayList = new ArrayList<>(lineConfiguration.getSpans().size());
                            List<GridItemSpan> spans = lineConfiguration.getSpans();
                            LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 lazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1 = r22;
                            int size = spans.size();
                            int i16 = 0;
                            for (int i17 = 0; i17 < size; i17++) {
                                int iM887getCurrentLineSpanimpl = GridItemSpan.m887getCurrentLineSpanimpl(spans.get(i17).getPackedValue());
                                arrayList.add(TuplesKt.to(Integer.valueOf(firstItemIndex), Constraints.m6752boximpl(lazyGridKt$rememberLazyGridMeasurePolicy$1$1$measuredLineProvider$1.m910childConstraintsJhjzzOo$foundation_release(i16, iM887getCurrentLineSpanimpl))));
                                firstItemIndex++;
                                i16 += iM887getCurrentLineSpanimpl;
                            }
                            return arrayList;
                        }
                    };
                    Snapshot.Companion companion = Snapshot.INSTANCE;
                    LazyGridState lazyGridState3 = lazyGridState;
                    Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
                    Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                    Snapshot snapshotMakeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
                    try {
                        int iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release = lazyGridState3.updateScrollPositionIfTheFirstItemWasMoved$foundation_release(lazyGridItemProviderInvoke, lazyGridState3.getFirstVisibleItemIndex());
                        if (iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release < itemCount || itemCount <= 0) {
                            lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(iUpdateScrollPositionIfTheFirstItemWasMoved$foundation_release);
                            firstVisibleItemScrollOffset = lazyGridState3.getFirstVisibleItemScrollOffset();
                        } else {
                            lineIndexOfItem = spanLayoutProvider.getLineIndexOfItem(itemCount - 1);
                            firstVisibleItemScrollOffset = 0;
                        }
                        int i15 = lineIndexOfItem;
                        Unit unit = Unit.INSTANCE;
                        companion.restoreNonObservable(currentThreadSnapshot, snapshotMakeCurrentNonObservable, readObserver);
                        List<Integer> listCalculateLazyLayoutPinnedIndices = LazyLayoutBeyondBoundsStateKt.calculateLazyLayoutPinnedIndices(lazyGridItemProviderInvoke, lazyGridState.getPinnedItems(), lazyGridState.getBeyondBoundsInfo());
                        if (lazyLayoutMeasureScope.isLookingAhead() || !z9) {
                            scrollToBeConsumed = lazyGridState.getScrollToBeConsumed();
                        } else {
                            scrollToBeConsumed = lazyGridState.getScrollDeltaBetweenPasses$foundation_release();
                        }
                        LazyGridMeasureResult lazyGridMeasureResultM906measureLazyGridGyuLg2I = LazyGridMeasureKt.m906measureLazyGridGyuLg2I(itemCount, (LazyGridMeasuredLineProvider) r22, (LazyGridMeasuredItemProvider) r27, i13, i14, i11, i12, i15, firstVisibleItemScrollOffset, scrollToBeConsumed, jM6784offsetNN6EwU, z8, vertical, horizontal, z, lazyLayoutMeasureScope2, lazyGridState.getItemAnimator$foundation_release(), length, listCalculateLazyLayoutPinnedIndices, z9, lazyLayoutMeasureScope.isLookingAhead(), lazyGridState.getApproachLayoutInfo(), coroutineScope, lazyGridState.m912getPlacementScopeInvalidatorzYiylxw$foundation_release(), graphicsContext, function1, stickyItemsPlacement, new Function3<Integer, Integer, Function1<? super Placeable.PlacementScope, ? extends Unit>, MeasureResult>() { // from class: androidx.compose.foundation.lazy.grid.LazyGridKt$rememberLazyGridMeasurePolicy$1$1$measureResult$1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(3);
                            }

                            @Override // kotlin.jvm.functions.Function3
                            public /* bridge */ /* synthetic */ MeasureResult invoke(Integer num, Integer num2, Function1<? super Placeable.PlacementScope, ? extends Unit> function3) {
                                return invoke(num.intValue(), num2.intValue(), (Function1<? super Placeable.PlacementScope, Unit>) function3);
                            }

                            public final MeasureResult invoke(int i16, int i17, Function1<? super Placeable.PlacementScope, Unit> function3) {
                                return lazyLayoutMeasureScope.layout(ConstraintsKt.m6782constrainWidthK40F9xA(j, i16 + i9), ConstraintsKt.m6781constrainHeightK40F9xA(j, i17 + i8), MapsKt.emptyMap(), function3);
                            }
                        });
                        LazyGridState.applyMeasureResult$foundation_release$default(lazyGridState, lazyGridMeasureResultM906measureLazyGridGyuLg2I, lazyLayoutMeasureScope.isLookingAhead(), false, 4, null);
                        return lazyGridMeasureResultM906measureLazyGridGyuLg2I;
                    } catch (Throwable th) {
                        companion.restoreNonObservable(currentThreadSnapshot, snapshotMakeCurrentNonObservable, readObserver);
                        throw th;
                    }
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        }
        Function2<LazyLayoutMeasureScope, Constraints, MeasureResult> function3 = (Function2) objRememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return function3;
    }
}
